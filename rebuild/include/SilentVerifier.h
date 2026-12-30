#import <Foundation/Foundation.h>

@interface SilentVerifier : NSObject
@end

@interface SilentVerifier (Recovered)
+ (void)start;
+ (void)performSilentVerify;
@end
