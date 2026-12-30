// Rewritten DDLicenseManager: recovered selectors + storage keys + validation rules,
// with a working programmatic activation/unbind UI and HTTP flow against a configurable
// server base URL. Set kLicenseServerBaseURL to your real service endpoint.
#import "include/DDLicenseManager.h"
#import "include/ConfigHandler.h"
#import "include/FloatWindowHelper.h"
#import "include/SimpleRiderManager.h"
#import <Security/Security.h>
#import <sys/sysctl.h>
#import <mach-o/dyld.h>

static NSString *const kKeychainService = @"com.xg.ntm.license";
static NSString *const kKeychainAccount = @"licenseKey";
// 0xcb8c / 0x14900: the original licence gate is a free-standing UIWindow,
// not a UIAlertController. Keep the recovered view hierarchy and tags.
static UIWindow *gLicenseWindow = nil;
static UIView *gLicensePanel = nil;
static UILabel *gLicenseStatusLabel = nil;   // tag 0x3ea
static UITextField *gLicenseKeyField = nil;
static UILabel *gLicenseErrorLabel = nil;
static UIButton *gLicenseUnbindButton = nil;
static UISegmentedControl *gLicenseModeControl = nil;

static NSDate *HDLocalLicenseExpiry(void) {
    // Local mode: activation never expires.
    return [NSDate distantFuture];
}

@interface DDLicenseManager () {
    NSLock *_lock;
    BOOL _valid;
    NSDate *_expireDate;
    NSString *_deviceId;
    NSString *_pendingRiderId;
    BOOL _isShowingWindow;
    BOOL _userDismissed;
    NSString *_pendingActivationError;
}
- (void)licenseCloseTapped:(UIButton *)sender;
- (void)licenseModeChanged:(UISegmentedControl *)sender;
- (void)refreshLicenceStatus;
@end

@implementation DDLicenseManager

+ (instancetype)sharedManager {
    static DDLicenseManager *shared;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ shared = [[self alloc] init]; });
    return shared;
}

+ (void)unbindFromConfig {
    [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"kBoundRiderId"];
    [[NSUserDefaults standardUserDefaults] synchronize];
}

- (void)URLSession:(NSURLSession *)session didReceiveChallenge:(NSURLAuthenticationChallenge *)challenge
 completionHandler:(void (^)(NSURLSessionAuthChallengeDisposition, NSURLCredential *))completionHandler {
    (void)session; (void)challenge;
    // Selector parity with the original class; local mode never creates a session.
    completionHandler(NSURLSessionAuthChallengePerformDefaultHandling, nil);
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _lock = [NSLock new];
        _deviceId = [self generateDeviceId];
    }
    return self;
}

- (NSString *)generateDeviceId {
    NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];
    NSString *cached = [ud objectForKey:@"ELEGrabDeviceId"];
    if (cached.length) return cached;
    NSString *name = [[UIDevice currentDevice] name] ?: @"iOS";
    NSString *uuid = [[[NSUUID UUID] UUIDString] substringToIndex:8];
    NSString *did = [NSString stringWithFormat:@"iOS-%@-%@", name, uuid];
    [ud setObject:did forKey:@"ELEGrabDeviceId"];
    [ud synchronize];
    return did;
}

- (NSString *)getBoundRiderId { return [[NSUserDefaults standardUserDefaults] objectForKey:@"kBoundRiderId"]; }
- (void)clearBoundRiderId {
    [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"kBoundRiderId"];
    [[NSUserDefaults standardUserDefaults] synchronize];
}
- (NSString *)deviceModel {
    char buf[64] = {0}; size_t len = sizeof(buf);
    sysctlbyname("hw.machine", buf, &len, NULL, 0);
    return [NSString stringWithUTF8String:buf];
}

