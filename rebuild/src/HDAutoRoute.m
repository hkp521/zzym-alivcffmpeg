#import "include/HDAutoRoute.h"
#import "include/HDAutoGrabEngine.h"
#import <math.h>

static NSString *const kARPercent = @"autoRoute_percent";
static NSString *const kARAllowEmpty = @"autoRoute_allowEmptyFirst";
static NSString *const kARStrictMissing = @"autoRoute_strictMissing";
static NSString *const kARCache = @"autoRoute_inTransit_v1";
static NSString *const kARActiveStates = @"autoRoute_activeStatesCsv";
static NSString *const kARTerminalStates = @"autoRoute_terminalStatesCsv";
static NSString *const kARPickedStates = @"autoRoute_pickedStatesCsv";

typedef struct { double lat; double lng; } ARCoord;

static BOOL ARValid(ARCoord c) {
    return isfinite(c.lat) && isfinite(c.lng) && fabs(c.lat) <= 90.0 && fabs(c.lng) <= 180.0 && c.lat != 0.0 && c.lng != 0.0;
}
static double ARNum(id v) {
    return [v respondsToSelector:@selector(doubleValue)] ? [v doubleValue] : 0.0;
}
static NSString *ARStr(id v) {
    if ([v isKindOfClass:[NSString class]]) return (NSString *)v;
    if (v && v != [NSNull null]) return [v description];
    return @"";
}
static BOOL ARBool(id v) { return v && v != [NSNull null] && [v respondsToSelector:@selector(boolValue)] ? [v boolValue] : NO; }
static NSDictionary *ARDict(id v) { return [v isKindOfClass:[NSDictionary class]] ? (NSDictionary *)v : @{}; }
static NSArray *ARArr(id v) { return [v isKindOfClass:[NSArray class]] ? (NSArray *)v : @[]; }

static void ARVec(ARCoord a, ARCoord b, double lat0, double *x, double *y) {
    const double k = 111320.0;
    double c = cos(lat0 * M_PI / 180.0);
    *x = (b.lng - a.lng) * k * c;
    *y = (b.lat - a.lat) * k;
}
static double ARDist(ARCoord a, ARCoord b, double lat0) {
    double x = 0, y = 0;
    ARVec(a, b, lat0, &x, &y);
    return hypot(x, y);
}
static double ARDistSeg(ARCoord p, ARCoord a, ARCoord b, double lat0) {
    double px = 0, py = 0, bx = 0, by = 0;
    ARVec(a, p, lat0, &px, &py);
    ARVec(a, b, lat0, &bx, &by);
    double len2 = bx * bx + by * by;
    double t = len2 > 1e-9 ? (px * bx + py * by) / len2 : 0.0;
    if (t < 0.0) t = 0.0; if (t > 1.0) t = 1.0;
    return hypot(px - bx * t, py - by * t);
}
static double ARAngle(ARCoord a1, ARCoord a2, ARCoord b1, ARCoord b2, double lat0) {
    double x1 = 0, y1 = 0, x2 = 0, y2 = 0;
    ARVec(a1, a2, lat0, &x1, &y1);
    ARVec(b1, b2, lat0, &x2, &y2);
    double n1 = hypot(x1, y1), n2 = hypot(x2, y2);
    if (n1 < 1e-9 || n2 < 1e-9) return -1.0;
    double cs = (x1 * x2 + y1 * y2) / (n1 * n2);
    if (cs < -1.0) cs = -1.0; if (cs > 1.0) cs = 1.0;
    return acos(cs) * 180.0 / M_PI;
}
static BOOL ARContainsAny(NSString *s, NSArray<NSString *> *words) {
    if (!s.length) return NO;
    NSString *low = [s lowercaseString];
    for (NSString *w in words) {
        if (w.length && [low rangeOfString:[w lowercaseString]].location != NSNotFound) return YES;
    }
    return NO;
}

