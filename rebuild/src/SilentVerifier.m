// Local-only silent verification: no server calls. It checks the cached license,
// rider info and local circles, then records the last verification time locally.
#import "include/SilentVerifier.h"
#import "include/ConfigHandler.h"
#import "include/DDLicenseManager.h"
#import "include/SimpleRiderManager.h"

@implementation SilentVerifier
+ (void)start {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        [self performSilentVerify];
        [NSTimer scheduledTimerWithTimeInterval:1800.0 repeats:YES block:^(NSTimer *t) {
            (void)t;
            [SilentVerifier performSilentVerify];
        }];
    });
}

+ (void)performSilentVerify {
    DDLicenseManager *mgr = [DDLicenseManager sharedManager];
    if (![mgr isLicenseValid]) return;
    NSString *riderId = [[SimpleRiderManager sharedManager] getRiderId];
    NSDictionary *cfg = [ConfigHandler currentConfig];
    NSDictionary *record = @{ @"time": [NSDate date],
                              @"riderId": riderId ?: @"",
                              @"deviceId": [mgr deviceId] ?: @"",
                              @"circles": cfg[@"circles"] ?: @[],
                              @"fetch_circles": cfg[@"fetch_circles"] ?: @[] };
    [[NSUserDefaults standardUserDefaults] setObject:record forKey:@"HDLastLocalVerify"];
    [[NSUserDefaults standardUserDefaults] synchronize];
    NSLog(@"[HDLocalVerify] rider=%@ device=%@", riderId ?: @"", [mgr deviceId] ?: @"");
}
@end
