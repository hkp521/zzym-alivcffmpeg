#import <UIKit/UIKit.h>

@interface DDLicenseManager : NSObject
@property (nonatomic, readonly) BOOL isLicenseValid;
@property (nonatomic, readonly) NSString *deviceId;
@property (nonatomic, readonly) BOOL isShowingWindow;
@property (nonatomic, readonly) BOOL userDismissed;
@property (nonatomic, readonly) NSDate *licenseExpireDate;
+ (instancetype)sharedManager;
+ (void)unbindFromConfig;
- (NSString *)generateDeviceId;
- (NSString *)getBoundRiderId;
- (void)clearBoundRiderId;
- (NSString *)deviceModel;
- (void)saveCrashLog:(NSString *)reason message:(NSString *)message;
- (void)forceCrash;
- (NSString *)loadFromCache;
- (void)saveToCache:(NSString *)blob;
- (void)saveLicenseKeyToKeychain:(NSString *)licenseKey;
- (NSString *)loadLicenseKeyFromKeychain;
- (void)deleteLicenseKeyFromKeychain;
- (NSArray<NSString *> *)getCurrentInjectedLibraries;
- (void)activateLicense:(NSString *)licenseKey riderId:(NSString *)riderId
           selectedMode:(long long)mode completion:(void (^)(BOOL ok, NSString *message))completion;
- (void)closeLicenseWindow;
- (void)unbindLicense:(NSString *)licenseKey;
- (void)showLicenseWindowWithRiderId:(NSString *)riderId;
- (void)activateButtonTapped:(UIButton *)sender;
- (id)hideLicenseWindow;
- (void)unbindButtonTapped:(UIButton *)sender;
- (id)checkSavedLicense;
- (id)autoActivateFromKeychain;
- (void)clearLicenseStateForReactivation;
@end