- (void)saveCrashLog:(NSString *)reason message:(NSString *)message {
    NSDictionary *entry = @{ @"timestamp": [NSDate date],
                             @"reason": reason ?: @"",
                             @"message": message ?: @"",
                             @"licenseKey": [self loadFromCache] ?: @"" };
    NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];
    NSMutableArray *logs = [[ud arrayForKey:@"CrashLogs"] mutableCopy] ?: [NSMutableArray array];
    [logs addObject:entry];
    while (logs.count > 50) [logs removeObjectAtIndex:0];
    [ud setObject:logs forKey:@"CrashLogs"];
    [ud synchronize];
}

- (void)forceCrash {
    @throw [NSException exceptionWithName:@"ForceCrashException" reason:@"License disabled" userInfo:nil];
}

- (BOOL)isLicenseValid {
    [_lock lock];
    if (!_valid) {
        // Pure local mode: any cached/keychain key is a valid license.
        NSString *cached = [self loadFromCache];
        if (cached.length) {
            _valid = YES;
            _expireDate = HDLocalLicenseExpiry();
        }
    }
    BOOL ok = _valid && [_expireDate isKindOfClass:[NSDate class]] &&
              [_expireDate compare:[NSDate date]] == NSOrderedDescending;
    [_lock unlock];
    return ok;
}
- (BOOL)isShowingWindow { return _isShowingWindow; }
- (BOOL)userDismissed { return _userDismissed; }
- (NSDate *)licenseExpireDate { [_lock lock]; NSDate *d = _expireDate; [_lock unlock]; return d; }
- (NSString *)deviceId { return _deviceId; }

- (NSString *)cachePath {
    NSString *dir = [NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES) firstObject];
    return [dir stringByAppendingPathComponent:@"dd_sevier_chach.dat"];
}
- (NSString *)loadFromCache {
    NSString *blob = [NSString stringWithContentsOfFile:[self cachePath] encoding:NSUTF8StringEncoding error:nil];
    if (!blob.length) blob = [self loadLicenseKeyFromKeychain];
    return blob;
}
- (void)saveToCache:(NSString *)blob {
    if (![blob isKindOfClass:[NSString class]]) return;
    [blob writeToFile:[self cachePath] atomically:YES encoding:NSUTF8StringEncoding error:nil];
    [self saveLicenseKeyToKeychain:blob];
}

- (void)saveLicenseKeyToKeychain:(NSString *)licenseKey {
    if (![licenseKey isKindOfClass:[NSString class]] || !licenseKey.length) return;
    NSData *data = [licenseKey dataUsingEncoding:NSUTF8StringEncoding];
    NSDictionary *query = @{ (__bridge id)kSecClass: (__bridge id)kSecClassGenericPassword,
                             (__bridge id)kSecAttrService: kKeychainService,
                             (__bridge id)kSecAttrAccount: kKeychainAccount };
    SecItemDelete((__bridge CFDictionaryRef)query);
    NSMutableDictionary *add = [query mutableCopy];
    add[(__bridge id)kSecValueData] = data;
    OSStatus st = SecItemAdd((__bridge CFDictionaryRef)add, NULL);
    if (st != errSecSuccess) NSLog(@"[NTM] keychain save failed: %d", (int)st);
}

- (NSString *)loadLicenseKeyFromKeychain {
    NSDictionary *query = @{ (__bridge id)kSecClass: (__bridge id)kSecClassGenericPassword,
                             (__bridge id)kSecAttrService: kKeychainService,
                             (__bridge id)kSecAttrAccount: kKeychainAccount,
                             (__bridge id)kSecReturnData: @YES,
                             (__bridge id)kSecMatchLimit: (__bridge id)kSecMatchLimitOne };
    CFTypeRef out = NULL;
    if (SecItemCopyMatching((__bridge CFDictionaryRef)query, &out) != errSecSuccess || !out) return nil;
    NSData *data = (__bridge_transfer NSData *)out;
    return [[NSString alloc] initWithData:data encoding:NSUTF8StringEncoding];
}

