// Auto-grab engine restored from the uploaded 1.1-fixed.deb.
//
// Address map (dylib file offsets == VM addresses in this Mach-O):
//   0x425f4  order normalizer / tag builder / filter evaluator / grab scheduler
//   0x48158  is_combine(order)
//   0x48c68  grabCrowdOrders payload builder and sender
//   0x543a4  capture of server "degrade_property" snapshot + grabbing_orders replay
//   0x2a688  -[ELMPizzaRequest setCompletion:] wrapper that calls 0x543a4
//
// The earlier rewrite stopped at threshold checks. This version models the full
// data flow of 0x425f4 and repairs 0x48c68's anti-cheat fields (extraMap,
// knightTimeInfo, assign_order_info, degrade_property, source, tt_request_id,
// topOrderType map, process_info and sp_usage_map handling).
#import "include/HDAutoGrabEngine.h"
#import "include/ConfigHandler.h"
#import "include/DDLicenseManager.h"
#import "include/SimpleRiderManager.h"
#import "include/HDAutoRoute.h"
#import <objc/runtime.h>
#import <objc/message.h>
#import <math.h>

NSString *const HDOrderEvaluatedNotification = @"HDOrderEvaluatedNotification";
static NSString *const kHDGrabPath = @"/xtop/xtop.lpd.matrix.collect.iOrderAssignApi.grabCrowdOrders/1.0";
static NSString *const kHDRunningKey = @"hd_running";

typedef void (*HDUpdateNativeOrdersIMP)(id, SEL, id);
typedef void (*HDSetCompletionIMP)(id, SEL, id);
static HDUpdateNativeOrdersIMP gOrigUpdateNativeOrders = NULL;
static HDSetCompletionIMP gOrigSetCompletion = NULL;
static BOOL gHooksInstalled = NO;

static NSLock *gContextLock = nil;
static NSDictionary *gDegradeSnapshot = nil;       // 0x2d0610
static dispatch_once_t gLockOnce;
static double gLiveLat = 0.0;                      // 0x2d1738
static double gLiveLng = 0.0;                      // 0x2d1740

static inline id HDValue(id obj, NSString *key) {
    if (![obj isKindOfClass:[NSDictionary class]]) return nil;
    id v = [(NSDictionary *)obj objectForKey:key];
    return v == [NSNull null] ? nil : v;
}
static inline NSString *HDString(id obj, NSString *key) {
    id v = HDValue(obj, key);
    if ([v isKindOfClass:[NSString class]]) return (NSString *)v;
    if (v) return [v description];
    return @"";
}
static inline double HDDouble(id obj, NSString *key) {
    id v = HDValue(obj, key);
    return [v respondsToSelector:@selector(doubleValue)] ? [v doubleValue] : 0.0;
}
static inline NSInteger HDInteger(id obj, NSString *key) {
    id v = HDValue(obj, key);
    return [v respondsToSelector:@selector(integerValue)] ? [v integerValue] : 0;
}
static inline BOOL HDBool(id obj, NSString *key) { return HDValue(obj, key) != nil && [HDValue(obj, key) boolValue]; }
static inline NSDictionary *HDDict(id v) { return [v isKindOfClass:[NSDictionary class]] ? (NSDictionary *)v : @{}; }
static inline NSArray *HDArray(id v) { return [v isKindOfClass:[NSArray class]] ? (NSArray *)v : @[]; }

static NSString *HDCleanText(id v) {
    if (![v isKindOfClass:[NSString class]] || ![(NSString *)v length]) return nil;
    NSString *s = [(NSString *)v stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]];
    return s.length ? s : nil;
}

static double HDHaversineMeters(double lat1, double lng1, double lat2, double lng2) {
    const double R = 6371000.0;
    double p1 = lat1 * M_PI / 180.0, p2 = lat2 * M_PI / 180.0;
    double dp = (lat2 - lat1) * M_PI / 180.0, dl = (lng2 - lng1) * M_PI / 180.0;
    double a = sin(dp / 2.0) * sin(dp / 2.0) + cos(p1) * cos(p2) * sin(dl / 2.0) * sin(dl / 2.0);
    return 2.0 * R * atan2(sqrt(a), sqrt(a > 1.0 ? 0.0 : 1.0 - a));
}

static NSArray<NSString *> *HDStringList(id value) {
    NSMutableArray<NSString *> *out = [NSMutableArray array];
    if ([value isKindOfClass:[NSArray class]]) {
        for (id v in (NSArray *)value) {
            if ([v isKindOfClass:[NSString class]] && [(NSString *)v length]) [out addObject:v];
            else if ([v isKindOfClass:[NSNumber class]]) [out addObject:[(NSNumber *)v stringValue]];
        }
    } else if ([value isKindOfClass:[NSString class]] && [(NSString *)value length]) {
        for (NSString *s in [(NSString *)value componentsSeparatedByString:@","])
            if (s.length) [out addObject:[s stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]]];
    }
    return out;
}

