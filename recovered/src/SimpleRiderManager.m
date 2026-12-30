// Reconstructed from alivcffmpeg.dylib (ARM64, stripped).
// Every method below corresponds 1:1 to a recovered ObjC method; addresses are in comments.
#import "include/SimpleRiderManager.h"

// Global rider-info block written by the hook layer (__bss around 0x2d04d0).
extern NSString *gRiderId;        // 0x2d04d0
extern NSString *gRiderPhone;     // 0x2d04d8
extern NSString *gRiderName;      // 0x2d04e0
extern NSString *gRiderCity;      // 0x2d04e8
extern uint8_t   gRiderInfoValid; // 0x2d05d0 (== 1 when populated)

@interface SimpleRiderManager () {
    NSDictionary *_cachedRiderInfo;   // ivar @8
    BOOL _hasRiderInfo;               // ivar @16
}
@end

@implementation SimpleRiderManager

// 0x4000
+ (instancetype)sharedManager {
    static SimpleRiderManager *shared;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ shared = [[self alloc] init]; });
    return shared;
}

// 0x406c
- (instancetype)init {
    self = [super init];
    if (self) {
        _cachedRiderInfo = @{};
        _hasRiderInfo = NO;
        [self refreshRiderInfo];
    }
    return self;
}

// 0x40f0
- (void)refreshRiderInfo {
    NSMutableDictionary *info = [NSMutableDictionary dictionary];
    if (gRiderInfoValid == 1 && gRiderId.length != 0) {
        info[@"riderId"]   = gRiderId;
        info[@"city"]      = gRiderCity ?: @"";
        info[@"riderName"] = gRiderName ?: @"";
        info[@"phone"]     = gRiderPhone ?: @"";
        info[@"mobile"]    = gRiderPhone ?: @"";
        _hasRiderInfo = YES;
    }
    _cachedRiderInfo = [info copy];
}

// 0x4240
- (NSDictionary *)getRiderInfo {
    if (!_hasRiderInfo) [self refreshRiderInfo];
    return _cachedRiderInfo;
}

// 0x4270
- (NSString *)getRiderId {
    if (gRiderInfoValid == 1 && gRiderId.length != 0) return gRiderId;
    id rid = [[self getRiderInfo] objectForKeyedSubscript:@"riderId"];
    return rid ?: @"";
}

// 0x4338
- (BOOL)hasRiderInfo {
    if (gRiderInfoValid != 1) return NO;
    return gRiderId.length != 0;
}

// 0x4374 — returns nil for nil/NSNull/empty/unsupported types; NSNumber -> stringValue.
- (NSString *)safeString:(id)value {
    id v = value;
    if (!v) return nil;
    if (v == [NSNull null]) return nil;
    if ([v isKindOfClass:[NSString class]]) {
        return [(NSString *)v length] ? (NSString *)v : nil;
    }
    if ([v isKindOfClass:[NSNumber class]]) return [(NSNumber *)v stringValue];
    return nil;
}

// 0x4438
- (void).cxx_destruct {
    _cachedRiderInfo = nil;
}

@end