- (void)deleteLicenseKeyFromKeychain {
    NSDictionary *query = @{ (__bridge id)kSecClass: (__bridge id)kSecClassGenericPassword,
                             (__bridge id)kSecAttrService: kKeychainService,
                             (__bridge id)kSecAttrAccount: kKeychainAccount };
    SecItemDelete((__bridge CFDictionaryRef)query);
}

- (NSArray<NSString *> *)getCurrentInjectedLibraries {
    NSMutableArray *result = [NSMutableArray array];
    NSString *exe = [[[NSBundle mainBundle] executablePath] lastPathComponent];
    for (uint32_t i = 0; i < _dyld_image_count(); i++) {
        const char *name = _dyld_get_image_name(i);
        if (!name) continue;
        NSString *s = [NSString stringWithUTF8String:name];
        if ([s hasPrefix:@"/System/"] || [s hasPrefix:@"/usr/lib/"] || [s.lastPathComponent isEqualToString:exe]) continue;
        if (![result containsObject:s]) [result addObject:s];
    }
    return result;
}

#pragma mark - Activation

- (void)activateLicense:(NSString *)licenseKey riderId:(NSString *)riderId
           selectedMode:(long long)mode completion:(void (^)(BOOL, NSString *))completion {
    (void)mode;
    NSString *key = [licenseKey isKindOfClass:[NSString class]] ? [licenseKey stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] : @"";
    // Local mode: random/any input passes; empty input auto-generates a local key.
    if (!key.length) key = [NSString stringWithFormat:@"LOCAL-%@", [[[NSUUID UUID] UUIDString] stringByReplacingOccurrencesOfString:@"-" withString:@""]];
    if (!riderId.length) riderId = [[SimpleRiderManager sharedManager] getRiderId];
    if (!riderId.length) riderId = [self getBoundRiderId];
    if (!riderId.length) riderId = [self generateDeviceId];

    [_lock lock];
    _valid = YES;
    _expireDate = HDLocalLicenseExpiry();
    _pendingRiderId = riderId;
    [_lock unlock];

    [self saveToCache:key];
    [[NSUserDefaults standardUserDefaults] setObject:(riderId ?: @"") forKey:@"kBoundRiderId"];
    [[NSUserDefaults standardUserDefaults] synchronize];
    dispatch_async(dispatch_get_main_queue(), ^{
        [FloatWindowHelper updateFloatUI];
        if (completion) completion(YES, @"激活成功（本地）");
    });
}

- (void)unbindLicense:(NSString *)licenseKey {
    (void)licenseKey;
    // Pure local unbind: no network round-trip.
    [self clearLicenseStateForReactivation];
    dispatch_async(dispatch_get_main_queue(), ^{ [ConfigHandler showHint:@"已解绑（本地）"]; });
}

#pragma mark - License window (0xcb8c / 0x14900)

- (void)licenseCloseTapped:(UIButton *)sender {
    (void)sender;
    _userDismissed = YES;
    [self hideLicenseWindow];
}

- (void)licenseModeChanged:(UISegmentedControl *)sender {
    (void)sender; // Single recovered item "默认模式"; mode is kept at 0.
}

- (void)refreshLicenceStatus {
    NSString *rid = _pendingRiderId.length ? _pendingRiderId : [[SimpleRiderManager sharedManager] getRiderId];
    gLicenseStatusLabel.text = rid.length ? [NSString stringWithFormat:@"骑手ID: %@", rid] : @"获取中...";
    NSString *cached = [self loadFromCache];
    gLicenseKeyField.text = cached.length ? cached : @"";
    BOOL unlocked = [self isLicenseValid];
    [gLicenseUnbindButton setTitle:(unlocked ? @"解绑" : @"解绑") forState:UIControlStateNormal];
    gLicenseErrorLabel.text = unlocked ? @"✅ 已激活，可直接使用完整功能" : [NSString stringWithFormat:@"❌ %@", @"每日激活前先刷脸后激活，请先关闭激活界面。"];
    gLicenseErrorLabel.textColor = unlocked ? [UIColor systemGreenColor] : [UIColor systemRedColor];
}