// Mirrors the recursive helper 0x4c120 used to flatten tag arrays/dictionaries.
static void HDAppendTags(id source, NSMutableArray *out) {
    if (!source || source == [NSNull null]) return;
    if ([source isKindOfClass:[NSString class]]) {
        NSString *s = HDCleanText(source);
        if (s.length && ![out containsObject:s]) [out addObject:s];
        return;
    }
    if ([source isKindOfClass:[NSArray class]]) {
        for (id v in (NSArray *)source) HDAppendTags(v, out);
        return;
    }
    if ([source isKindOfClass:[NSDictionary class]]) {
        NSDictionary *d = (NSDictionary *)source;
        for (NSString *k in @[@"text", @"name", @"title", @"desc", @"description", @"tag"])
            if ([d[k] isKindOfClass:[NSString class]] && [d[k] length]) { HDAppendTags(d[k], out); return; }
        for (id v in d.allValues) if ([v isKindOfClass:[NSString class]]) HDAppendTags(v, out);
    }
}

static BOOL HDTextMatchesAny(NSString *text, NSArray<NSString *> *tokens) {
    if (!tokens.count) return NO;
    if (![text isKindOfClass:[NSString class]]) return NO;
    for (NSString *t in tokens) if (t.length && [text rangeOfString:t].location != NSNotFound) return YES;
    return NO;
}

static BOOL HDInsideCircles(double lat, double lng, NSArray *circles) {
    if (![circles isKindOfClass:[NSArray class]] || ![(NSArray *)circles count]) return YES;
    for (NSDictionary *c in (NSArray *)circles) {
        if (![c isKindOfClass:[NSDictionary class]]) continue;
        double clat = HDDouble(c, @"lat"), clng = HDDouble(c, @"lng"), rad = HDDouble(c, @"radius");
        if (rad > 0.0 && HDHaversineMeters(lat, lng, clat, clng) <= rad) return YES;
    }
    return NO;
}

static BOOL HDIsCombine(id rawOrder) {
    NSDictionary *o = HDDict(rawOrder);
    if (HDBool(o, @"is_merge") || HDBool(o, @"is_combine")) return YES;
    id groups = HDValue(o, @"groupOrderIds");
    if ([groups isKindOfClass:[NSArray class]] && [(NSArray *)groups count] > 1) return YES;
    NSDictionary *usage = HDValue(o, @"sp_usage_map");
    if ([usage isKindOfClass:[NSDictionary class]]) {
        NSArray *groups2 = HDValue(usage, @"groupOrderIds");
        if ([groups2 isKindOfClass:[NSArray class]] && [(NSArray *)groups2 count] > 1) return YES;
    }
    return NO;
}

@interface HDAutoGrabEngine () {
    NSMutableSet *_attemptedIds;
    NSMutableDictionary *_attemptTimes;
    NSInteger _todayCount;
    NSString *_todayKey;
    NSMutableArray<NSDictionary *> *_recentEvaluations;
    NSMutableDictionary<NSString *, NSDictionary *> *_lastEvaluationById;
}
@end

@implementation HDAutoGrabEngine

+ (void)initialize {
    if (self == [HDAutoGrabEngine class]) dispatch_once(&gLockOnce, ^{ gContextLock = [NSLock new]; });
}

+ (instancetype)sharedEngine {
    static HDAutoGrabEngine *shared;
    static dispatch_once_t once;
    dispatch_once(&once, ^{ shared = [[self alloc] init]; });
    return shared;
}

- (instancetype)init {
    self = [super init];
    if (self) {
        _attemptedIds = [NSMutableSet set];
        _attemptTimes = [NSMutableDictionary dictionary];
        _recentEvaluations = [NSMutableArray array];
        _lastEvaluationById = [NSMutableDictionary dictionary];
        NSDateFormatter *fmt = [[NSDateFormatter alloc] init];
        fmt.dateFormat = @"yyyyMMdd";
        fmt.locale = [[NSLocale alloc] initWithLocaleIdentifier:@"en_US_POSIX"];
        _todayKey = [@"hd_grab_count_" stringByAppendingString:[fmt stringFromDate:[NSDate date]]];
        _todayCount = [[NSUserDefaults standardUserDefaults] integerForKey:_todayKey];
    }
    return self;
}

+ (void)updateLiveCoordinateLat:(double)lat lng:(double)lng {
    if (lat == 0.0 || lng == 0.0) return;
    [gContextLock lock]; gLiveLat = lat; gLiveLng = lng; [gContextLock unlock];
}
+ (BOOL)hasLiveCoordinate { [gContextLock lock]; BOOL v = (gLiveLat != 0.0 && gLiveLng != 0.0); [gContextLock unlock]; return v; }
+ (BOOL)getLiveCoordinateLat:(double *)lat lng:(double *)lng {
    [gContextLock lock]; double a = gLiveLat, b = gLiveLng; [gContextLock unlock];
    if (lat) *lat = a; if (lng) *lng = b;
    return (a != 0.0 && b != 0.0);
}

