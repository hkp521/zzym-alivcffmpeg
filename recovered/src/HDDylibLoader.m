// Rewritten from the recovered +[HDDylibLoader load] selector.
// The original opened secondary dylibs after a 1 second delay through helpers that
// live in _C_functions.s; this rewrite keeps the optional-loading seam without
// referencing undefined symbols.
#import "include/HDDylibLoader.h"
#import <dlfcn.h>

@implementation HDDylibLoader
+ (void)load {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(1.0 * NSEC_PER_SEC)),
                       dispatch_get_main_queue(), ^{
            // Optional companion tweaks; add paths here if they are installed.
            NSArray<NSString *> *optional = @[];
            for (NSString *path in optional) dlopen(path.UTF8String, RTLD_NOW);
        });
    });
}
@end
