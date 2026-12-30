#import <Foundation/Foundation.h>
@interface HDLocationHook : NSObject
+ (void)installHooks;
+ (BOOL)hasFakeLocation;
+ (void)setFakeCoordinateLat:(double)lat lng:(double)lng;
@end