// 0x543a4: ELMPizzaRequest completion wrapper captures server context.
+ (void)updateServerContextFromResponse:(id)response path:(NSString *)path {
    if (![path isKindOfClass:[NSString class]] || !path.length) return;
    BOOL captureCtx = [path containsString:@" degrade"] || [path containsString:@" flowcontrol"];
    BOOL replayList = [path containsString:@"grab_center_orders"] || [path containsString:@"not_work_orders"];
    if (!captureCtx && !replayList) return;
    NSData *data = nil;
    if ([response isKindOfClass:[NSData class]]) data = (NSData *)response;
    else if ([response respondsToSelector:@selector(data)] && [[response data] isKindOfClass:[NSData class]]) data = [response data];
    if (!data.length) return;
    id root = [NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
    if (![root isKindOfClass:[NSDictionary class]]) return;
    NSDictionary *rd = (NSDictionary *)root;
    NSDictionary *payload = [rd[@"data"] isKindOfClass:[NSDictionary class]] ? rd[@"data"] : rd;
    if (captureCtx) {
        id degrade = HDValue(payload, @"degrade_property");
        if ([degrade isKindOfClass:[NSDictionary class]] && [(NSDictionary *)degrade count]) {
            [gContextLock lock]; gDegradeSnapshot = [(NSDictionary *)degrade copy]; [gContextLock unlock];
            NSLog(@"[HDAutoGrab] captured degrade_property id=%@", HDString(gDegradeSnapshot, @"id"));
        }
    }
    if (replayList) {
        id grabbing = HDValue(payload, @"grabbing_orders");
        if ([grabbing isKindOfClass:[NSArray class]] && [(NSArray *)grabbing count]) {
            for (id item in (NSArray *)grabbing) {
                if (![item isKindOfClass:[NSDictionary class]]) continue;
                NSString *tid = HDString(item, @"tracking_id");
                if (tid.length) [[self sharedEngine] processOrder:(NSDictionary *)item];
            }
        }
    }
}

+ (NSDictionary *)serverContextSnapshot {
    [gContextLock lock]; NSDictionary *d = gDegradeSnapshot; [gContextLock unlock]; return d ?: @{};
}

- (BOOL)isRunning { return [[NSUserDefaults standardUserDefaults] boolForKey:kHDRunningKey]; }
- (NSArray<NSDictionary *> *)recentEvaluations {
    @synchronized (self) { return [_recentEvaluations copy]; }
}

static void HDReplacedUpdateNativeOrders(id self, SEL _cmd, id orders) {
    if (gOrigUpdateNativeOrders) gOrigUpdateNativeOrders(self, _cmd, orders);
    [[HDAutoGrabEngine sharedEngine] handleNativeOrders:orders];
}

// 0x2a688 wrapper around -[ELMPizzaRequest setCompletion:].
static void HDSetCompletion(id self, SEL _cmd, id completion) {
    NSString *path = objc_getAssociatedObject(self, NSSelectorFromString(@"HDElmRequestPath"));
    if ([path isKindOfClass:[NSString class]] && (([path containsString:@" degrade"]) || [path containsString:@" flowcontrol"] ||
        [path containsString:@"grab_center_orders"] || [path containsString:@"not_work_orders"])) {
        id copied = [completion copy];
        id wrapped = [^(id response) {
            @try { [HDAutoGrabEngine updateServerContextFromResponse:response path:path]; }
            @catch (NSException *e) { (void)e; }
            if (copied) ((void (^)(id))copied)(response);
        } copy];
        if (gOrigSetCompletion) gOrigSetCompletion(self, _cmd, wrapped);
        return;
    }
    if (gOrigSetCompletion) gOrigSetCompletion(self, _cmd, completion);
}

- (void)installHooks {
    if (gHooksInstalled) return;
    Class cls = NSClassFromString(@"HBMOrderService");
    if (cls) {
        Method m = class_getInstanceMethod(cls, NSSelectorFromString(@"updateNativeOrders:"));
        if (m) {
            gOrigUpdateNativeOrders = (HDUpdateNativeOrdersIMP)method_setImplementation(m, (IMP)HDReplacedUpdateNativeOrders);
            gHooksInstalled = YES;
            NSLog(@"[HDAutoGrab] hooked -[HBMOrderService updateNativeOrders:]");
        }
    }
    Class reqCls = NSClassFromString(@"ELMPizzaRequest");
    if (reqCls) {
        Method m = class_getInstanceMethod(reqCls, NSSelectorFromString(@"setCompletion:"));
        if (m) { gOrigSetCompletion = (HDSetCompletionIMP)method_setImplementation(m, (IMP)HDSetCompletion); NSLog(@"[HDAutoGrab] hooked -[ELMPizzaRequest setCompletion:]"); }
    }
    if (!gHooksInstalled) NSLog(@"[HDAutoGrab] HBMOrderService/updateNativeOrders: not found yet");
}

#pragma mark - 0x425f4 normalization

- (NSDictionary *)normalizedOrderForOrder:(NSDictionary *)order {
    if (![order isKindOfClass:[NSDictionary class]]) return @{};
    NSMutableDictionary *out = [NSMutableDictionary dictionary];
    // 0x48c68 consumes tracking_id/order_id and signature.
    NSString *tid = HDString(order, @"tracking_id");
    NSString *oid = HDString(order, @"order_id");
    if (!oid.length) oid = tid;
    if (!tid.length) tid = oid;
    out[@"tracking_id"] = tid; out[@"order_id"] = oid;
    id sig = HDValue(order, @"signature");
    if ([sig isKindOfClass:[NSString class]] && [sig length]) out[@"signature"] = sig;

    double totalWorth = HDDouble(order, @"total_worth");
    double subWorth = HDDouble(order, @"sub_worth");
    double transferPrice = HDDouble(order, @"transfer_price");
    double income = totalWorth > 0.0 ? totalWorth : subWorth;
    out[@"income"] = [NSString stringWithFormat:@"%.2f", income];
    out[@"sub_worth"] = @(subWorth);
    out[@"transfer_price"] = @(transferPrice);
    out[@"worth_cents"] = @((NSInteger)llround(income * 100.0));
    out[@"is_transfer"] = @(HDInteger(order, @"on_transfer") == 1);

    NSDictionary *pick = HDValue(order, @"pick_site");
    if ([pick isKindOfClass:[NSDictionary class]]) {
        out[@"shop_lat"] = @(HDDouble(pick, @"latitude"));
        out[@"shop_lng"] = @(HDDouble(pick, @"longitude"));
        out[@"shop"] = HDString(pick, @"merchantName");
        out[@"merchant_floor"] = HDValue(order, @"merchantFloor") ?: @"";
    } else {
        out[@"shop_lat"] = @0.0; out[@"shop_lng"] = @0.0; out[@"shop"] = @""; out[@"merchant_floor"] = @"";
    }
    out[@"pick_address"] = [HDValue(order, @"broadcast_order_pick_address") isKindOfClass:[NSString class]] ? HDValue(order, @"broadcast_order_pick_address") : @"";
    NSDictionary *delivery = HDValue(order, @"delivery_site");
    double toLat = 0.0, toLng = 0.0;
    if ([delivery isKindOfClass:[NSDictionary class]]) {
        toLat = HDDouble(delivery, @"latitude"); toLng = HDDouble(delivery, @"longitude");
    }
    out[@"to_lat"] = @(toLat); out[@"to_lng"] = @(toLng);
    out[@"to_addr"] = [HDValue(order, @"broadcast_order_delivery_address") isKindOfClass:[NSString class]] ? HDValue(order, @"broadcast_order_delivery_address") : @"";
    double toDistRaw = HDDouble(order, @"merchant_customer_distance");
    out[@"to_dist_raw"] = @(toDistRaw);
    out[@"to_dist"] = toDistRaw > 0.0 ? [NSString stringWithFormat:@"%.2f", toDistRaw / 1000.0] : @"未知";

    NSDictionary *dyn = HDValue(order, @"dynamic_properties");
    NSDictionary *prop = HDValue(HDDict(dyn), @"orders_property_map");
    NSDictionary *trackProps = HDValue(HDDict(prop), tid);
    trackProps = HDDict(trackProps);
    double predict = HDDouble(trackProps, @"current_predict_delivery_at");
    if (predict > 0.0) {
        double remainMin = (predict - [[NSDate date] timeIntervalSince1970]) / 60.0;
        NSInteger mins = (NSInteger)remainMin;
        if (mins >= 1) {
            out[@"minutes"] = @(mins);
            out[@"delivery_time"] = [NSString stringWithFormat:@"剩%ld分钟", (long)mins];
        }
        out[@"predict_ts"] = @(predict);
    }
    out[@"predict_delivery_at"] = predict > 0.0 ? [NSString stringWithFormat:@"%.0f", predict] : @"超时/未知";
    out[@"appoint_flag"] = HDValue(trackProps, @"appoint_flag") ?: @0;
    out[@"push_count"] = HDValue(trackProps, @"push_count") ?: @0;
    if ([HDValue(trackProps, @"signature") isKindOfClass:[NSString class]] && [HDValue(trackProps, @"signature") length])
        out[@"signature"] = HDValue(trackProps, @"signature");

    double fetchDist = HDDouble(trackProps, @"knight_to_merchant_distance");
    if (fetchDist <= 0.0 && toLat != 0.0 && toLng != 0.0) {
        [gContextLock lock];
        double lat = gLiveLat, lng = gLiveLng;
        [gContextLock unlock];
        if (lat != 0.0 && lng != 0.0) fetchDist = HDHaversineMeters(lat, lng, toLat, toLng);
    }
    out[@"fetch_distance"] = @(fetchDist);
    out[@"from_dist"] = fetchDist > 0.0 ? [NSString stringWithFormat:@"%.2f", fetchDist / 1000.0] : @"未知";

    // Tags: explicit text tags, magic tags, broadcast tags, card slot service tags.
    NSMutableArray *tags = [NSMutableArray array];
    NSDictionary *rawTags = HDValue(order, @"tags");
    if ([rawTags isKindOfClass:[NSDictionary class]]) {
        for (NSString *k in @[@"important_order_tags", @"convention_order_tags", @"extra_tags", @"capability_tags", @"subsidy_tags"]) {
            id arr = HDValue(rawTags, k);
            if ([arr isKindOfClass:[NSArray class]]) for (id item in (NSArray *)arr) {
                NSDictionary *td = HDDict(item);
                NSString *text = HDCleanText(HDValue(td, @"text"));
                if (text.length && ![tags containsObject:text]) [tags addObject:text];
            }
        }
    }
    for (NSString *k in @[@"important_order_tags", @"convention_order_tags", @"extra_tags", @"capability_tags", @"subsidy_tags"])
        HDAppendTags(HDValue(order, k), tags);
    if ([rawTags isKindOfClass:[NSDictionary class]]) {
        HDAppendTags(HDValue(rawTags, @"combine_important_order_tags"), tags);
        HDAppendTags(HDValue(rawTags, @"combine_subsidy_tags"), tags);
    }
    BOOL isCombine = HDIsCombine(order);
    if (isCombine && ![tags containsObject:@"合单"]) [tags addObject:@"合单"];
    if (HDInteger(order, @"on_transfer") == 1 && ![tags containsObject:@"转单"]) [tags addObject:@"转单"];
    if ([HDString(order, @"near_by") isEqualToString:@"1"] && ![tags containsObject:@"就近"]) [tags addObject:@"就近"];
    NSString *bookTitle = HDCleanText(HDValue(order, @"booked_remind_title"));
    if (bookTitle.length && ![tags containsObject:@"预"]) [tags addObject:@"预"];
    NSString *topFlag = HDString(order, @"top_flag");
    if (!topFlag.length) topFlag = @"0";
    if (![topFlag isEqualToString:@"0"]) [tags addObject:[NSString stringWithFormat:@"top%@", topFlag]];
    NSString *btype = HDString(order, @"broadcast_type");
    if (btype.length && ![btype isEqualToString:@"NONE"]) {
        if ([btype isEqualToString:@"ASSIGN_NEW_ORDER"]) {
            BOOL transferring = HDBool(order, @"on_transfer") || HDValue(order, @"transfer_stage") != nil || HDValue(order, @"transfer_expire_at") != nil;
            [tags addObject:transferring ? @"转单" : @"指派"];
        } else {
            [tags addObject:btype];
        }
    }
    BOOL isFast = NO;
    id cardSlots = HDValue(order, @"cardSlots");
    if ([cardSlots isKindOfClass:[NSArray class]]) for (id slot in (NSArray *)cardSlots) {
        if (![slot isKindOfClass:[NSDictionary class]]) continue;
        for (id item in HDArray(HDValue(slot, @"items"))) {
            NSDictionary *it = HDDict(item); NSString *svc = HDString(it, @"service_tag"); NSString *dataId = HDString(it, @"id");
            NSArray *titleOrId = @[svc ?: @"", dataId ?: @""];
            for (NSString *s in titleOrId) if ([s containsString:@"1对1急送"] || [s containsString:@"1v1"]) isFast = YES;
            NSDictionary *data = HDDict(HDValue(it, @"data"));
            NSString *title = HDCleanText(HDValue(data, @"title")) ?: @"";
            if (title.length && ![tags containsObject:title]) [tags addObject:title];
            NSString *did = HDString(data, @"id");
            if ([svc containsString:@"1对1急送"] || [did containsString:@"1v1"] || [title containsString:@"1对1急送"]) isFast = YES;
        }
    }
    if (isFast) out[@"is_fast_1v1"] = @YES;
    out[@"tags"] = [tags componentsJoinedByString:@"，"];
    out[@"is_booked"] = @(bookTitle.length > 0);

    NSMutableArray *items = [NSMutableArray array];
    for (id item in HDArray(HDValue(order, @"order_items"))) {
        NSDictionary *it = HDDict(item); NSString *name = HDString(it, @"name");
        NSInteger qty = HDValue(it, @"quantity") ? HDInteger(it, @"quantity") : 0;
        if (name.length) [items addObject:[NSString stringWithFormat:@"%@ x%ld", name, (long)qty]];
    }
    out[@"items"] = [items componentsJoinedByString:@"、"];

    NSDictionary *remarkInfo = HDValue(order, @"remark_info");
    NSString *remark = @"";
    if ([remarkInfo isKindOfClass:[NSDictionary class]]) remark = HDString(remarkInfo, @"remark");
    else if ([remarkInfo isKindOfClass:[NSString class]]) remark = (NSString *)remarkInfo;
    remark = HDCleanText(remark) ?: @"";
    out[@"remark"] = remark;
    if ([remark containsString:@"帮买"] && ![tags containsObject:@"帮买"]) {
        [tags addObject:@"帮买"]; out[@"tags"] = [tags componentsJoinedByString:@"，"];
    } else if ([out[@"tags"] rangeOfString:@"帮买"].location != NSNotFound) {
        // keep
    }

    out[@"is_combine"] = @(isCombine);
    id shipping = HDValue(order, @"shipping_state");
    out[@"shipping"] = shipping ?: @"";
    out[@"assign_at"] = HDValue(order, @"assign_at") ?: @"";
    out[@"final_at"] = HDValue(order, @"final_at") ?: @"";
    out[@"transfer_expire_at"] = HDValue(order, @"transfer_expire_at") ?: @"";
    id usage = HDValue(order, @"sp_usage_map");
    if ([usage isKindOfClass:[NSDictionary class]]) out[@"sp_usage_map"] = usage;
    id merge = HDValue(order, @"is_merge");
    if (merge) out[@"is_merge"] = merge;
    id groups = HDValue(order, @"groupOrderIds");
    if ([groups isKindOfClass:[NSArray class]]) out[@"groupOrderIds"] = groups;
    // source data consumed by 0x48c68.
    if (HDValue(order, @"predict_ts") != nil) out[@"predict_ts"] = HDValue(order, @"predict_ts");
    return out;
}

#pragma mark - 0x425f4 filtering

- (NSDictionary *)evaluateOrder:(NSDictionary *)order config:(NSDictionary *)cfg {
    NSMutableDictionary *n = [[self normalizedOrderForOrder:order] mutableCopy];
    if (!n.count) return @{ @"pass": @NO, @"fail_reason": @"条件未通过" };
    NSString *tags = n[@"tags"] ?: @"";
    __block NSString *fail = nil; __block BOOL pass = YES;
    BOOL (^failWith)(NSString *) = ^BOOL(NSString *reason) { fail = reason; pass = NO; return NO; };
    if ([cfg[@"kConfigNoBookedOrder"] boolValue] && [n[@"is_booked"] boolValue]) failWith(@"不抢预定单");
    else if ([cfg[@"kConfigNoFastDeliver"] boolValue] && [n[@"is_fast_1v1"] boolValue]) failWith(@"不抢1对1急送");
    else if ([cfg[@"kConfigHelpGrab"] boolValue] && ([tags containsString:@"帮买"] || [tags containsString:@"帮抢"])) {
        pass = YES; fail = nil; // 0x453cc..0x453f0 bypass
    } else {
        NSArray *excludeTags = HDStringList(cfg[@"kFilterExcludeTags"]);
        if ([excludeTags containsObject:@"转单"] && [n[@"is_transfer"] boolValue]) failWith(@"转单订单");
        else if (HDTextMatchesAny(tags, excludeTags)) failWith(@"排除标签");
        else if ([cfg[@"kConfigNoCombine"] boolValue] && [n[@"is_combine"] boolValue]) failWith(@"不抢合单");
        else {
            double minIncome = [cfg[@"kFilterMinIncome"] doubleValue];
            double income = [n[@"income"] doubleValue];
            NSInteger minMinutes = [cfg[@"kFilterMinTimeMinute"] integerValue];
            double maxFetch = [cfg[@"kFilterMaxFetchDistance"] doubleValue];
            double fetchMeters = [n[@"fetch_distance"] doubleValue];
            if (minIncome > 0.0 && income < minIncome) failWith(@"收入过低");
            else if (minMinutes >= 1 && [n[@"minutes"] integerValue] < minMinutes) failWith(@"时间不足");
            else if (maxFetch > 0.0) {
                if (fetchMeters > 0.0) {
                    if (fetchMeters > maxFetch * 1000.0) failWith(@"取货过远");
                } else {
                    NSArray *circles = HDArray(cfg[@"circles"]);
                    if (circles.count && !HDInsideCircles([n[@"shop_lat"] doubleValue], [n[@"shop_lng"] doubleValue], circles)) failWith(@"不在取货圈");
                    else if (!circles.count) failWith(@"订单无取货距离");
                }
            }
            if (pass) {
                double maxDelivery = [cfg[@"kFilterMaxDeliveryDistance"] doubleValue];
                if (maxDelivery > 0.0 && [n[@"to_dist"] doubleValue] > maxDelivery) failWith(@"送货过远");
            }
            if (pass) {
                NSArray *list = HDStringList(cfg[@"kFilterShopWhitelist"]);
                if (list.count && !HDTextMatchesAny(n[@"shop"], list)) failWith(@"商家不在白名单");
            }
            if (pass) {
                NSArray *list = HDStringList(cfg[@"kFilterShopBlacklist"]);
                if (list.count && HDTextMatchesAny(n[@"shop"], list)) failWith(@"商家黑名单");
            }
            if (pass) {
                NSArray *list = HDStringList(cfg[@"kFilterAddrBlacklist"]);
                if (list.count && HDTextMatchesAny(n[@"to_addr"], list)) failWith(@"收货黑名单");
            }
            if (pass) {
                NSArray *list = HDStringList(cfg[@"kFilterRequireTags"]);
                if (list.count && !HDTextMatchesAny(tags, list)) failWith(@"缺少必抢标签");
            }
            if (pass) {
                NSArray *list = HDStringList(cfg[@"kFilterItemKeywords"]);
                if (list.count && !HDTextMatchesAny(n[@"items"], list)) failWith(@"商品不匹配");
            }
            if (pass) {
                NSArray *list = HDStringList(cfg[@"kFilterRequireRemark"]);
                if (list.count) {
                    NSString *remark = n[@"remark"];
                    if (!remark.length) failWith(@"无备注(必抢备注未命中)");
                    else if (!HDTextMatchesAny(remark, list)) failWith(@"备注不匹配");
                }
            }
            if (pass) {
                NSArray *list = HDStringList(cfg[@"kFilterExcludeRemark"]);
                if (list.count && HDTextMatchesAny(n[@"remark"], list)) failWith(@"不抢备注");
            }
            if (pass) {
                NSArray *list = HDStringList(cfg[@"kFilterAddrWhitelist"]);
                if (list.count && !HDTextMatchesAny(n[@"to_addr"], list)) failWith(@"收货不在白名单");
            }
            if (pass) {
                NSArray *circles = HDArray(cfg[@"fetch_circles"]);
                if (circles.count) {
                    double lat = [n[@"to_lat"] doubleValue], lng = [n[@"to_lng"] doubleValue];
                    if (!HDInsideCircles(lat, lng, circles)) failWith(@"不在收货圈");
                }
            }
        }
    }
    n[@"pass"] = @(pass);
    n[@"fail_reason"] = pass ? @"通过" : (fail ?: @"条件未通过");
    return n;
}

#pragma mark - Scheduling

- (void)recordEvaluation:(NSDictionary *)evaluation {
    @synchronized (self) {
        [_recentEvaluations addObject:evaluation];
        if (_recentEvaluations.count > 42) [_recentEvaluations removeObjectAtIndex:0]; // 0x459a0: keep 41
        NSString *tid = evaluation[@"tracking_id"];
        if (tid.length) _lastEvaluationById[tid] = evaluation;
    }
    [[NSNotificationCenter defaultCenter] postNotificationName:HDOrderEvaluatedNotification object:self userInfo:evaluation ?: @{}];
}

- (void)processOrder:(NSDictionary *)order {
    if (![order isKindOfClass:[NSDictionary class]]) return;
    NSDictionary *cfg = [ConfigHandler currentConfig] ?: @{};
    NSMutableDictionary *evaluation = [[self evaluateOrder:order config:cfg] mutableCopy];
    if ([evaluation[@"pass"] boolValue] && ![[HDAutoRoute shared] gateOrder:evaluation]) {
        evaluation[@"pass"] = @NO;
        evaluation[@"autoRouteBlocked"] = @YES;
        evaluation[@"fail_reason"] = [[HDAutoRoute shared] lastReason];
    }
    [self recordEvaluation:evaluation];
    if (![evaluation[@"pass"] boolValue]) {
        NSLog(@"[HDAutoGrab] reject %@ reason=%@", evaluation[@"tracking_id"], evaluation[@"fail_reason"]);
        return;
    }
    if (![self isRunning] || ![[DDLicenseManager sharedManager] isLicenseValid]) return;
    NSString *oid = evaluation[@"order_id"];
    if (!oid.length) oid = evaluation[@"tracking_id"];
    if (!oid.length) return;
    if ([_attemptedIds containsObject:oid]) return;
    NSDate *last = _attemptTimes[oid];
    if (last && -[last timeIntervalSinceNow] < [[NSUserDefaults standardUserDefaults] doubleForKey:@"hd_grab_interval"] ) return;
    NSInteger limit = [cfg[@"grab_limit"] integerValue]; if (limit <= 0) limit = 50;
    if (_todayCount >= limit) return;
    [_attemptedIds addObject:oid]; _attemptTimes[oid] = [NSDate date];
    [self triggerGrabForOrder:evaluation];
}

- (void)handleNativeOrders:(id)orders {
    if (![self isRunning] || ![[DDLicenseManager sharedManager] isLicenseValid]) return;
    NSArray *arr = nil;
    if ([orders isKindOfClass:[NSArray class]]) arr = (NSArray *)orders;
    else if ([orders isKindOfClass:[NSDictionary class]]) {
        NSDictionary *d = (NSDictionary *)orders;
        for (NSString *k in @[@"orders", @"order_details", @"data", @"list"])
            if ([d[k] isKindOfClass:[NSArray class]]) { arr = d[k]; break; }
        if (!arr) arr = @[d];
    }
    if (!arr.count) return;
    NSDictionary *cfg = [ConfigHandler currentConfig] ?: @{};
    double speed = [cfg[@"speed"] doubleValue]; if (speed <= 0.0) speed = 1.0;
    BOOL fast = [cfg[@"speed_mode"] isEqualToString:@"fast"];
    NSTimeInterval interval = (fast ? 0.25 : 0.8) / fmax(0.2, fmin(1.0, speed));
    NSInteger scheduled = 0;
    for (id item in arr) {
        if (![item isKindOfClass:[NSDictionary class]]) continue;
        NSMutableDictionary *ev = [[self evaluateOrder:item config:cfg] mutableCopy];
        if ([ev[@"pass"] boolValue] && ![[HDAutoRoute shared] gateOrder:ev]) {
            ev[@"pass"] = @NO;
            ev[@"autoRouteBlocked"] = @YES;
            ev[@"fail_reason"] = [[HDAutoRoute shared] lastReason];
        }
        [self recordEvaluation:ev];
        if (![ev[@"pass"] boolValue]) continue;
        NSString *oid = ev[@"order_id"]; if (!oid.length) oid = ev[@"tracking_id"];
        if (!oid.length || [_attemptedIds containsObject:oid]) continue;
        NSDate *last = _attemptTimes[oid];
        if (last && -[last timeIntervalSinceNow] < 30.0) continue;
        NSInteger limit = [cfg[@"grab_limit"] integerValue]; if (limit <= 0) limit = 50;
        if (_todayCount + scheduled >= limit) break;
        [_attemptedIds addObject:oid]; _attemptTimes[oid] = [NSDate date]; scheduled++;
        dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)((scheduled - 1) * interval * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
            if (![self isRunning] || ![[DDLicenseManager sharedManager] isLicenseValid]) return;
            [self triggerGrabForOrder:ev];
        });
    }
}

