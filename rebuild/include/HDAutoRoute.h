#import <Foundation/Foundation.h>

/// Independent auto-route configuration and scoring gate.
/// Uses NSUserDefaults keys prefixed autoRoute_; never writes scheme/config storage.
@interface HDAutoRoute : NSObject

@property (nonatomic, assign) NSInteger percent;          // 0..100, default 0 (closed)
@property (nonatomic, assign) BOOL allowEmptyFirst;       // default YES
@property (nonatomic, assign) BOOL strictMissing;         // default YES
@property (nonatomic, assign, readonly) NSInteger skippedCount;
@property (nonatomic, copy, readonly) NSString *lastReason;

+ (instancetype)shared;
- (void)loadConfig;
- (void)saveConfig;
- (void)resetStats;

/// Called AFTER the original evaluation returns pass=YES. Returns YES to allow grab.
- (BOOL)gateOrder:(NSDictionary *)evaluation;

/// Remember a passed candidate after it is sent through the original grab path.
- (void)noteGrabAttempt:(NSDictionary *)evaluation;

/// Optional state-list rules (comma separated) for native order states.
- (void)setTransitRulesActiveCsv:(NSString *)activeCsv terminalCsv:(NSString *)terminalCsv pickedCsv:(NSString *)pickedCsv;
/// Debug override; default disabled (nil). Does not persist.
- (void)setInTransitOverride:(NSArray<NSDictionary *> *)orders;

@end
