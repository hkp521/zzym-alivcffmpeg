// Rewritten from the recovered ConfigHandler interface (24 class + 5 instance methods).
// Storage model kept compatible with the original: Caches/dd_sever_chach.dat holds a
// JSON array of @{@"name": ..., @"config": {...}} schemes; active index is stored in
// NSUserDefaults under kCurrentSchemeIndexKey.
#import "include/ConfigHandler.h"
#import "include/CircleMapVC.h"
#import "include/DDLicenseManager.h"

NSString *const HDConfigDidChangeNotification = @"HDConfigDidChangeNotification";

static NSString *const kSchemesFile = @"dd_sever_chach.dat";
static NSString *const kSchemeIndexKey = @"kCurrentSchemeIndexKey";
static NSString *gPendingSchemeName = nil;
static __weak UIView *gConfigRootView = nil;

UIViewController *HDTopViewController(void) {
    UIWindow *chosen = nil;
    for (UIScene *scene in UIApplication.sharedApplication.connectedScenes) {
        if (scene.activationState != UISceneActivationStateForegroundActive) continue;
        if (![scene isKindOfClass:[UIWindowScene class]]) continue;
        for (UIWindow *w in ((UIWindowScene *)scene).windows) {
            if (w.windowLevel >= UIWindowLevelAlert) continue; // skip our floating window
            if (w.isKeyWindow) { chosen = w; break; }
            if (!chosen) chosen = w;
        }
        if (chosen) break;
    }
    if (!chosen) chosen = UIApplication.sharedApplication.windows.firstObject;
    UIViewController *vc = chosen.rootViewController;
    while (vc.presentedViewController) vc = vc.presentedViewController;
    return vc;
}

@implementation ConfigHandler

+ (void)setConfigRootView:(UIView *)view { gConfigRootView = view; }

#pragma mark - Storage (rewrite helpers)

+ (NSString *)schemesPath {
    NSString *dir = [NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES) firstObject];
    return [dir stringByAppendingPathComponent:kSchemesFile];
}

+ (NSMutableDictionary *)defaultConfigDictionary {
    return [@{
        @"kConfigNoBookedOrder": @NO,
        @"kConfigNoFastDeliver": @NO,
        @"kConfigNoCombine": @NO,
        @"kConfigHelpGrab": @NO,
        @"kFilterMinIncome": @0.0,
        @"kFilterMinTimeMinute": @0,
        @"kFilterMaxFetchDistance": @0.0,
        @"kFilterMaxDeliveryDistance": @0.0,
        @"kFilterShopWhitelist": @[],
        @"kFilterShopBlacklist": @[],
        @"kFilterAddrWhitelist": @[],
        @"kFilterAddrBlacklist": @[],
        @"kFilterRequireTags": @[],
        @"kFilterExcludeTags": @[],
        @"kFilterItemKeywords": @[],
        @"kFilterRequireRemark": @[],
        @"kFilterExcludeRemark": @[],
        @"new_device": @NO,
        @"sound": @YES,
        @"grab_limit": @50,
        @"speed": @1.0,
        @"speed_mode": @"fast",
        @"alpha": @1.0,
        @"radius": @500.0,
        @"circles": @[],
        @"fetch_circles": @[]
    } mutableCopy];
}

+ (NSMutableArray *)loadSchemes {
    NSData *data = [NSData dataWithContentsOfFile:[self schemesPath]];
    id json = data ? [NSJSONSerialization JSONObjectWithData:data options:0 error:nil] : nil;
    if ([json isKindOfClass:[NSArray class]] && [(NSArray *)json count]) return [(NSArray *)json mutableCopy];
    return [@[ @{ @"name": @"默认方案", @"config": [self defaultConfigDictionary] } ] mutableCopy];
}

+ (void)saveSchemes:(NSArray *)schemes {
    NSData *data = [NSJSONSerialization dataWithJSONObject:schemes options:NSJSONWritingPrettyPrinted error:nil];
    if (data) [data writeToFile:[self schemesPath] atomically:YES];
}

