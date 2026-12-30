#import <Foundation/Foundation.h>

extern NSString *const HDMaintenanceDidFinishNotification;

/// Startup cleanup recovered from 0x26f24 / 0x2c314 / 0x2c874.
FOUNDATION_EXPORT void HDCleanupStartupArtifacts(void);
/// Dyld-image / binary integrity guard recovered from 0x679c0 / 0x8447c / 0x851d4.
FOUNDATION_EXPORT BOOL HDVerifyRuntimeIntegrity(void);
/// Optional companion-dylib list used by 0x8447c; defaults to the paths present
/// in NSUserDefaults under "hd_extra_dylibs" (never auto-downloads anything).
FOUNDATION_EXPORT NSArray<NSString *> *HDOptionalDylibPaths(void);
