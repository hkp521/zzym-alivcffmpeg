// Reconstructed entry glue. The original binary had eight S_INIT_FUNC_OFFSETS
// initialisers (0x26dec, 0x26f24, 0x2b1f0, 0x2c314, 0x2c874, 0x2da44, 0x679c0,
// 0x851d4). Their exact bodies are in recovered/disasm/_C_functions.s; this
// file wires the recovered classes together in the same order visible from
// the metadata (security checks first, then licence, then UI/loader).
#import <Foundation/Foundation.h>
#import <dispatch/dispatch.h>
#import <substrate.h>
#import "include/RecoveredTweak.h"
#import "include/HDAutoGrabEngine.h"
#import "include/HDLocationHook.h"
#import "include/HDNetworkHook.h"
#import "include/HDSecurityHook.h"
#import "include/HDMaintenance.h"
#import "include/HDAutoRoute.h"

%ctor {
    @autoreleasepool {
        // 0x26dec: jailbreak-detection hook installation (SecurityGuard related).
        // 0x26f24: main bootstrap (cache paths, KSCrash dirs, UI helpers).
        HDCleanupStartupArtifacts();
        [[SimpleRiderManager sharedManager] refreshRiderInfo];
        [[RiderIdDetector sharedDetector] startMonitoring];
        [[SecurityGuard sharedGuard] performSecurityCheck];
        [[DDLicenseManager sharedManager] checkSavedLicense];
        [SilentVerifier start];
        [HDDylibLoader load];
        [HDAutoRoute shared];
        [HDSecurityHook installHooks];
        [HDLocationHook installHooks];
        [HDNetworkHook installHooks];
        [[HDAutoGrabEngine sharedEngine] installHooks];
        NSLog(@"[HDMaint] runtime integrity=%d", HDVerifyRuntimeIntegrity());
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [[HDAutoGrabEngine sharedEngine] installHooks];
        });
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(3.0 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            [[HDAutoGrabEngine sharedEngine] installHooks];
        });
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2.0 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{ [TapHandler showFloatWindow]; });
    }
}
