// Reconstructed from alivcffmpeg.dylib.
#import "include/RiderIdDetector.h"
#import "include/SimpleRiderManager.h"

@interface RiderIdDetector () {
    NSString *_cachedRiderId;   // @8
    NSTimer  *_scanTimer;       // @16
}
@end

@implementation RiderIdDetector

// 0x12f8c
+ (instancetype)sharedDetector {
    static RiderIdDetector *shared;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ shared = [[self alloc] init]; });
    return shared;
}

// 0x12ff8
- (NSString *)getCurrentRiderId {
    if (_cachedRiderId.length) return _cachedRiderId;
    return [[SimpleRiderManager sharedManager] getRiderId];
}

// 0x13070
- (void)startMonitoring {
    NSString *rid = [self getCurrentRiderId];
    if (rid.length && self.onRiderIdDetected) {
        self.onRiderIdDetected(rid);
        return;
    }
    __weak typeof(self) weakSelf = self;
    _scanTimer = [NSTimer scheduledTimerWithTimeInterval:1.0 repeats:YES block:^(NSTimer *timer) {
        RiderIdDetector *strong = weakSelf;
        if (!strong) return;
        if (strong->_cachedRiderId.length) [timer invalidate];
        else [strong scanForRiderId];
    }];
    [[NSRunLoop mainRunLoop] addTimer:_scanTimer forMode:NSRunLoopCommonModes];
    [self scanForRiderId]; // 0x13164
}

// 0x13214
- (void)scanForRiderId {
    dispatch_async(dispatch_get_global_queue(0, 0), ^{
        RiderIdDetector *strong = self;
        if (strong->_cachedRiderId.length) return;
        NSString *rid = [[SimpleRiderManager sharedManager] getRiderId];
        if (rid.length && ![strong->_cachedRiderId isEqualToString:rid]) {
            strong->_cachedRiderId = [rid copy];
            void (^cb)(NSString *) = strong.onRiderIdDetected;
            if (cb) cb(strong->_cachedRiderId);
        }
    });
}

// 0x13378 / 0x13380
- (void (^)(NSString *))onRiderIdDetected { return _onRiderIdDetected; }
- (void)setOnRiderIdDetected:(void (^)(NSString *))cb {
    _onRiderIdDetected = [cb copy];
}

// 0x13388
- (void).cxx_destruct {
    _onRiderIdDetected = nil;
    _scanTimer = nil;
    _cachedRiderId = nil;
}
@end
