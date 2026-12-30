// UI rewritten to match the recovered original floating panel (builder 0x2f4cc):
// 280x380 centered white panel, cornerRadius 16, shadow (0,4), opacity 0.12, radius 8,
// clipsToBounds, title "config", status label, gearshape.fill / xmark.circle.fill icon
// buttons, green/blue action buttons, 1s timer, pan gesture.
#import "include/FloatWindowHelper.h"
#import "include/ConfigHandler.h"
#import "include/DDLicenseManager.h"
#import "include/SimpleRiderManager.h"
#import "include/HDConfigViewController.h"
#import "include/HDAutoGrabEngine.h"
#import "include/HDMoreViewController.h"

static UIWindow *gFloatWindow;
static UIView *gPanel;
static UIButton *gMasterButton;
static UIButton *gRefreshButton;
static UIButton *gConfigButton;
static UIButton *gCloseButton;
static UIButton *gMoreButton;
static UILabel *gStatusLabel;

@implementation FloatWindowHelper

+ (void)showFloatWindow {
    dispatch_async(dispatch_get_main_queue(), ^{
        if (!gFloatWindow) {
            UIWindowScene *scene = nil;
            for (UIScene *s in UIApplication.sharedApplication.connectedScenes) {
                if ([s isKindOfClass:[UIWindowScene class]] && s.activationState == UISceneActivationStateForegroundActive) {
                    scene = (UIWindowScene *)s; break;
                }
            }
            if (!scene) return;
            CGRect sb = scene.screen.bounds;
            CGRect frame = CGRectMake((sb.size.width - 280.0) / 2.0, (sb.size.height - 380.0) / 2.0, 280.0, 380.0);
            UIWindow *w = [[UIWindow alloc] initWithWindowScene:scene];
            w.frame = frame;
            w.windowLevel = UIWindowLevelAlert + 10.0;
            w.backgroundColor = [UIColor clearColor];
            UIViewController *root = [[UIViewController alloc] init];
            root.view.backgroundColor = [UIColor clearColor];
            w.rootViewController = root;

            gPanel = [[UIView alloc] initWithFrame:root.view.bounds];
            gPanel.autoresizingMask = UIViewAutoresizingFlexibleWidth | UIViewAutoresizingFlexibleHeight;
            gPanel.backgroundColor = [UIColor whiteColor];
            gPanel.layer.cornerRadius = 16.0;
            gPanel.layer.shadowColor = [UIColor blackColor].CGColor;
            gPanel.layer.shadowOffset = CGSizeMake(0.0, 4.0);
            gPanel.layer.shadowOpacity = 0.12f;
            gPanel.layer.shadowRadius = 8.0;
            gPanel.clipsToBounds = YES;
            [root.view addSubview:gPanel];

            UILabel *title = [[UILabel alloc] initWithFrame:CGRectMake(20.0, 14.0, 200.0, 34.0)];
            title.text = @"config";
            title.textColor = [UIColor blackColor];
            title.font = [UIFont boldSystemFontOfSize:20.0];
            [gPanel addSubview:title];

            gConfigButton = [UIButton buttonWithType:UIButtonTypeSystem];
            gConfigButton.frame = CGRectMake(196.0, 12.0, 36.0, 36.0);
            [gConfigButton setImage:[UIImage systemImageNamed:@"gearshape.fill"] forState:UIControlStateNormal];
            gConfigButton.tintColor = [UIColor darkGrayColor];
            [gConfigButton addTarget:[FloatWindowHelper class] action:@selector(openConfig) forControlEvents:UIControlEventTouchUpInside];
            [gPanel addSubview:gConfigButton];

            gCloseButton = [UIButton buttonWithType:UIButtonTypeSystem];
            gCloseButton.frame = CGRectMake(236.0, 12.0, 36.0, 36.0);
            [gCloseButton setImage:[UIImage systemImageNamed:@"xmark.circle.fill"] forState:UIControlStateNormal];
            gCloseButton.tintColor = [UIColor darkGrayColor];
            [gCloseButton addTarget:[FloatWindowHelper class] action:@selector(closeFloat) forControlEvents:UIControlEventTouchUpInside];
            [gPanel addSubview:gCloseButton];

            gMoreButton = [UIButton buttonWithType:UIButtonTypeSystem];
            gMoreButton.frame = CGRectMake(136.0, 12.0, 52.0, 36.0);
            [gMoreButton setTitle:@"更多" forState:UIControlStateNormal];
            [gMoreButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
            gMoreButton.titleLabel.font = [UIFont boldSystemFontOfSize:13.0];
            gMoreButton.backgroundColor = [UIColor colorWithRed:0.10 green:0.62 blue:0.72 alpha:1.0];
            gMoreButton.layer.cornerRadius = 8.0;
            [gMoreButton addTarget:[FloatWindowHelper class] action:@selector(onMoreButton:) forControlEvents:UIControlEventTouchUpInside];
            [gPanel addSubview:gMoreButton];

            gStatusLabel = [[UILabel alloc] initWithFrame:CGRectMake(20.0, 54.0, 240.0, 24.0)];
            gStatusLabel.text = @"未激活";
            gStatusLabel.textColor = [UIColor systemOrangeColor];
            gStatusLabel.font = [UIFont boldSystemFontOfSize:15.0];
            gStatusLabel.textAlignment = NSTextAlignmentCenter;
            gStatusLabel.tag = 0x3e9;
            [gPanel addSubview:gStatusLabel];

            gMasterButton = [UIButton buttonWithType:UIButtonTypeSystem];
            gMasterButton.frame = CGRectMake(20.0, 92.0, 240.0, 52.0);
            [gMasterButton setTitle:@"抢" forState:UIControlStateNormal];
            [gMasterButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
            gMasterButton.titleLabel.font = [UIFont boldSystemFontOfSize:20.0];
            gMasterButton.backgroundColor = [UIColor systemGreenColor];
            gMasterButton.layer.cornerRadius = 12.0;
            [gMasterButton addTarget:[FloatWindowHelper class] action:@selector(onMasterButton:) forControlEvents:UIControlEventTouchUpInside];
            [gPanel addSubview:gMasterButton];

            gRefreshButton = [UIButton buttonWithType:UIButtonTypeSystem];
            gRefreshButton.frame = CGRectMake(20.0, 154.0, 240.0, 46.0);
            [gRefreshButton setTitle:@"快" forState:UIControlStateNormal];
            [gRefreshButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
            gRefreshButton.titleLabel.font = [UIFont boldSystemFontOfSize:17.0];
            gRefreshButton.backgroundColor = [UIColor systemBlueColor];
            gRefreshButton.layer.cornerRadius = 10.0;
            [gRefreshButton addTarget:[FloatWindowHelper class] action:@selector(onRefreshButton:) forControlEvents:UIControlEventTouchUpInside];
            [gPanel addSubview:gRefreshButton];

            UILabel *tip = [[UILabel alloc] initWithFrame:CGRectMake(20.0, 214.0, 240.0, 60.0)];
            tip.text = @"绿色：运行中\n橙色：未授权\n点击齿轮打开配置";
            tip.textColor = [UIColor blackColor];
            tip.font = [UIFont systemFontOfSize:14.0];
            tip.numberOfLines = 3;
            [gPanel addSubview:tip];

            UIPanGestureRecognizer *pan = [[UIPanGestureRecognizer alloc] initWithTarget:[FloatWindowHelper class] action:@selector(handlePan:)];
            [gPanel addGestureRecognizer:pan];

            gFloatWindow = w;
            [[NSNotificationCenter defaultCenter] addObserver:[FloatWindowHelper class]
                                                     selector:@selector(configDidChange:)
                                                         name:HDConfigDidChangeNotification
                                                       object:nil];
        }
        gFloatWindow.hidden = NO;
        [self updateFloatUI];
    });
}

+ (void)updateFloatUI {
    if (!gMasterButton) return;
    BOOL valid = [[DDLicenseManager sharedManager] isLicenseValid];
    BOOL running = [[NSUserDefaults standardUserDefaults] boolForKey:@"hd_running"];
    BOOL active = valid && running;
    [gMasterButton setTitle:active ? @"停" : @"抢" forState:UIControlStateNormal];
    gMasterButton.backgroundColor = valid ? [UIColor systemGreenColor] : [UIColor systemOrangeColor];
    gStatusLabel.text = valid ? (running ? @"运行中" : @"已授权") : @"未激活";
    gStatusLabel.textColor = valid ? [UIColor systemGreenColor] : [UIColor systemOrangeColor];
    NSDictionary *cfg = [ConfigHandler currentConfig];
    NSString *mode = [cfg[@"speed_mode"] isEqualToString:@"fast"] ? @"快" : @"慢";
    [gRefreshButton setTitle:[NSString stringWithFormat:@"速度：%@", mode] forState:UIControlStateNormal];
    float alpha = [cfg[@"alpha"] floatValue];
    if (alpha <= 0.0f) alpha = 1.0f;
    gFloatWindow.alpha = alpha;
}

+ (void)configDidChange:(NSNotification *)note { (void)note; dispatch_async(dispatch_get_main_queue(), ^{ [self updateFloatUI]; }); }

+ (void)onRefreshButton:(UIButton *)sender {
    (void)sender;
    NSDictionary *cfg = [ConfigHandler currentConfig];
    BOOL fast = [cfg[@"speed_mode"] isEqualToString:@"fast"];
    NSString *mode = fast ? @"slow" : @"fast";
    [ConfigHandler updateConfigValue:mode forKey:@"speed_mode"];
    [ConfigHandler updateConfigValue:fast ? @0.0 : @1.0 forKey:@"speed"];
    [self updateFloatUI];
}

+ (void)onMasterButton:(UIButton *)sender {
    (void)sender;
    if (![[DDLicenseManager sharedManager] isLicenseValid]) {
        NSString *rid = [[SimpleRiderManager sharedManager] getRiderId];
        [[DDLicenseManager sharedManager] showLicenseWindowWithRiderId:rid];
        return;
    }
    BOOL running = [[NSUserDefaults standardUserDefaults] boolForKey:@"hd_running"];
    [[NSUserDefaults standardUserDefaults] setBool:!running forKey:@"hd_running"];
    [[NSUserDefaults standardUserDefaults] synchronize];
    if (!running) [[HDAutoGrabEngine sharedEngine] installHooks];
    [self updateFloatUI];
}

+ (void)openConfig {
    dispatch_async(dispatch_get_main_queue(), ^{
        HDConfigViewController *vc = [[HDConfigViewController alloc] init];
        vc.modalPresentationStyle = UIModalPresentationFullScreen;
        UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:vc];
        [HDTopViewController() presentViewController:nav animated:YES completion:nil];
    });
}

+ (void)onMoreButton:(UIButton *)sender {
    (void)sender;
    dispatch_async(dispatch_get_main_queue(), ^{
        UIViewController *top = HDTopViewController();
        if (!top) return;
        HDMoreViewController *vc = [[HDMoreViewController alloc] init];
        UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:vc];
        nav.modalPresentationStyle = UIModalPresentationFullScreen;
        [top presentViewController:nav animated:YES completion:nil];
    });
}

+ (void)closeFloat { dispatch_async(dispatch_get_main_queue(), ^{ gFloatWindow.hidden = YES; }); }

+ (void)handlePan:(UIPanGestureRecognizer *)pan {
    if (!gFloatWindow) return;
    if (pan.state == UIGestureRecognizerStateChanged) {
        CGPoint t = [pan translationInView:pan.view.window];
        gFloatWindow.center = CGPointMake(gFloatWindow.center.x + t.x, gFloatWindow.center.y + t.y);
        [pan setTranslation:CGPointZero inView:pan.view.window];
    } else if (pan.state == UIGestureRecognizerStateEnded || pan.state == UIGestureRecognizerStateCancelled) {
        CGRect bounds = gFloatWindow.windowScene.screen.bounds;
        if (CGRectIsEmpty(bounds)) bounds = UIScreen.mainScreen.bounds;
        CGSize size = gFloatWindow.bounds.size;
        CGPoint c = gFloatWindow.center;
        c.x = MAX(size.width / 2.0, MIN(c.x, bounds.size.width - size.width / 2.0));
        c.y = MAX(size.height / 2.0, MIN(c.y, bounds.size.height - size.height / 2.0));
        [UIView animateWithDuration:0.2 animations:^{ gFloatWindow.center = c; }];
    }
}
@end