@interface HDAutoRoute () {
    NSMutableArray<NSDictionary *> *_active;
    NSMutableDictionary<NSString *, NSNumber *> *_skipCache;
    NSArray<NSDictionary *> *_debugOverride;
    NSArray<NSString *> *_activeStates;
    NSArray<NSString *> *_terminalStates;
    NSArray<NSString *> *_pickedStates;
}
@property (nonatomic, assign, readwrite) NSInteger skippedCount;
@property (nonatomic, copy, readwrite) NSString *lastReason;
@end

@implementation HDAutoRoute
@synthesize percent = _percent;
@synthesize allowEmptyFirst = _allowEmptyFirst;
@synthesize strictMissing = _strictMissing;
@synthesize skippedCount = _skipped;
@synthesize lastReason = _lastReason;

+ (instancetype)shared {
    static HDAutoRoute *s; static dispatch_once_t once;
    dispatch_once(&once, ^{ s = [[self alloc] init]; [s loadConfig]; });
    return s;
}
- (instancetype)init {
    self = [super init];
    if (self) {
        _active = [NSMutableArray array];
        _skipCache = [NSMutableDictionary dictionary];
        _skipped = 0;
        _lastReason = @"暂无";
        _percent = 0; _allowEmptyFirst = YES; _strictMissing = YES;
        _terminalStates = @[@"finish", @"complete", @"done", @"cancel", @"完成", @"已送达", @"已取消"];
        _pickedStates = @[@"已取货", @"已取餐", @"配送中", @"送餐中", @"picking", @"picked"];
        [self loadCache];
    }
    return self;
}
- (void)loadConfig {
    NSUserDefaults *d = [NSUserDefaults standardUserDefaults];
    if ([d objectForKey:@"autoRoute_initialized"]) {
        _percent = [d integerForKey:kARPercent];
        _allowEmptyFirst = [d boolForKey:kARAllowEmpty];
        _strictMissing = [d boolForKey:kARStrictMissing];
    } else {
        _percent = 0; _allowEmptyFirst = YES; _strictMissing = YES;
    }
    if (_percent < 0) _percent = 0; if (_percent > 100) _percent = 100;
    _activeStates = [self csvList:[d stringForKey:kARActiveStates]];
    NSArray *t = [self csvList:[d stringForKey:kARTerminalStates]];
    if (t.count) _terminalStates = t;
    NSArray *p = [self csvList:[d stringForKey:kARPickedStates]];
    if (p.count) _pickedStates = p;
}
- (void)saveConfig {
    NSUserDefaults *d = [NSUserDefaults standardUserDefaults];
    [d setInteger:_percent forKey:kARPercent];
    [d setBool:_allowEmptyFirst forKey:kARAllowEmpty];
    [d setBool:_strictMissing forKey:kARStrictMissing];
    [d setBool:YES forKey:@"autoRoute_initialized"];
    [d synchronize];
}
- (NSArray<NSString *> *)csvList:(NSString *)csv {
    if (!csv.length) return @[];
    NSMutableArray *a = [NSMutableArray array];
    for (NSString *s in [csv componentsSeparatedByString:@","]) {
        NSString *t = [s stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceCharacterSet]];
        if (t.length) [a addObject:t];
    }
    return a;
}
- (void)setTransitRulesActiveCsv:(NSString *)activeCsv terminalCsv:(NSString *)terminalCsv pickedCsv:(NSString *)pickedCsv {
    NSUserDefaults *d = [NSUserDefaults standardUserDefaults];
    if (activeCsv) [d setObject:activeCsv forKey:kARActiveStates];
    if (terminalCsv) [d setObject:terminalCsv forKey:kARTerminalStates];
    if (pickedCsv) [d setObject:pickedCsv forKey:kARPickedStates];
    [d synchronize];
    [self loadConfig];
}
- (void)setInTransitOverride:(NSArray<NSDictionary *> *)orders {
    _debugOverride = orders ? [orders copy] : nil; // memory only, default nil
}
- (void)resetStats {
    _skipped = 0; _lastReason = @"暂无"; [_skipCache removeAllObjects];
    self.skippedCount = 0; self.lastReason = @"暂无";
}
- (void)loadCache {
    NSData *data = [[NSUserDefaults standardUserDefaults] dataForKey:kARCache];
    if (!data) return;
    id obj = [NSJSONSerialization JSONObjectWithData:data options:0 error:nil];
    if ([obj isKindOfClass:[NSArray class]]) {
        _active = [NSMutableArray array];
        for (id item in (NSArray *)obj) if ([item isKindOfClass:[NSDictionary class]]) [_active addObject:item];
    }
}
- (void)saveCache {
    NSArray *arr = [_active count] > 20 ? [_active subarrayWithRange:NSMakeRange([_active count] - 20, 20)] : _active;
    NSData *data = [NSJSONSerialization dataWithJSONObject:arr options:0 error:nil];
    if (data) {
        [[NSUserDefaults standardUserDefaults] setObject:data forKey:kARCache];
        [[NSUserDefaults standardUserDefaults] synchronize];
    }
}
- (ARCoord)coordFrom:(NSDictionary *)o latKey:(NSString *)lk lngKey:(NSString *)ng {
    ARCoord c; c.lat = ARNum(o[lk]); c.lng = ARNum(o[ng]); return c;
}
- (BOOL)isTerminal:(NSDictionary *)o {
    NSString *shipping = ARStr(o[@"shipping"]);
    if (ARContainsAny(shipping, _terminalStates)) return YES;
    if (ARContainsAny(ARStr(o[@"status"]), _terminalStates)) return YES;
    return NO;
}
- (BOOL)isPicked:(NSDictionary *)o {
    if (ARBool(o[@"pickedUp"])) return YES;
    return ARContainsAny(ARStr(o[@"shipping"]), _pickedStates);
}
- (NSArray<NSDictionary *> *)effectiveActive {
    if (_debugOverride) return _debugOverride; // debug only, default nil
    NSMutableArray *out = [NSMutableArray array];
    for (id item in _active) {
        if (![item isKindOfClass:[NSDictionary class]]) continue;
        NSDictionary *o = (NSDictionary *)item;
        if ([self isTerminal:o]) continue;
        NSString *st = ARStr(o[@"shipping"]);
        if (_activeStates.count && ![_activeStates containsObject:st]) continue;
        [out addObject:o];
    }
    return out;
}
- (void)noteGrabAttempt:(NSDictionary *)evaluation {
    if (_percent <= 0 || ![evaluation isKindOfClass:[NSDictionary class]]) return;
    NSString *oid = ARStr(evaluation[@"order_id"]); if (!oid.length) oid = ARStr(evaluation[@"tracking_id"]);
    if (!oid.length) return;
    for (NSDictionary *o in _active) if ([ARStr(o[@"id"]) isEqualToString:oid]) return;
    ARCoord pa = [self coordFrom:evaluation latKey:@"shop_lat" lngKey:@"shop_lng"];
    ARCoord da = [self coordFrom:evaluation latKey:@"to_lat" lngKey:@"to_lng"];
    if (!ARValid(pa) || !ARValid(da)) return;
    double dead = ARNum(evaluation[@"predict_ts"]);
    NSDictionary *entry = @{ @"id": oid, @"lat_pick": @(pa.lat), @"lng_pick": @(pa.lng),
        @"lat_drop": @(da.lat), @"lng_drop": @(da.lng), @"pickedUp": @([self isPicked:evaluation]),
        @"shipping": ARStr(evaluation[@"shipping"]), @"deadline": @(dead), @"tags": ARStr(evaluation[@"tags"]) };
    [_active addObject:entry];
    [self saveCache];
}

