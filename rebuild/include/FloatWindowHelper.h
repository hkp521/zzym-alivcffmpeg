#import <UIKit/UIKit.h>

@interface FloatWindowHelper : NSObject
+ (void)onRefreshButton:(UIButton *)sender;
+ (void)onMasterButton:(UIButton *)sender;
+ (void)openConfig;
+ (void)onMoreButton:(UIButton *)sender;
+ (void)closeFloat;
+ (void)handlePan:(UIPanGestureRecognizer *)pan;
+ (void)showFloatWindow;
+ (void)updateFloatUI;
+ (void)configDidChange:(NSNotification *)note;
@end
