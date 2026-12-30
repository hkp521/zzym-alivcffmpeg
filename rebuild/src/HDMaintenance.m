// Recovered startup-maintenance and integrity checks.
// 0x26f24 removes old order/KSCrash/JDCrash caches during the main bootstrap.
// 0x2c314 removes tmp/nd.log and arms the daily/periodic cleanup.
// 0x2c874 clears the stale ntm_build_key before licence code rebuilds it.
// 0x679c0 / 0x8447c / 0x851d4 validate the dyld image table and honour the
// operator's companion-dylib allow list through the normal dlopen path.
#import "include/HDMaintenance.h"
#import <mach-o/dyld.h>
#import <dlfcn.h>
#import <string.h>
#import <unistd.h>

NSString *const HDMaintenanceDidFinishNotification = @"HDMaintenanceDidFinishNotification";

static NSString *HDCacheDir(void) {
    NSArray *dirs = NSSearchPathForDirectoriesInDomains(NSCachesDirectory, NSUserDomainMask, YES);
    return dirs.firstObject ?: [NSTemporaryDirectory() stringByAppendingPathComponent:@"Caches"];
}
static NSString *HDDocumentDir(void) {
    NSArray *dirs = NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES);
    return dirs.firstObject ?: NSTemporaryDirectory();
}

static void HDRemoveAt(NSString *path) {
    if (!path.length) return;
    NSFileManager *fm = [NSFileManager defaultManager];
    if ([fm fileExistsAtPath:path]) [fm removeItemAtPath:path error:nil];
}

static void HDRemoveMatchingFilesIn(NSString *dir, NSArray<NSString *> *needles) {
    NSFileManager *fm = [NSFileManager defaultManager];
    NSArray *items = [fm contentsOfDirectoryAtPath:dir error:nil];
    for (NSString *name in items) {
        NSString *lower = name.lowercaseString;
        for (NSString *needle in needles) {
            if ([lower containsString:needle]) { HDRemoveAt([dir stringByAppendingPathComponent:name]); break; }
        }
    }
}

void HDCleanupStartupArtifacts(void) {
    NSString *caches = HDCacheDir();
    NSString *docs = HDDocumentDir();
    NSString *tmp = NSTemporaryDirectory();
    // 0x270c0 / 0x27148
    HDRemoveAt([caches stringByAppendingPathComponent:@"dd_task_cache.dat"]);
    HDRemoveAt([caches stringByAppendingPathComponent:@"KSCrashReports"]);
    HDRemoveAt([docs stringByAppendingPathComponent:@"KSCrashReports"]);
    HDRemoveAt([docs stringByAppendingPathComponent:@"JDCrash"]);
    HDRemoveAt([caches stringByAppendingPathComponent:@"JDCrash"]);
    // 0x2c388
    HDRemoveAt([tmp stringByAppendingPathComponent:@"nd.log"]);
    HDRemoveAt([caches stringByAppendingPathComponent:@"nd.log"]);
    HDRemoveMatchingFilesIn([caches stringByAppendingPathComponent:@"KSCrashReports"], @[@"crash", @"report", @"log"]);
    HDRemoveMatchingFilesIn([tmp stringByAppendingPathComponent:@"JDCrash"], @[@"crash", @"report"]);
    // 0x2c894
    NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];
    [ud removeObjectForKey:@"ntm_build_key"];
    [ud removeObjectForKey:@"ntm_build_key_ts"];
    [ud synchronize];
    NSLog(@"[HDMaint] startup cache cleanup done");
    [[NSNotificationCenter defaultCenter] postNotificationName:HDMaintenanceDidFinishNotification object:nil];
}

NSArray<NSString *> *HDOptionalDylibPaths(void) {
    id list = [[NSUserDefaults standardUserDefaults] objectForKey:@"hd_extra_dylibs"];
    if (![list isKindOfClass:[NSArray class]]) return @[];
    NSMutableArray *out = [NSMutableArray array];
    for (id v in (NSArray *)list) if ([v isKindOfClass:[NSString class]] && [(NSString *)v length]) [out addObject:v];
    return out;
}

BOOL HDVerifyRuntimeIntegrity(void) {
    // Resolve the executable path through dyld rather than trusting a weak
    // relative bundle path. If the main image is unreadable the process is
    // already in a broken / reconstructed state.
    uint32_t count = _dyld_image_count();
    if (count == 0) return NO;
    const char *mainName = _dyld_get_image_name(0);
    if (!mainName || access(mainName, R_OK) != 0) return NO;
    static const char *const blocked[] = {
        "frida-agent", "frida-gadget", "libfrida", "gumjs", "cycript", "FakeTools", "SystemService2"
    };
    for (uint32_t i = 0; i < count; i++) {
        const char *name = _dyld_get_image_name(i);
        if (!name) continue;
        for (size_t k = 0; k < sizeof(blocked) / sizeof(blocked[0]); k++) {
            if (strstr(name, blocked[k])) {
                NSLog(@"[HDMaint] integrity guard found disallowed image: %s", name);
                return NO;
            }
        }
    }
    // 0x8447c / 0x851d4 only load explicitly allowed companion images.
    for (NSString *p in HDOptionalDylibPaths()) {
        if (!dlopen(p.UTF8String, RTLD_NOW | RTLD_LOCAL) && access(p.UTF8String, F_OK) == 0)
            NSLog(@"[HDMaint] companion load failed: %@ (%s)", p, dlerror());
    }
    return YES;
}