#pragma mark - 0x48c68 payload

- (NSDictionary *)bizParametersForOrder:(NSDictionary *)order {
    NSDictionary *ctx = [[self class] serverContextSnapshot];
    NSDictionary *ctxExtra = HDDict(HDValue(ctx, @"extraInfo"));
    NSString *oid = HDValue(order, @"order_id") ?: HDValue(order, @"tracking_id") ?: @"";
    NSString *sig = HDValue(order, @"signature") ?: @"";
    id predict = HDValue(order, @"predict_ts");
    if (![predict respondsToSelector:@selector(doubleValue)] || [predict doubleValue] <= 0.0)
        predict = @((long long)[NSDate date].timeIntervalSince1970);
    id worth = HDValue(order, @"worth_cents");
    if (![worth respondsToSelector:@selector(longLongValue)] || [worth longLongValue] <= 0) worth = @0;

    // extraInfo (degrade_property): 0x48efc..0x49288
    NSMutableDictionary *generated = [NSMutableDictionary dictionary];
    generated[@"college_rider"] = @([HDValue(ctx, @"college_rider") boolValue]);
    generated[@"disable_rider"] = @([HDValue(ctx, @"disable_rider") boolValue]);
    generated[@"extraInfo"] = @{
        @"agreeToInsure": @([HDValue(ctxExtra, @"agreeToInsure") boolValue]),
        @"maxOrderNum": @(MAX(1, HDInteger(ctxExtra, @"maxOrderNum"))),
        @"shippingMode": @(MAX(1, HDInteger(ctxExtra, @"shippingMode")))
    };
    generated[@"id"] = HDValue(ctx, @"id") ?: @"";
    generated[@"version"] = HDValue(ctx, @"version") ?: @"1.0";

    // 0x49320: live coordinate, otherwise the two built-in Guangzhou defaults.
    [gContextLock lock]; double lat = gLiveLat, lng = gLiveLng; [gContextLock unlock];
    if (lat == 0.0 && lng == 0.0) { lat = 23.125873353785714; lng = 113.26664403778554; }
    NSMutableString *rid = [NSMutableString stringWithCapacity:32];
    static NSString *const hex = @"0123456789ABCDEF";
    for (int i = 0; i < 32; i++) [rid appendFormat:@"%c", [hex characterAtIndex:arc4random_uniform(16)]];
    NSString *trace = [NSString stringWithFormat:@"lpd_cs.delivery_query^^%@|%lld", rid, (long long)time(NULL)];

    // assign_order_info[0] (0x49374..0x49500). The odd literal values are what
    // the original binary actually stores for knightTime / predict_delivery_at.
    NSDictionary *assignInfo = @{
        @"extraMap": @{@"tag_version": @0},
        @"knightTimeInfo": @{@"knightTime": @"extraInfo"},
        @"predict_delivery_at": @"extraInfo",
        @"signature": sig,
        @"tracking_id": oid
    };

    // 0x496f0: nine-field dictionary, then mutable copy and conditional fields.
    NSMutableDictionary *inner = [@{
        @"amount": worth,
        @"assign_order_info": @[assignInfo],
        @"confirm_assigned": @0,
        @"degrade_property": generated,
        @"latitude": [NSString stringWithFormat:@"%.14f", lat],
        @"longitude": [NSString stringWithFormat:@"%.14f", lng],
        @"source": @0,
        @"tracking_ids": oid,
        @"tt_request_id": trace
    } mutableCopy];
    if (sig.length) inner[sig] = @2;            // 0x49794..0x497b0
    NSMutableDictionary *topMap = [NSMutableDictionary dictionary];
    if (oid.length) topMap[oid] = @2;          // 0x49788..
    NSDictionary *usage = HDValue(order, @"sp_usage_map");
    if ([usage isKindOfClass:[NSDictionary class]]) {
        for (id k in (NSDictionary *)usage) {
            if ([k isKindOfClass:[NSNumber class]]) topMap[k] = @2;
        }
        inner[@"sp_usage_map"] = usage;
    }
    inner[@"extraInfo"] = @{@"topOrderType": topMap};
    inner[@"process_info"] = @[];
    return @{@"request": @{@"params": inner}};
}

