#import <UIKit/UIKit.h>

extern NSString *const HDConfigDidChangeNotification;
UIViewController *HDTopViewController(void);

@interface ConfigHandler : NSObject <UITableViewDataSource, UITableViewDelegate>
+ (instancetype)sharedInstance;
+ (void)openHelp;
+ (void)closeHelp;
+ (void)onNoBookedSwitchChanged:(UISwitch *)sender;
+ (void)onNoFastSwitchChanged:(UISwitch *)sender;
+ (void)onNoDispatchSwitchChanged:(UISwitch *)sender;
+ (void)onHelpGrabSwitchChanged:(UISwitch *)sender;
+ (void)onNewDevFloatTapped:(id)sender;
+ (void)onNewDeviceSwitchChanged:(UISwitch *)sender;
+ (void)onSoundSwitchChanged:(UISwitch *)sender;
+ (void)onGrabLimitFieldChanged:(UITextField *)field;
+ (void)onSpeedSliderChanged:(UISlider *)slider;
+ (void)saveConfig:(id)sender;
+ (void)closeConfig;
+ (void)onAlphaSliderChanged:(UISlider *)slider;
+ (void)openCircleMap;
+ (void)openFetchCircleMap;
+ (void)presentCircleMapWithType:(long long)type;
+ (void)showSchemeList:(id)sender;
+ (void)dismissSchemeList;
+ (void)saveAsNewScheme:(id)sender;
+ (void)dismissNamePopup;
+ (void)doSaveNewScheme:(id)sender;
+ (NSDictionary *)collectConfigFromUI;
+ (void)showHint:(NSString *)text;
+ (void)setConfigRootView:(UIView *)view;
// Rewrite helpers (used by the reimplemented UI layer).
+ (NSMutableArray *)loadSchemes;
+ (void)saveSchemes:(NSArray *)schemes;
+ (NSMutableDictionary *)defaultConfigDictionary;
+ (NSInteger)currentSchemeIndex;
+ (NSMutableDictionary *)currentScheme;
+ (NSMutableDictionary *)currentConfig;
+ (void)updateConfigValue:(id)value forKey:(NSString *)key;
+ (void)persistCurrentScheme;
- (void)switchToScheme:(NSNumber *)index;
- (void)deleteSchemeFromList:(NSNumber *)index;
@end
