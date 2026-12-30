#import <Foundation/Foundation.h>

extern NSString *const HDOrderEvaluatedNotification;

/// Order normalization / filtering / grab-request layer restored from 0x425f4,
/// 0x48158, 0x48c68 and the server-context capture at 0x543a4.
@interface HDAutoGrabEngine : NSObject
+ (instancetype)sharedEngine;
+ (void)updateServerContextFromResponse:(id)response path:(NSString *)path;
+ (void)updateLiveCoordinateLat:(double)lat lng:(double)lng;
+ (BOOL)hasLiveCoordinate;
+ (BOOL)getLiveCoordinateLat:(double *)lat lng:(double *)lng;
- (void)installHooks;
- (void)handleNativeOrders:(id)orders;
- (void)processOrder:(NSDictionary *)order;
- (NSDictionary *)normalizedOrderForOrder:(NSDictionary *)order;
- (NSDictionary *)evaluateOrder:(NSDictionary *)order config:(NSDictionary *)cfg;
- (NSDictionary *)bizParametersForOrder:(NSDictionary *)order;
- (void)triggerGrabForOrder:(NSDictionary *)order;
@property (nonatomic, assign, readonly, getter=isRunning) BOOL running;
@property (nonatomic, copy, readonly) NSArray<NSDictionary *> *recentEvaluations;
@end
