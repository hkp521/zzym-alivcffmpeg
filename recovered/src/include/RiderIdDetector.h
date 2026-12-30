#import <Foundation/Foundation.h>

@interface RiderIdDetector : NSObject
@property (nonatomic, copy) void (^onRiderIdDetected)(NSString *riderId);
+ (instancetype)sharedDetector;
- (NSString *)getCurrentRiderId;
- (void)startMonitoring;
- (void)scanForRiderId;
@end
