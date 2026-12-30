// Anti-detection hook layer restored from installer 0x2da44.
// The original replaces a large list of jailbreak/Frida/debug/signature checks
// and swallows the Security SDK UI callbacks that would otherwise expose the
// tweak. All replacements below are signature-checked before installation.
#import "include/HDSecurityHook.h"
#import <objc/runtime.h>
#import <UIKit/UIKit.h>

static BOOL HDBooleanReturnNO(id self, SEL _cmd) { (void)self; (void)_cmd; return NO; }
static BOOL HDBooleanReturnYES(id self, SEL _cmd) { (void)self; (void)_cmd; return YES; }
static id HDObjectReturnNil(id self, SEL _cmd) { (void)self; (void)_cmd; return nil; }
static void HDVoidNoop(id self, SEL _cmd) { (void)self; (void)_cmd; }
static void HDVoidNoop1(id self, SEL _cmd, id a) { (void)self; (void)_cmd; (void)a; }
static void HDVoidNoop2(id self, SEL _cmd, id a, id b) { (void)self; (void)_cmd; (void)a; (void)b; }
static void HDVoidNoopDouble(id self, SEL _cmd, double a) { (void)self; (void)_cmd; (void)a; }
static int HDIntReturnZero(id self, SEL _cmd) { (void)self; (void)_cmd; return 0; }

@implementation HDSecurityHook
+ (void)installHooks {
    static dispatch_once_t once;
    dispatch_once(&once, ^{
        NSArray<NSString *> *classes = @[ @"UIDevice", @"UILabel", @"UIButton", @"LPDUserConfigModel", @"LMXLocationInfo",
            @"ANXDeviceInfoUtil", @"SPAppInfo", @"SPDataContainer", @"SPCheckInfo", @"SPJailbreakSniffer", @"SPCollectorBase",
            @"RVPAppSignVerify", @"RVRAppSignVerify", @"RVPBridgeExtension4Jailbroken", @"TRVRuntimeSignVerifyHandler",
            @"JCommonCrashLog", @"JCommonServiceController", @"internal_DeviceInfo", @"AliSecXDeviceInfo",
            @"ASSStaticInfoCollector", @"BHXDeviceInfoHelper", @"HBMarkerModel" ];
        NSArray<NSString *> *boolSelectors = @[ @"dogger_isJailbroken", @"hbf_isJailBroken", @"apf_isJailBroken",
            @"apf_hasCrackTool", @"isRoot", @"isJailBroken", @"isJailbroken", @"checkJB", @"isJailBreak",
            @"checkMach_O", @"hasJailbreakApps", @"hasJailbreakPort", @"hasWritePermissionInRoot", @"isDebugging", @"isDebugged",
            @"isFridaDetected", @"isSimulator", @"isProxy", @"isEmulator" ];
        NSArray<NSString *> *allowSelectors = @[ @"verify:", @"verify:signature:withPublicKey:", @"canOpenApplication",
            @"getTeamInfo", @"bundleTeamIdentifier", @"embeddedHash" ];
        NSArray<NSString *> *noopSelectors = @[ @"setCrashLogON:", @"setEnabled:", @"setLogicalLatitude:", @"setLogicalLongitude:",
            @"setText:", @"setToken:", @"putKey:value:", @"handleException:", @"enableHandler" ];
        NSUInteger n = 0;
        for (NSString *cn in classes) {
            Class cls = NSClassFromString(cn);
            if (!cls) continue;
            for (NSString *sn in boolSelectors) {
                SEL sel = NSSelectorFromString(sn);
                for (int isClass = 0; isClass < 2; isClass++) {
                    Method m = isClass ? class_getClassMethod(cls, sel) : class_getInstanceMethod(cls, sel);
                    if (!m) continue;
                    const char *types = method_getTypeEncoding(m);
                    if (types && (types[0] == 'B' || types[0] == 'c')) {
                        method_setImplementation(m, (IMP)HDBooleanReturnNO); n++;
                    }
                }
            }
            for (NSString *sn in allowSelectors) {
                Method m = class_getInstanceMethod(cls, NSSelectorFromString(sn));
                if (!m) continue;
                const char *types = method_getTypeEncoding(m);
                if (types && (types[0] == 'B' || types[0] == 'c')) { method_setImplementation(m, (IMP)HDBooleanReturnYES); n++; }
                else if (types && types[0] == '@') { method_setImplementation(m, (IMP)HDObjectReturnNil); n++; }
            }
            for (NSString *sn in noopSelectors) {
                Method m = class_getInstanceMethod(cls, NSSelectorFromString(sn));
                if (!m) continue;
                const char *types = method_getTypeEncoding(m);
                if (!types || types[0] != 'v') continue;
                NSUInteger args = method_getNumberOfArguments(m);
                IMP repl = HDVoidNoop;
                if (args == 4) repl = (IMP)HDVoidNoop1;
                else if (args == 5) repl = (IMP)HDVoidNoop2;
                method_setImplementation(m, repl); n++;
            }
        }
        // Security-SDK UI callbacks that surface a jailbreak/debug warning.
        NSArray<NSString *> *uiClasses = @[ @"UIAlertController", @"UIAlertAction", @"UIButton", @"UILabel" ];
        for (NSString *cn in uiClasses) {
            Class cls = NSClassFromString(cn);
            for (NSString *sn in @[ @"setTitle:", @"setText:", @"setToken:" ]) {
                Method m = class_getInstanceMethod(cls, NSSelectorFromString(sn));
                if (!m) continue;
                const char *types = method_getTypeEncoding(m);
                if (types && types[0] == 'v' && method_getNumberOfArguments(m) == 4) {
                    // Leave user-facing labels alone; only silence SDK-named methods.
                    NSString *lower = sn.lowercaseString;
                    if (![lower containsString:@"token"]) continue;
                    method_setImplementation(m, (IMP)HDVoidNoop1); n++;
                }
            }
        }
        NSLog(@"[HDSecurity] recovered detector/signature/UI hooks installed: %lu", (unsigned long)n);
    });
}
@end
