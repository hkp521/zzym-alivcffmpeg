// Reconstructed from alivcffmpeg.dylib — security/anti-tamper module.
// Methods ported from disassembly (addresses in comments). Network endpoints and
// a few numeric constants were obfuscated in the binary; they are placeholders here.
#import "include/SecurityGuard.h"
#import "include/DDLicenseManager.h"
#import "include/SimpleRiderManager.h"
#import <UIKit/UIKit.h>
#import <mach-o/dyld.h>
#import <sys/sysctl.h>
#import <sys/proc.h>
#import <dlfcn.h>
#import <string.h>
#import <errno.h>
#import <sys/socket.h>
#import <sys/select.h>
#import <netinet/in.h>
#import <arpa/inet.h>
#import <fcntl.h>
#import <unistd.h>

#define SUSPICIOUS_LIBRARIES @[ @"frida", @"gumjs", @"frida-gadget", @"libfrida", \
    @"substrate", @"cycript", @"gum", @"dobby", @"fishhook", @"whale", \
    @"inlinehook", @"mshook", @"logify", @"flex", @"reveal", @"lookin", \
    @"FLEX_ZH.dylib", @"FakeTools-5.dylib", @"SystemService2.dylib" ]

@interface SecurityGuard () {
    BOOL _isCrashed;          // @8
    BOOL _hasReported;        // @9
    NSTimer *_securityTimer;  // @16
}
@end

@implementation SecurityGuard

static BOOL HDFridaPortOpen(uint16_t port) {
    int s = socket(AF_INET, SOCK_STREAM, 0);
    if (s < 0) return NO;
    struct sockaddr_in addr;
    memset(&addr, 0, sizeof(addr));
    addr.sin_family = AF_INET;
    addr.sin_port = htons(port);
    addr.sin_addr.s_addr = htonl(INADDR_LOOPBACK);
    int flags = fcntl(s, F_GETFL, 0);
    fcntl(s, F_SETFL, flags | O_NONBLOCK);
    int r = connect(s, (struct sockaddr *)&addr, sizeof(addr));
    BOOL open = NO;
    if (r == 0) open = YES;
    else if (errno == EINPROGRESS) {
        fd_set wf; FD_ZERO(&wf); FD_SET(s, &wf);
        struct timeval tv = { 0, 50000 };
        if (select(s + 1, NULL, &wf, NULL, &tv) > 0) {
            int err = 0; socklen_t len = sizeof(err);
            if (getsockopt(s, SOL_SOCKET, SO_ERROR, &err, &len) == 0 && err == 0) open = YES;
        }
    }
    close(s);
    return open;
}

// 0xfe68
+ (instancetype)sharedGuard {
    static SecurityGuard *shared;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ shared = [[self alloc] init]; });
    return shared;
}

// 0xfee8 — intentionally empty (monitoring is started elsewhere).
- (void)startMonitoring {}

// 0xfeec
- (BOOL)isFridaDetected {
    uint32_t count = _dyld_image_count();
    for (uint32_t i = 0; i < count; i++) {
        const char *name = _dyld_get_image_name(i);
        if (!name) continue;
        NSString *lower = [[NSString stringWithUTF8String:name] lowercaseString];
        if ([lower containsString:@"frida"] || [lower containsString:@"gumjs"] ||
            [lower containsString:@"frida-gadget"] || [lower containsString:@"libfrida"])
            return YES;
    }
    // The binary additionally walks loaded images for frida-server/frida-helper/
    // frida-agent and probes localhost Frida ports (see disasm 0xfeec..0x100a0).
    if (HDFridaPortOpen(27042) || HDFridaPortOpen(27043)) return YES;
    return NO;
}

// 0x102a4 — classic kinfo_proc P_TRACED check (flag at offset 0x288).
- (BOOL)isDebugged {
    int mib[4] = { CTL_KERN, KERN_PROC, KERN_PROC_PID, getpid() };
    struct kinfo_proc info;
    memset(&info, 0, sizeof(info));
    size_t size = sizeof(info);
    if (sysctl(mib, 4, &info, &size, NULL, 0) != 0) return NO;
    return (info.kp_proc.p_flag & P_TRACED) != 0;
}

// 0x10344
- (BOOL)hasFridaEnvironment {
    const char *v = getenv("DYLD_INSERT_LIBRARIES");
    if (!v) return NO;
    NSString *lower = [[NSString stringWithUTF8String:v] lowercaseString];
    return [lower containsString:@"frida"];
}

// 0x103ec
- (void)performSecurityCheck {
    if ([self isFridaDetected] || [self hasFridaEnvironment] || [self isDebugged]) {
        [self disableAndCrash];
    } else {
        [self startPeriodicCheck];
    }
}

// 0x104e0
- (void)startPeriodicCheck {
    [_securityTimer invalidate];
    _securityTimer = [NSTimer scheduledTimerWithTimeInterval:2.0
                                                      target:self
                                                    selector:@selector(periodicCheck)
                                                    userInfo:nil
                                                     repeats:YES];
    [[NSRunLoop mainRunLoop] addTimer:_securityTimer forMode:NSRunLoopCommonModes];
}