- (void)triggerGrabForOrder:(NSDictionary *)order {
    [[HDAutoRoute shared] noteGrabAttempt:order];
    Class reqClass = NSClassFromString(@"ELMPizzaRequest");
    Class svcClass = NSClassFromString(@"ELMPizzaService");
    if (!reqClass || !svcClass) { NSLog(@"[HDAutoGrab] ELMPizzaRequest/ELMPizzaService unavailable"); return; }
    id req = [[reqClass alloc] init];
    if (!req) return;
    SEL setPath = NSSelectorFromString(@"setUrlPath:"), setBiz = NSSelectorFromString(@"setBizName:"), setParams = NSSelectorFromString(@"setBizParameters:"), setCompletion = NSSelectorFromString(@"setCompletion:");
    if ([req respondsToSelector:setPath]) ((void(*)(id,SEL,id))objc_msgSend)(req,setPath,kHDGrabPath);
    if ([req respondsToSelector:setBiz]) ((void(*)(id,SEL,id))objc_msgSend)(req,setBiz,@"knight");
    if ([req respondsToSelector:setCompletion])
        ((void(*)(id,SEL,id))objc_msgSend)(req,setCompletion,^(id response){ NSLog(@"[HDAutoGrab] grabCrowdOrders response: %@", response); });
    if ([req respondsToSelector:setParams])
        ((void(*)(id,SEL,id))objc_msgSend)(req,setParams,[self bizParametersForOrder:order]);
    SEL async = NSSelectorFromString(@"asyncRequest:");
    if ([svcClass respondsToSelector:async]) ((void(*)(id,SEL,id))objc_msgSend)((id)svcClass,async,req);
    else if ([svcClass instancesRespondToSelector:async]) ((void(*)(id,SEL,id))objc_msgSend)([[svcClass alloc] init],async,req);
    else { NSLog(@"[HDAutoGrab] ELMPizzaService asyncRequest: unavailable"); return; }
    _todayCount++;
    [[NSUserDefaults standardUserDefaults] setInteger:_todayCount forKey:_todayKey];
    [[NSUserDefaults standardUserDefaults] synchronize];
    NSLog(@"[HDAutoGrab] sent grabCrowdOrders order=%@ count=%ld", order[@"order_id"] ?: order[@"tracking_id"] ?: @"?", (long)_todayCount);
}
@end