- (void)recordSkip:(NSString *)reason orderId:(NSString *)oid remember:(BOOL)remember {
    if (oid.length && _skipCache[oid]) return;
    _skipped++; _lastReason = reason ?: @"顺路未通过";
    if (remember && oid.length) _skipCache[oid] = @(_percent);
    self.skippedCount = _skipped; self.lastReason = _lastReason;
}
- (NSString *)reasonForScore:(double)total theta:(double)theta delta:(double)delta dPick:(double)dPick timeBrake:(BOOL)timeBrake {
    if (theta > 105.0) return [NSString stringWithFormat:@"反向 %.0f°", theta];
    if (delta > 2000.0) return [NSString stringWithFormat:@"绕路超限 +%.1fkm", delta / 1000.0];
    if (timeBrake) return @"时限紧张";
    if (dPick > 1200.0) return [NSString stringWithFormat:@"偏离取餐 %.0fm", dPick];
    return [NSString stringWithFormat:@"顺路度不足 %.0f%%", total];
}

- (BOOL)gateOrder:(NSDictionary *)order {
    if (_percent <= 0) return YES; // P=0: short-circuit original behavior
    if (![order isKindOfClass:[NSDictionary class]]) return YES;
    NSString *oid = ARStr(order[@"order_id"]); if (!oid.length) oid = ARStr(order[@"tracking_id"]);
    if (oid.length && [_skipCache[oid] integerValue] == _percent) return NO;

    double riderLat = 0, riderLng = 0;
    BOOL hasRider = [HDAutoGrabEngine getLiveCoordinateLat:&riderLat lng:&riderLng];
    ARCoord rider = {riderLat, riderLng};
    ARCoord pn = [self coordFrom:order latKey:@"shop_lat" lngKey:@"shop_lng"];
    ARCoord dn = [self coordFrom:order latKey:@"to_lat" lngKey:@"to_lng"];
    NSArray<NSDictionary *> *active = [self effectiveActive];

    if (active.count == 0) {
        if (_allowEmptyFirst) { _lastReason = @"空载放行"; self.lastReason = _lastReason; return YES; }
        [self recordSkip:@"空载不接首单" orderId:oid remember:YES]; return NO;
    }
    if (!ARValid(rider) || !ARValid(pn) || !ARValid(dn)) {
        if (_strictMissing) { [self recordSkip:@"缺坐标跳过" orderId:oid remember:YES]; return NO; }
        _lastReason = @"缺坐标放行"; self.lastReason = _lastReason; return YES;
    }
    double lat0 = rider.lat;
    NSDictionary *anchor = nil; double bestRem = -1.0, bestSlack = 1e300;
    ARCoord pa = {0,0}, da = {0,0}; BOOL anchorPicked = NO;
    double earliest = 0, eoPx = 0, eoPy = 0, eoDx = 0, eoDy = 0; BOOL eoPicked = NO;
    for (NSDictionary *o in active) {
        ARCoord p = {ARNum(o[@"lat_pick"]), ARNum(o[@"lng_pick"])};
        ARCoord d = {ARNum(o[@"lat_drop"]), ARNum(o[@"lng_drop"])};
        if (!ARValid(p) || !ARValid(d)) continue;
        BOOL picked = ARBool(o[@"pickedUp"]);
        double rem = picked ? ARDist(rider, d, lat0) : (ARDist(rider, p, lat0) + ARDist(p, d, lat0));
        double dl = ARNum(o[@"deadline"]);
        double slack = dl > 0 ? dl : 1e300;
        if (rem > bestRem + 100.0 || (fabs(rem - bestRem) <= 100.0 && slack < bestSlack)) {
            anchor = o; bestRem = rem; bestSlack = slack;
            pa = p; da = d; anchorPicked = picked;
        }
        if (dl > 0 && (earliest == 0 || dl < earliest)) {
            earliest = dl; eoPx = p.lat; eoPy = p.lng; eoDx = d.lat; eoDy = d.lng; eoPicked = picked;
        }
    }
    if (!anchor) { [self recordSkip:@"在途单缺坐标" orderId:oid remember:YES]; return NO; }
    double theta = anchorPicked ? ARAngle(rider, da, pn, dn, lat0) : ARAngle(pa, da, pn, dn, lat0);
    if (theta < 0) { [self recordSkip:@"缺坐标跳过" orderId:oid remember:YES]; return NO; }
    double dPick = anchorPicked ? ARDistSeg(pn, rider, da, lat0) : fmin(ARDistSeg(pn, rider, pa, lat0), ARDistSeg(pn, pa, da, lat0));
    double s1 = dPick <= 200.0 ? 30.0 : (dPick <= 1200.0 ? 30.0 * (1200.0 - dPick) / 1000.0 : 0.0);
    double rx = 0, ry = 0, ax = 0, ay = 0;
    ARVec(rider, pn, lat0, &rx, &ry); ARVec(rider, da, lat0, &ax, &ay);
    if (rx * ax + ry * ay < 0.0 && ARDist(rider, pn, lat0) > 300.0) s1 = fmin(s1, 5.0);
    double s2 = theta <= 25.0 ? 30.0 : (theta <= 90.0 ? 30.0 * (90.0 - theta) / 65.0 : 0.0);
    double coef = 1.3;
    #define ARD(A,B) (ARDist((A),(B),lat0) * coef)
    double base, newLen;
    if (!anchorPicked) {
        base = ARD(rider, pa) + ARD(pa, da);
        double v1 = ARD(rider, pn) + ARD(pn, pa) + ARD(pa, dn) + ARD(dn, da);
        double v2 = ARD(rider, pa) + ARD(pa, pn) + ARD(pn, dn) + ARD(dn, da);
        double v3 = ARD(rider, pa) + ARD(pa, pn) + ARD(pn, da) + ARD(da, dn);
        newLen = fmin(v1, fmin(v2, v3));
    } else {
        base = ARD(rider, da);
        double v1 = ARD(rider, pn) + ARD(pn, dn) + ARD(dn, da);
        double v2 = ARD(rider, pn) + ARD(pn, da) + ARD(da, dn);
        newLen = fmin(v1, v2);
    }
    #undef ARD
    double delta = fmax(0.0, newLen - base);
    double s3 = delta <= 400.0 ? 25.0 : (delta <= 2000.0 ? 25.0 * (2000.0 - delta) / 1600.0 : 0.0);
    double dDrop = 1e300;
    for (NSDictionary *o in active) {
        ARCoord d = {ARNum(o[@"lat_drop"]), ARNum(o[@"lng_drop"])};
        if (ARValid(d)) dDrop = fmin(dDrop, ARDist(dn, d, lat0));
    }
    if (dDrop > 1e200) dDrop = 0.0;
    double s4 = dDrop <= 300.0 ? 15.0 : (dDrop <= 1000.0 ? 15.0 * (1000.0 - dDrop) / 700.0 : 0.0);
    double total = s1 + s2 + s3 + s4;
    BOOL twin = NO;
    for (NSDictionary *o in active) {
        if (ARBool(o[@"pickedUp"])) continue;
        ARCoord p = {ARNum(o[@"lat_pick"]), ARNum(o[@"lng_pick"])};
        if (ARValid(p) && ARDist(pn, p, lat0) <= 150.0 && dDrop <= 500.0) { twin = YES; break; }
    }
    if (twin) total = fmax(total, 92.0);
    if (theta > 105.0 && dDrop > 500.0) total = fmin(total, 30.0);
    BOOL timeBrake = NO;
    if (earliest > 0) {
        ARCoord ep = {eoPx, eoPy}, ed = {eoDx, eoDy};
        double eoDist = eoPicked ? ARDist(rider, ed, lat0) : (ARDist(rider, ep, lat0) + ARDist(ep, ed, lat0));
        double slackMin = (earliest - [[NSDate date] timeIntervalSince1970]) / 60.0 - ((eoDist + delta) / 220.0 + 4.0);
        if (slackMin < 5.0) { timeBrake = YES; total = fmin(total, 20.0); }
    }
    if (total < (double)_percent) {
        [self recordSkip:[self reasonForScore:total theta:theta delta:delta dPick:dPick timeBrake:timeBrake] orderId:oid remember:YES];
        return NO;
    }
    _lastReason = [NSString stringWithFormat:@"顺路放行 %.0f%%", total];
    self.lastReason = _lastReason;
    return YES;
}

- (void)setPercent:(NSInteger)percent {
    if (percent < 0) percent = 0; if (percent > 100) percent = 100;
    percent = (percent / 5) * 5;
    if (percent != _percent) {
        _percent = percent;
        [_skipCache removeAllObjects];
    }
    [self saveConfig];
}
@end