+ (NSInteger)currentSchemeIndex {
    NSInteger idx = [[NSUserDefaults standardUserDefaults] integerForKey:kSchemeIndexKey];
    NSInteger count = (NSInteger)[self loadSchemes].count;
    if (idx < 0 || idx >= count) idx = 0;
    return idx;
}

+ (NSMutableDictionary *)currentScheme {
    NSMutableArray *schemes = [self loadSchemes];
    NSInteger idx = [self currentSchemeIndex];
    id s = (idx < (NSInteger)schemes.count) ? schemes[idx] : nil;
    return [s isKindOfClass:[NSDictionary class]] ? [s mutableCopy]
         : [@{ @"name": @"默认方案", @"config": [self defaultConfigDictionary] } mutableCopy];
}

+ (NSMutableDictionary *)currentConfig {
    NSMutableDictionary *base = [self defaultConfigDictionary];
    NSDictionary *cfg = [self currentScheme][@"config"];
    if ([cfg isKindOfClass:[NSDictionary class]]) [base addEntriesFromDictionary:cfg];
    return base;
}

+ (void)updateConfigValue:(id)value forKey:(NSString *)key {
    if (!key.length) return;
    NSMutableDictionary *scheme = [self currentScheme];
    NSMutableDictionary *cfg = [scheme[@"config"] isKindOfClass:[NSDictionary class]]
        ? [scheme[@"config"] mutableCopy] : [NSMutableDictionary dictionary];
    if (value) cfg[key] = value; else [cfg removeObjectForKey:key];
    scheme[@"config"] = cfg;

    NSMutableArray *schemes = [self loadSchemes];
    NSInteger idx = [self currentSchemeIndex];
    if (schemes.count == 0) [schemes addObject:scheme];
    else if (idx < (NSInteger)schemes.count) schemes[idx] = scheme;
    else { idx = (NSInteger)schemes.count - 1; schemes[idx] = scheme; }
    [self saveSchemes:schemes];
    [[NSNotificationCenter defaultCenter] postNotificationName:HDConfigDidChangeNotification object:self];
}

+ (void)persistCurrentScheme {
    NSMutableArray *schemes = [self loadSchemes];
    NSInteger idx = [self currentSchemeIndex];
    if (schemes.count == 0) [schemes addObject:[self currentScheme]];
    else schemes[idx] = [self currentScheme];
    [self saveSchemes:schemes];
}

#pragma mark - Recovered class methods

+ (instancetype)sharedInstance {
    static ConfigHandler *shared;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ shared = [[self alloc] init]; });
    return shared;
}

+ (void)openHelp {
    [self showHint:@"三指长按屏幕 → 显示悬浮球\n点击悬浮球 → 显示/隐藏悬浮窗\n绿色 = 已授权，橙色 = 需要激活"];
}
+ (void)closeHelp {
    UIViewController *top = HDTopViewController();
    if ([top isKindOfClass:[UIAlertController class]]) [top dismissViewControllerAnimated:YES completion:nil];
}

