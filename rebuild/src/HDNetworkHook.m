// Network hooks rewritten from installer 0x28410.
// Recovered targets:
//   -[ELMPizzaRequest httpRequest]              -> 0x56338: adds x-mini-wua header
//   -[NSMutableURLRequest setValue:forHTTPHeaderField:] -> 0x56460
//   -[NSURLSession dataTaskWithRequest:]        -> 0x56738
//   -[NSURLSession dataTaskWithRequest:completionHandler:] -> 0x56804
// Original rotates values from an in-memory pool loaded by the app/order data;
// this rewrite rotates string values from NSUserDefaults key "hd_wua_pool".
#import "include/HDNetworkHook.h"
#import <objc/runtime.h>

static IMP gOrigHttpRequest = NULL;
static IMP gOrigSetValue = NULL;
static IMP gOrigDataTask = NULL;
static IMP gOrigDataTaskCompletion = NULL;
static IMP gOrigSetUrlPath = NULL;
static IMP gOrigSetProtoData = NULL;
static IMP gOrigSetBizParameters = NULL;
static NSUInteger gWuaIndex = 0;

static void HDApplyWuaHeader(NSMutableURLRequest *req) {
    if (![req isKindOfClass:[NSMutableURLRequest class]]) return;
    NSArray *pool = [[NSUserDefaults standardUserDefaults] arrayForKey:@"hd_wua_pool"];
    if (![pool isKindOfClass:[NSArray class]] || pool.count == 0) return;
    id v = pool[gWuaIndex++ % pool.count];
    if ([v isKindOfClass:[NSString class]] && [(NSString *)v length])
        [req setValue:(NSString *)v forHTTPHeaderField:@"x-mini-wua"];
}

static id HDHttpRequest(id self, SEL _cmd) {
    id req = gOrigHttpRequest ? ((id (*)(id, SEL))gOrigHttpRequest)(self, _cmd) : nil;
    if ([req isKindOfClass:[NSMutableURLRequest class]]) HDApplyWuaHeader((NSMutableURLRequest *)req);
    return req;
}

static void HDSetValue(id self, SEL _cmd, id value, id field) {
    if (gOrigSetValue) ((void (*)(id, SEL, id, id))gOrigSetValue)(self, _cmd, value, field);
}

static id HDDataTask(id self, SEL _cmd, NSURLRequest *req) {
    if ([req isKindOfClass:[NSMutableURLRequest class]]) HDApplyWuaHeader((NSMutableURLRequest *)req);
    return gOrigDataTask ? ((id (*)(id, SEL, id))gOrigDataTask)(self, _cmd, req) : nil;
}

static id HDDataTaskCompletion(id self, SEL _cmd, NSURLRequest *req, id handler) {
    if ([req isKindOfClass:[NSMutableURLRequest class]]) HDApplyWuaHeader((NSMutableURLRequest *)req);
    return gOrigDataTaskCompletion ? ((id (*)(id, SEL, id, id))gOrigDataTaskCompletion)(self, _cmd, req, handler) : nil;
}

static void HDSetUrlPath(id self, SEL _cmd, id path) {
    if ([path isKindOfClass:[NSString class]]) objc_setAssociatedObject(self, NSSelectorFromString(@"HDElmRequestPath"), path, OBJC_ASSOCIATION_COPY_NONATOMIC);
    if (gOrigSetUrlPath) ((void (*)(id, SEL, id))gOrigSetUrlPath)(self, _cmd, path);
    if ([path isKindOfClass:[NSString class]] && [(NSString *)path containsString:@"delivery_query"])
        NSLog(@"[HDNetwork] ELMPizzaRequest delivery_query path=%@", path);
}

static void HDSetProtoData(id self, SEL _cmd, id data) {
    if (gOrigSetProtoData) ((void (*)(id, SEL, id))gOrigSetProtoData)(self, _cmd, data);
}

static void HDSetBizParameters(id self, SEL _cmd, id params) {
    if (gOrigSetBizParameters) ((void (*)(id, SEL, id))gOrigSetBizParameters)(self, _cmd, params);
    NSString *path = objc_getAssociatedObject(self, NSSelectorFromString(@"HDElmRequestPath"));
    if ([path isKindOfClass:[NSString class]] && [path containsString:@"delivery_query"]) {
        NSLog(@"[HDNetwork] delivery_query bizParameters keys=%@", [params isKindOfClass:[NSDictionary class]] ? [(NSDictionary *)params allKeys] : @[]);
    }
}

@implementation HDNetworkHook
+ (void)installHooks {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        Class reqCls = NSClassFromString(@"ELMPizzaRequest");
        if (reqCls) {
            Method m = class_getInstanceMethod(reqCls, NSSelectorFromString(@"httpRequest"));
            if (m) { gOrigHttpRequest = method_setImplementation(m, (IMP)HDHttpRequest); NSLog(@"[HDNetwork] hooked -[ELMPizzaRequest httpRequest]"); }
            Method m1 = class_getInstanceMethod(reqCls, NSSelectorFromString(@"setUrlPath:"));
            if (m1) { gOrigSetUrlPath = method_setImplementation(m1, (IMP)HDSetUrlPath); NSLog(@"[HDNetwork] hooked -[ELMPizzaRequest setUrlPath:]"); }
            Method m2 = class_getInstanceMethod(reqCls, NSSelectorFromString(@"setProtoData:"));
            if (m2) { gOrigSetProtoData = method_setImplementation(m2, (IMP)HDSetProtoData); NSLog(@"[HDNetwork] hooked -[ELMPizzaRequest setProtoData:]"); }
            Method m3 = class_getInstanceMethod(reqCls, NSSelectorFromString(@"setBizParameters:"));
            if (m3) { gOrigSetBizParameters = method_setImplementation(m3, (IMP)HDSetBizParameters); NSLog(@"[HDNetwork] hooked -[ELMPizzaRequest setBizParameters:]"); }
        }
        Class mutableReq = NSClassFromString(@"NSMutableURLRequest");
        if (mutableReq) {
            Method m = class_getInstanceMethod(mutableReq, NSSelectorFromString(@"setValue:forHTTPHeaderField:"));
            if (m) gOrigSetValue = method_setImplementation(m, (IMP)HDSetValue);
        }
        Class session = NSClassFromString(@"NSURLSession");
        if (session) {
            Method m1 = class_getInstanceMethod(session, NSSelectorFromString(@"dataTaskWithRequest:"));
            if (m1) { gOrigDataTask = method_setImplementation(m1, (IMP)HDDataTask); NSLog(@"[HDNetwork] hooked -[NSURLSession dataTaskWithRequest:]"); }
            Method m2 = class_getInstanceMethod(session, NSSelectorFromString(@"dataTaskWithRequest:completionHandler:"));
            if (m2) { gOrigDataTaskCompletion = method_setImplementation(m2, (IMP)HDDataTaskCompletion); NSLog(@"[HDNetwork] hooked -[NSURLSession dataTaskWithRequest:completionHandler:]"); }
        }
        NSLog(@"[HDNetwork] network hooks installed (x-mini-wua pool: %lu values)", (unsigned long)[[[NSUserDefaults standardUserDefaults] arrayForKey:@"hd_wua_pool"] count]);
    });
}
@end
