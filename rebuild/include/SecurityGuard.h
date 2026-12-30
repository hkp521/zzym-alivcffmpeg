#import <Foundation/Foundation.h>

@interface SecurityGuard : NSObject
+ (instancetype)sharedGuard;
- (void)startMonitoring;
- (BOOL)isFridaDetected;
- (BOOL)isDebugged;
- (BOOL)hasFridaEnvironment;
- (void)performSecurityCheck;
- (void)startPeriodicCheck;
- (void)periodicCheck;
- (NSArray<NSString *> *)getInjectedLibraries;
- (BOOL)isSuspiciousLibrary:(NSString *)name;
- (void)performOneTimeSecurityCheck;
- (void)reportSecurityEventOnce:(NSString *)eventType libraryName:(NSString *)libraryName;
- (void)disableAndCrash;
- (void)forceCrash;
- (NSString *)deviceModel;
@end