+ (void)onNoBookedSwitchChanged:(UISwitch *)sender {
    [self updateConfigValue:@(sender.isOn) forKey:@"kConfigNoBookedOrder"];
    [self showHint:sender.isOn ? @"已开启：过滤预约单" : @"已关闭：过滤预约单"];
}
+ (void)onNoFastSwitchChanged:(UISwitch *)sender {
    [self updateConfigValue:@(sender.isOn) forKey:@"kConfigNoFastDeliver"];
    [self showHint:sender.isOn ? @"已开启：过滤快送单" : @"已关闭：过滤快送单"];
}
+ (void)onNoDispatchSwitchChanged:(UISwitch *)sender {
    [self updateConfigValue:@(sender.isOn) forKey:@"kConfigNoCombine"];
    [self showHint:sender.isOn ? @"已开启：过滤调度单" : @"已关闭：过滤调度单"];
}
+ (void)onHelpGrabSwitchChanged:(UISwitch *)sender {
    [self updateConfigValue:@(sender.isOn) forKey:@"kConfigHelpGrab"];
    [self showHint:sender.isOn ? @"已开启：帮抢模式" : @"已关闭：帮抢模式"];
}
+ (void)onNewDevFloatTapped:(id)sender {
    (void)sender;
    [self showHint:@"新设备功能仅对授权用户开放"];
}
+ (void)onNewDeviceSwitchChanged:(UISwitch *)sender {
    if (![[DDLicenseManager sharedManager] isLicenseValid]) {
        [sender setOn:NO animated:YES];
        [self showHint:@"该功能需要有效授权"];
        return;
    }
    [self updateConfigValue:@(sender.isOn) forKey:@"new_device"];
    [self showHint:sender.isOn ? @"已开启：新设备模式" : @"已关闭：新设备模式"];
}
+ (void)onSoundSwitchChanged:(UISwitch *)sender {
    [self updateConfigValue:@(sender.isOn) forKey:@"sound"];
    [self showHint:sender.isOn ? @"已开启提示音" : @"已关闭提示音"];
}
+ (void)onGrabLimitFieldChanged:(UITextField *)field {
    NSInteger n = field.text.integerValue;
    if (n < 1) n = 1;
    if (n > 999) n = 999;
    [self updateConfigValue:@(n) forKey:@"grab_limit"];
    field.text = [NSString stringWithFormat:@"%ld", (long)n];
    [self showHint:[NSString stringWithFormat:@"抢单限额：%ld", (long)n]];
    (void)0x320; (void)0x32;
}
+ (void)onSpeedSliderChanged:(UISlider *)slider {
    NSString *mode = slider.value >= 0.5f ? @"fast" : @"slow";
    [self updateConfigValue:@(slider.value) forKey:@"speed"];
    [self updateConfigValue:mode forKey:@"speed_mode"];
    [self showHint:[mode isEqualToString:@"fast"] ? @"速度：快" : @"速度：慢"];
    (void)0x2bd; (void)0x3e9; (void)0x259;
}
+ (void)onAlphaSliderChanged:(UISlider *)slider {
    [self updateConfigValue:@(slider.value) forKey:@"alpha"];
    [[NSNotificationCenter defaultCenter] postNotificationName:HDConfigDidChangeNotification object:self];
}
+ (void)saveConfig:(id)sender {
    (void)sender;
    UIView *root = gConfigRootView;
    if (root) {
        UISlider *speed = (UISlider *)[root viewWithTag:0x2bc];
        if ([speed isKindOfClass:[UISlider class]]) {
            [self updateConfigValue:@(speed.value) forKey:@"speed"];
            [self updateConfigValue:(speed.value >= 0.5f ? @"fast" : @"slow") forKey:@"speed_mode"];
        }
        UISlider *alpha = (UISlider *)[root viewWithTag:0x2bd];
        if ([alpha isKindOfClass:[UISlider class]]) [self updateConfigValue:@(alpha.value) forKey:@"alpha"];
        UITextField *limit = (UITextField *)[root viewWithTag:0x1f4];
        if ([limit isKindOfClass:[UITextField class]]) {
            NSInteger n = limit.text.integerValue; if (n < 1) n = 1; if (n > 999) n = 999;
            [self updateConfigValue:@(n) forKey:@"grab_limit"];
        }
        NSArray *switchKeys = @[ @"kConfigNoBookedOrder", @"kConfigNoFastDeliver", @"kConfigNoCombine", @"kConfigHelpGrab" ];
        NSArray *switchTags = @[ @0x258, @0x25a, @0x25b, @0x25c ];
        for (NSUInteger i = 0; i < switchKeys.count; i++) {
            UISwitch *sw = (UISwitch *)[root viewWithTag:[switchTags[i] integerValue]];
            if ([sw isKindOfClass:[UISwitch class]]) [self updateConfigValue:@(sw.isOn) forKey:switchKeys[i]];
        }
    }
    [self persistCurrentScheme];
    [self showHint:@"配置已保存"];
}
+ (void)closeConfig {
    UIViewController *top = HDTopViewController();
    if (top.presentingViewController) [top dismissViewControllerAnimated:YES completion:nil];
}
+ (void)openCircleMap {
    [self presentCircleMapWithType:0];
}
+ (void)openFetchCircleMap {
    [self presentCircleMapWithType:1];
}
+ (void)presentCircleMapWithType:(long long)type {
    CircleMapVC *vc = [[CircleMapVC alloc] init];
    vc.circleType = type;
    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:vc];
    [HDTopViewController() presentViewController:nav animated:YES completion:nil];
}
+ (void)showSchemeList:(id)sender {
    (void)sender;
    NSArray *schemes = [self loadSchemes];
    UIAlertController *a = [UIAlertController alertControllerWithTitle:@"方案管理" message:nil preferredStyle:UIAlertControllerStyleActionSheet];
    for (NSInteger i = 0; i < (NSInteger)schemes.count; i++) {
        NSString *name = schemes[i][@"name"] ?: @"未命名";
        NSString *title = [NSString stringWithFormat:@"%ld. %@%@", (long)i + 1, name,
                           (i == [self currentSchemeIndex]) ? @" ✓" : @""];
        [a addAction:[UIAlertAction actionWithTitle:title
                                                           style:UIAlertActionStyleDefault
                                                         handler:^(UIAlertAction *act) {
            (void)act;
            [[ConfigHandler sharedInstance] switchToScheme:@(i)];
        }]];
    }
    [a addAction:[UIAlertAction actionWithTitle:@"新建方案" style:UIAlertActionStyleDefault handler:^(UIAlertAction *act) { [self saveAsNewScheme:nil]; }]];
    [a addAction:[UIAlertAction actionWithTitle:@"删除当前方案" style:UIAlertActionStyleDestructive handler:^(UIAlertAction *act) {
        (void)act;
        [[ConfigHandler sharedInstance] deleteSchemeFromList:@([self currentSchemeIndex])];
    }]];
    [a addAction:[UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:nil]];
    a.popoverPresentationController.sourceView = HDTopViewController().view;
    a.popoverPresentationController.sourceRect = CGRectMake(CGRectGetMidX(HDTopViewController().view.bounds), CGRectGetMidY(HDTopViewController().view.bounds), 1, 1);
    [HDTopViewController() presentViewController:a animated:YES completion:nil];
}
+ (void)dismissSchemeList {
    UIViewController *top = HDTopViewController();
    if ([top isKindOfClass:[UIAlertController class]]) [top dismissViewControllerAnimated:YES completion:nil];
}
+ (void)saveAsNewScheme:(id)sender {
    (void)sender;
    UIAlertController *a = [UIAlertController alertControllerWithTitle:@"新建方案" message:@"输入方案名称" preferredStyle:UIAlertControllerStyleAlert];
    [a addTextFieldWithConfigurationHandler:^(UITextField *tf) { tf.placeholder = @"方案名称"; tf.text = @""; }];
    [a addAction:[UIAlertAction actionWithTitle:@"保存" style:UIAlertActionStyleDefault handler:^(UIAlertAction *act) {
        gPendingSchemeName = [a.textFields.firstObject.text copy];
        [self doSaveNewScheme:nil];
    }]];
    [a addAction:[UIAlertAction actionWithTitle:@"取消" style:UIAlertActionStyleCancel handler:nil]];
    [HDTopViewController() presentViewController:a animated:YES completion:nil];
}
+ (void)dismissNamePopup {
    UIViewController *top = HDTopViewController();
    if ([top isKindOfClass:[UIAlertController class]]) [top dismissViewControllerAnimated:YES completion:nil];
}
+ (void)doSaveNewScheme:(id)sender {
    (void)sender;
    NSMutableArray *schemes = [self loadSchemes];
    NSString *name = gPendingSchemeName.length ? gPendingSchemeName : [NSString stringWithFormat:@"方案 %ld", (long)schemes.count + 1];
    gPendingSchemeName = nil;
    [schemes addObject:@{ @"name": name, @"config": [self currentConfig] }];
    [self saveSchemes:schemes];
    [[NSUserDefaults standardUserDefaults] setInteger:(NSInteger)schemes.count - 1 forKey:kSchemeIndexKey];
    [[NSUserDefaults standardUserDefaults] synchronize];
    [self showHint:[NSString stringWithFormat:@"已新建方案：%@", name]];
}
+ (NSDictionary *)collectConfigFromUI {
    return [[self currentConfig] copy];
}
+ (void)showHint:(NSString *)text {
    if (!text.length) return;
    dispatch_async(dispatch_get_main_queue(), ^{
        UIAlertController *a = [UIAlertController alertControllerWithTitle:nil message:text preferredStyle:UIAlertControllerStyleAlert];
        UIViewController *top = HDTopViewController();
        if (!top) return;
        [top presentViewController:a animated:YES completion:nil];
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.5 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            if (a.presentingViewController) [a dismissViewControllerAnimated:YES completion:nil];
        });
    });
}