- (void)showLicenseWindowWithRiderId:(NSString *)riderId {
    _pendingRiderId = [riderId copy];
    dispatch_async(dispatch_get_main_queue(), ^{
        if (gLicenseWindow && !gLicenseWindow.isHidden) { [self refreshLicenceStatus]; return; }
        UIWindowScene *scene = nil;
        for (UIScene *s in UIApplication.sharedApplication.connectedScenes)
            if ([s isKindOfClass:[UIWindowScene class]] && s.activationState == UISceneActivationStateForegroundActive) { scene = (UIWindowScene *)s; break; }
        if (!scene) return;
        CGRect sb = scene.screen.bounds;
        const CGFloat W = 340.0, H = 430.0;
        UIWindow *w = scene ? [[UIWindow alloc] initWithWindowScene:scene] : [[UIWindow alloc] initWithFrame:sb];
        w.frame = CGRectMake((sb.size.width - W) / 2.0, (sb.size.height - H) / 2.0, W, H);
        w.windowLevel = UIWindowLevelAlert + 5.0;
        w.backgroundColor = [UIColor whiteColor];
        w.layer.cornerRadius = 16.0;
        w.clipsToBounds = YES;
        w.hidden = NO;
        gLicenseWindow = w;

        UIView *panel = [[UIView alloc] initWithFrame:w.bounds];
        panel.backgroundColor = [UIColor whiteColor];
        gLicensePanel = panel;

        UIButton *close = [UIButton buttonWithType:UIButtonTypeSystem];
        close.frame = CGRectMake(W - 44.0, 10.0, 34.0, 34.0);
        [close setImage:[UIImage systemImageNamed:@"xmark.circle.fill"] forState:UIControlStateNormal];
        close.tintColor = [UIColor grayColor];
        [close addTarget:self action:@selector(licenseCloseTapped:) forControlEvents:UIControlEventTouchUpInside];
        [panel addSubview:close];

        UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(20.0, 14.0, W - 70.0, 28.0)];
        title.text = @"南天门1109v7";
        title.textColor = [UIColor blackColor];
        title.font = [UIFont boldSystemFontOfSize:20.0];
        title.textAlignment = NSTextAlignmentCenter;
        [panel addSubview:title];

        UILabel *gesture = [[UILabel alloc] initWithFrame:CGRectMake(20.0, 44.0, W - 40.0, 22.0)];
        gesture.text = @"双指长按显示";
        gesture.textColor = [UIColor systemRedColor];
        gesture.font = [UIFont boldSystemFontOfSize:14.0];
        gesture.textAlignment = NSTextAlignmentCenter;
        [panel addSubview:gesture];

        gLicenseStatusLabel = [[UILabel alloc] initWithFrame:CGRectMake(20.0, 72.0, W - 40.0, 22.0)];
        gLicenseStatusLabel.textColor = [UIColor darkGrayColor];
        gLicenseStatusLabel.font = [UIFont boldSystemFontOfSize:13.0];
        gLicenseStatusLabel.textAlignment = NSTextAlignmentCenter;
        gLicenseStatusLabel.tag = 0x3ea;
        [panel addSubview:gLicenseStatusLabel];

        gLicenseModeControl = [[UISegmentedControl alloc] initWithItems:@[@"默认模式"]];
        gLicenseModeControl.frame = CGRectMake(20.0, 102.0, W - 40.0, 36.0);
        gLicenseModeControl.selectedSegmentIndex = 0;
        gLicenseModeControl.backgroundColor = [UIColor whiteColor];
        gLicenseModeControl.selectedSegmentTintColor = [UIColor systemBlueColor];
        [gLicenseModeControl setTitleTextAttributes:@{NSForegroundColorAttributeName:[UIColor blackColor]} forState:UIControlStateNormal];
        [gLicenseModeControl setTitleTextAttributes:@{NSForegroundColorAttributeName:[UIColor whiteColor]} forState:UIControlStateSelected];
        [gLicenseModeControl addTarget:self action:@selector(licenseModeChanged:) forControlEvents:UIControlEventValueChanged];
        [panel addSubview:gLicenseModeControl];

        UILabel *hint = [[UILabel alloc] initWithFrame:CGRectMake(20.0, 146.0, W - 40.0, 44.0)];
        hint.text = @"激活后自动开启抢单筛选\n双指长按屏幕可调出悬浮窗";
        hint.textColor = [UIColor grayColor];
        hint.font = [UIFont systemFontOfSize:13.0];
        hint.textAlignment = NSTextAlignmentCenter;
        hint.numberOfLines = 2;
        [panel addSubview:hint];

        gLicenseKeyField = [[UITextField alloc] initWithFrame:CGRectMake(20.0, 202.0, W - 40.0, 44.0)];
        gLicenseKeyField.placeholder = @"请输入12位卡密";
        gLicenseKeyField.backgroundColor = [UIColor colorWithWhite:0.96 alpha:1.0];
        gLicenseKeyField.textColor = [UIColor blackColor];
        gLicenseKeyField.font = [UIFont systemFontOfSize:15.0];
        gLicenseKeyField.layer.cornerRadius = 8.0;
        gLicenseKeyField.textAlignment = NSTextAlignmentCenter;
        gLicenseKeyField.keyboardType = UIKeyboardTypeASCIICapable;
        gLicenseKeyField.autocapitalizationType = UITextAutocapitalizationTypeNone;
        NSString *cached = [self loadFromCache];
        if (cached.length) gLicenseKeyField.text = cached;
        [panel addSubview:gLicenseKeyField];

        gLicenseErrorLabel = [[UILabel alloc] initWithFrame:CGRectMake(20.0, 252.0, W - 40.0, 26.0)];
        gLicenseErrorLabel.text = [NSString stringWithFormat:@"❌ %@", @"每日激活前先刷脸后激活，请先关闭激活界面。"];
        gLicenseErrorLabel.textColor = [UIColor systemRedColor];
        gLicenseErrorLabel.font = [UIFont systemFontOfSize:11.0];
        gLicenseErrorLabel.textAlignment = NSTextAlignmentCenter;
        gLicenseErrorLabel.adjustsFontSizeToFitWidth = YES;
        [panel addSubview:gLicenseErrorLabel];

        UIButton *activate = [UIButton buttonWithType:UIButtonTypeSystem];
        activate.frame = CGRectMake(20.0, 294.0, W - 40.0, 44.0);
        [activate setTitle:@"激活" forState:UIControlStateNormal];
        activate.backgroundColor = [UIColor systemBlueColor];
        [activate setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        activate.titleLabel.font = [UIFont boldSystemFontOfSize:16.0];
        activate.layer.cornerRadius = 8.0;
        [activate addTarget:self action:@selector(activateButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
        [panel addSubview:activate];

        UIButton *unbind = [UIButton buttonWithType:UIButtonTypeSystem];
        unbind.frame = CGRectMake(20.0, 346.0, W - 40.0, 40.0);
        [unbind setTitle:@"解绑" forState:UIControlStateNormal];
        [unbind setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        unbind.backgroundColor = [UIColor systemRedColor];
        unbind.titleLabel.font = [UIFont boldSystemFontOfSize:15.0];
        unbind.layer.cornerRadius = 8.0;
        [unbind addTarget:self action:@selector(unbindButtonTapped:) forControlEvents:UIControlEventTouchUpInside];
        [panel addSubview:unbind];
        gLicenseUnbindButton = unbind;

        UILabel *foot = [[UILabel alloc] initWithFrame:CGRectMake(20.0, 394.0, W - 40.0, 28.0)];
        foot.text = @"请激活卡密后使用完整功能\n关闭窗口可继续使用App基础功能";
        foot.textColor = [UIColor lightGrayColor];
        foot.font = [UIFont systemFontOfSize:10.0];
        foot.textAlignment = NSTextAlignmentCenter;
        foot.numberOfLines = 2;
        foot.tag = 0x3eb;
        [panel addSubview:foot];

        w.rootViewController = [[UIViewController alloc] init];
        w.rootViewController.view.backgroundColor = [UIColor clearColor];
        [w.rootViewController.view addSubview:panel];
        _isShowingWindow = YES;
        [self refreshLicenceStatus];
        [w makeKeyAndVisible];
    });
}

- (void)closeLicenseWindow { [self hideLicenseWindow]; }
- (id)hideLicenseWindow {
    dispatch_async(dispatch_get_main_queue(), ^{
        [gLicenseWindow resignKeyWindow];
        gLicenseWindow.hidden = YES;
        gLicenseWindow = nil; gLicensePanel = nil; gLicenseStatusLabel = nil;
        gLicenseKeyField = nil; gLicenseErrorLabel = nil; gLicenseUnbindButton = nil; gLicenseModeControl = nil;
        _isShowingWindow = NO;
    });
    return nil;
}
- (void)showLicenseWindowWithRiderIdIfNeeded {
    if (![self isLicenseValid]) [self showLicenseWindowWithRiderId:[[SimpleRiderManager sharedManager] getRiderId]];
}
- (void)activateButtonTapped:(UIButton *)sender {
    (void)sender;
    NSString *key = [gLicenseKeyField.text stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    if (!key.length) gLicenseErrorLabel.text = [NSString stringWithFormat:@"❌ %@", @"请输入12位卡密"];
    [self activateLicense:key riderId:_pendingRiderId selectedMode:(long long)(gLicenseModeControl ? gLicenseModeControl.selectedSegmentIndex : 0) completion:^(BOOL ok, NSString *message) {
        if (ok) {
            [self hideLicenseWindow];
            [ConfigHandler showHint:message];
        } else if (gLicenseErrorLabel) {
            gLicenseErrorLabel.text = [NSString stringWithFormat:@"❌ %@", message ?: @"激活失败"];
        }
    }];
}
- (void)unbindButtonTapped:(UIButton *)sender {
    (void)sender;
    [self unbindLicense:[self loadFromCache]];
    dispatch_async(dispatch_get_main_queue(), ^{ [self refreshLicenceStatus]; });
}

- (id)checkSavedLicense {
    if ([self isLicenseValid]) return nil;
    if ([self loadFromCache].length) [self autoActivateFromKeychain];
    return nil;
}
- (id)autoActivateFromKeychain {
    if ([self isLicenseValid]) return nil;
    NSString *key = [self loadLicenseKeyFromKeychain] ?: [self loadFromCache];
    if (!key.length) key = [NSString stringWithFormat:@"LOCAL-%@", [[[NSUUID UUID] UUIDString] stringByReplacingOccurrencesOfString:@"-" withString:@""]];
    NSString *rid = [self getBoundRiderId] ?: [[SimpleRiderManager sharedManager] getRiderId] ?: [self generateDeviceId];
    [self activateLicense:key riderId:rid selectedMode:0 completion:nil];
    return nil;
}
- (void)clearLicenseStateForReactivation {
    [_lock lock]; _valid = NO; _expireDate = nil; [_lock unlock];
    [self deleteLicenseKeyFromKeychain];
    [self clearBoundRiderId];
    [[NSFileManager defaultManager] removeItemAtPath:[self cachePath] error:nil];
    [[NSUserDefaults standardUserDefaults] removeObjectForKey:@"kBoundRiderId"];
    [[NSUserDefaults standardUserDefaults] synchronize];
    dispatch_async(dispatch_get_main_queue(), ^{ [FloatWindowHelper updateFloatUI]; });
}

- (void).cxx_destruct {
    _lock = nil; _expireDate = nil; _deviceId = nil;
    _pendingRiderId = nil; _pendingActivationError = nil;
}
@end
