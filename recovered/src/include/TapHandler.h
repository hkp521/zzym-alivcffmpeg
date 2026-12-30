#import <UIKit/UIKit.h>

@interface TapHandler : NSObject
+ (void)showFloatWindow;
+ (void)handleThreeFingerLongPress:(UILongPressGestureRecognizer *)gesture;
+ (void)handleAcceptToolLabelTap;
+ (void)handleWorkToolLabelTap;
@end
