#import <Foundation/Foundation.h>

@interface SimpleRiderManager : NSObject
+ (instancetype)sharedManager;
- (void)refreshRiderInfo;
- (NSDictionary *)getRiderInfo;
- (NSString *)getRiderId;
- (BOOL)hasRiderInfo;
- (NSString *)safeString:(id)value;
@end
