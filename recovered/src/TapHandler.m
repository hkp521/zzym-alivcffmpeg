// Reconstructed from alivcffmpeg.dylib — gesture entry points that open the float window.
#import "include/TapHandler.h"
#import "include/DDLicenseManager.h"
#import "include/FloatWindowHelper.h"
#import "include/SimpleRiderManager.h"

@implementation TapHandler
// 0x26af0
+ (void)showFloatWindow {
    if (![[DDLicenseManager sharedManager] isLicenseValid]) {
        NSString *rid = [[SimpleRiderManager sharedManager] getRiderId];
        [[DDLicenseManager sharedManager] showLicenseWindowWithRiderId:rid];
        return;
    }
    [FloatWindowHelper showFloatWindow];
}

// 0x26c30 — fired by the three-finger long press; only reacts to Began.
+ (void)handleThreeFingerLongPress:(UILongPressGestureRecognizer *)g {
    if (g.state == UIGestureRecognizerStateBegan) [self showFloatWindow];
}

// 0x26c88 / 0x26ca0 — both tool-label taps route to the float window.
+ (void)handleAcceptToolLabelTap { [self showFloatWindow]; }
+ (void)handleWorkToolLabelTap { [self showFloatWindow]; }
@end