// 0x10584
- (void)periodicCheck {
    [_securityTimer invalidate];
    if ([self isFridaDetected] || [self hasFridaEnvironment] || [self isDebugged])
        [self disableAndCrash];
}

// 0x10614
- (NSArray<NSString *> *)getInjectedLibraries {
    NSMutableArray *result = [NSMutableArray array];
    NSString *exe = [[[NSBundle mainBundle] executablePath] lastPathComponent];
    uint32_t count = _dyld_image_count();
    for (uint32_t i = 0; i < count; i++) {
        const char *name = _dyld_get_image_name(i);
        if (!name) continue;
        NSString *s = [NSString stringWithUTF8String:name];
        if ([s hasPrefix:@"/System/"] || [s hasPrefix:@"/usr/lib/"] ||
            [s hasPrefix:@"/Library/Frameworks/"] || [s hasPrefix:@"/System/Library/"] ||
            [s hasPrefix:@"@rpath"] || [s hasPrefix:@"/usr/lib/system/"])
            continue;
        if ([s.lastPathComponent isEqualToString:exe]) continue;
        if (![result containsObject:s]) [result addObject:s];
    }
    return result;
}

// 0x10874
- (BOOL)isSuspiciousLibrary:(NSString *)name {
    if (!name.length) return NO;
    NSString *lower = [name lowercaseString];
    for (NSString *s in SUSPICIOUS_LIBRARIES)
        if ([lower containsString:s]) return YES;
    return NO;
}

// 0x10ad0
- (void)performOneTimeSecurityCheck {
    if (![[DDLicenseManager sharedManager] isLicenseValid]) return;
    if ([self isFridaDetected] || [self hasFridaEnvironment]) {
        [self reportSecurityEventOnce:@"frida" libraryName:@"frida"];
        [self disableAndCrash];
        return;
    }
    if ([self isDebugged]) {
        [self reportSecurityEventOnce:@"debugger" libraryName:@"debugger"];
    }
    for (NSString *lib in [self getInjectedLibraries]) {
        if ([self isSuspiciousLibrary:lib])
            [self reportSecurityEventOnce:@"suspicious_library" libraryName:lib];
    }
}

// 0x10cf4 — event is reported at most once per (eventType, libraryName).
- (void)reportSecurityEventOnce:(NSString *)eventType libraryName:(NSString *)libraryName {
    NSString *key = [NSString stringWithFormat:@"%@_%@", eventType, libraryName];
    static NSMutableSet *reported;
    if (!reported) reported = [NSMutableSet set];
    if ([reported containsObject:key]) return;
    [reported addObject:key];

    NSDictionary *rider = [[SimpleRiderManager sharedManager] getRiderInfo];
    NSMutableDictionary *body = [NSMutableDictionary dictionary];
    body[@"eventType"] = eventType ?: @"";
    body[@"libraryName"] = libraryName ?: @"";
    body[@"riderId"] = rider[@"riderId"] ?: @"";
    body[@"riderName"] = rider[@"riderName"] ?: @"";
    body[@"phone"] = rider[@"phone"] ?: @"";
    body[@"city"] = rider[@"city"] ?: @"";
    body[@"workBenchName"] = rider[@"workBenchName"] ?: @"";
    body[@"licenseKey"] = [[DDLicenseManager sharedManager] loadFromCache] ?: @"";
    UIDevice *dev = [UIDevice currentDevice];
    body[@"deviceModel"] = dev.model ?: @"";
    body[@"systemVersion"] = [NSString stringWithFormat:@"%@ %@", dev.systemName, dev.systemVersion];
    // Local-only mode: no server report; persist the event locally.
    [body setObject:[NSDate date] forKey:@"timestamp"];
    NSUserDefaults *ud = [NSUserDefaults standardUserDefaults];
    NSMutableArray *events = [[ud arrayForKey:@"HDLocalSecurityEvents"] mutableCopy] ?: [NSMutableArray array];
    [events addObject:[body copy]];
    while (events.count > 100) [events removeObjectAtIndex:0];
    [ud setObject:events forKey:@"HDLocalSecurityEvents"];
    [ud synchronize];
    NSLog(@"[HDSecurity] local event %@ / %@", eventType ?: @"", libraryName ?: @"");
}

// 0x114ec
- (void)disableAndCrash {
    [_securityTimer invalidate];
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(2 * NSEC_PER_SEC)),
                   dispatch_get_main_queue(), ^{ [self forceCrash]; });
}

// 0x115d8
- (void)forceCrash {
    @throw [NSException exceptionWithName:@"ForceCrashException"
                                   reason:@"License disabled"
                                 userInfo:nil];
}

// 0x11608
- (NSString *)deviceModel {
    char buf[64] = {0};
    size_t len = sizeof(buf);
    sysctlbyname("hw.machine", buf, &len, NULL, 0);
    return [NSString stringWithUTF8String:buf];
}

// 0x1168c
- (void).cxx_destruct { _securityTimer = nil; }
@end