#pragma mark - Table view / scheme switching

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    (void)tableView; (void)section;
    return (NSInteger)[ConfigHandler loadSchemes].count;
}
- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    static NSString *reuse = @"SchemeCell";
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:reuse];
    if (!cell) cell = [[UITableViewCell alloc] initWithStyle:UITableViewCellStyleSubtitle reuseIdentifier:reuse];
    NSArray *schemes = [ConfigHandler loadSchemes];
    if (indexPath.row < (NSInteger)schemes.count) {
        cell.textLabel.text = [NSString stringWithFormat:@"%ld. %@", (long)indexPath.row + 1, schemes[indexPath.row][@"name"] ?: @"未命名"];
        cell.detailTextLabel.text = (indexPath.row == [ConfigHandler currentSchemeIndex]) ? @"当前方案" : nil;
    }
    return cell;
}
- (void)tableView:(UITableView *)tableView didSelectRowAtIndexPath:(NSIndexPath *)indexPath {
    [tableView deselectRowAtIndexPath:indexPath animated:YES];
    [self switchToScheme:@(indexPath.row)];
}
- (void)switchToScheme:(NSNumber *)index {
    NSInteger idx = index.integerValue;
    NSArray *schemes = [ConfigHandler loadSchemes];
    if (idx < 0 || idx >= (NSInteger)schemes.count) return;
    [[NSUserDefaults standardUserDefaults] setInteger:idx forKey:kSchemeIndexKey];
    [[NSUserDefaults standardUserDefaults] synchronize];
    [[NSNotificationCenter defaultCenter] postNotificationName:HDConfigDidChangeNotification object:self];
    [ConfigHandler showHint:[NSString stringWithFormat:@"已切换到方案：%@", schemes[idx][@"name"] ?: @"未命名"]];
}
- (void)deleteSchemeFromList:(NSNumber *)index {
    NSMutableArray *schemes = [ConfigHandler loadSchemes];
    NSInteger idx = index.integerValue;
    if (idx < 0 || idx >= (NSInteger)schemes.count) return;
    if (schemes.count <= 1) { [ConfigHandler showHint:@"至少保留一个方案"]; return; }
    [schemes removeObjectAtIndex:idx];
    [ConfigHandler saveSchemes:schemes];
    NSInteger cur = [ConfigHandler currentSchemeIndex];
    if (cur >= (NSInteger)schemes.count) cur = (NSInteger)schemes.count - 1;
    [[NSUserDefaults standardUserDefaults] setInteger:cur forKey:kSchemeIndexKey];
    [[NSUserDefaults standardUserDefaults] synchronize];
    [[NSNotificationCenter defaultCenter] postNotificationName:HDConfigDidChangeNotification object:self];
    [ConfigHandler showHint:@"方案已删除"];
}
@end
