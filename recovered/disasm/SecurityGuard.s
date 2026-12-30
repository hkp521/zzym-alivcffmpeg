
; ===== FUNCTION 0xfe68 size=0x40 +[SecurityGuard sharedGuard] =====
0000fe68: adrp      x8, #0x2d0000
0000fe6c: ldr       x8, [x8, #0x670]
0000fe70: cmn       x8, #1
0000fe74: b.ne      #0xfe84
0000fe78: adrp      x8, #0x2d0000
0000fe7c: ldr       x0, [x8, #0x668]
0000fe80: b         #0x85d40 ; ->_objc_retainAutoreleaseReturnValue
0000fe84: stp       x29, x30, [sp, #-0x10]!
0000fe88: mov       x29, sp
0000fe8c: adrp      x0, #0x2d0000
0000fe90: add       x0, x0, #0x670
0000fe94: adrp      x1, #0xa0000
0000fe98: add       x1, x1, #0x3e0 ; GOT->__NSConcreteGlobalBlock
0000fe9c: bl        #0x85b78 ; ->_dispatch_once
0000fea0: ldp       x29, x30, [sp], #0x10
0000fea4: b         #0xfe78

; ===== FUNCTION 0xfee8 size=0x4 -[SecurityGuard startMonitoring] =====
0000fee8: ret       

; ===== FUNCTION 0xfeec size=0x3b8 -[SecurityGuard isFridaDetected] =====
0000feec: sub       sp, sp, #0x90
0000fef0: stp       x28, x27, [sp, #0x30]
0000fef4: stp       x26, x25, [sp, #0x40]
0000fef8: stp       x24, x23, [sp, #0x50]
0000fefc: stp       x22, x21, [sp, #0x60]
0000ff00: stp       x20, x19, [sp, #0x70]
0000ff04: stp       x29, x30, [sp, #0x80]
0000ff08: add       x29, sp, #0x80
0000ff0c: adrp      x8, #0xac000
0000ff10: ldr       x8, [x8, #0xa58] ; "n"
0000ff14: ldr       x8, [x8]
0000ff18: str       x8, [sp, #0x28]
0000ff1c: bl        #0x85ad0 ; ->__dyld_image_count
0000ff20: cmp       w0, #1
0000ff24: b.lt      #0xfffc
0000ff28: mov       x19, x0
0000ff2c: mov       w20, #0
0000ff30: adrp      x21, #0xa7000
0000ff34: add       x21, x21, #0xf78 ; @" frida"
0000ff38: adrp      x22, #0xa7000
0000ff3c: add       x22, x22, #0xf98 ; @" gumjs"
0000ff40: adrp      x23, #0xa7000
0000ff44: add       x23, x23, #0xfb8 ; @" frida-gadget"
0000ff48: adrp      x24, #0xa7000
0000ff4c: add       x24, x24, #0xfd8 ; @" libfrida"
0000ff50: b         #0xff78
0000ff54: mov       x0, x26
0000ff58: bl        #0x85d1c ; ->_objc_release
0000ff5c: mov       x0, x25
0000ff60: bl        #0x85d1c ; ->_objc_release
0000ff64: and       w8, w20, #1
0000ff68: orr       w9, w20, #1
0000ff6c: add       w20, w8, w9
0000ff70: cmp       w20, w19
0000ff74: b.eq      #0xfffc
0000ff78: mov       x0, x20
0000ff7c: bl        #0x85ac4 ; ->__dyld_get_image_name
0000ff80: cbz       x0, #0xff64
0000ff84: mov       x2, x0
0000ff88: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
0000ff8c: mov       x29, x29
0000ff90: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0000ff94: mov       x25, x0
0000ff98: bl        #0x87e20 ; ->objc_msgSend$lowercaseString
0000ff9c: mov       x29, x29
0000ffa0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0000ffa4: mov       x26, x0
0000ffa8: mov       x2, x21
0000ffac: bl        #0x872e0 ; ->objc_msgSend$containsString:
0000ffb0: tbnz      w0, #0, #0xffe4
0000ffb4: mov       x0, x26
0000ffb8: mov       x2, x22
0000ffbc: bl        #0x872e0 ; ->objc_msgSend$containsString:
0000ffc0: tbnz      w0, #0, #0xffe4
0000ffc4: mov       x0, x26
0000ffc8: mov       x2, x23
0000ffcc: bl        #0x872e0 ; ->objc_msgSend$containsString:
0000ffd0: tbnz      w0, #0, #0xffe4
0000ffd4: mov       x0, x26
0000ffd8: mov       x2, x24
0000ffdc: bl        #0x872e0 ; ->objc_msgSend$containsString:
0000ffe0: tbz       w0, #0, #0xff54
0000ffe4: mov       x0, x26
0000ffe8: bl        #0x85d1c ; ->_objc_release
0000ffec: mov       x0, x25
0000fff0: bl        #0x85d1c ; ->_objc_release
0000fff4: mov       w0, #1
0000fff8: b         #0x1020c
0000fffc: mov       x22, #0
00010000: mov       w23, #2
00010004: adrp      x24, #0x92000
00010008: add       x24, x24, #0xa40
0001000c: mov       w25, #0xc350
00010010: adrp      x19, #0x93000
00010014: add       x19, x19, #0x32f ; "127.0.0.1"
00010018: b         #0x10028
0001001c: add       x22, x22, #4
00010020: cmp       x22, #0x10
00010024: b.eq      #0x100c0
00010028: mov       w0, #2
0001002c: mov       w1, #1
00010030: mov       w2, #0
00010034: bl        #0x85e30 ; ->_socket
00010038: tbnz      w0, #0x1f, #0x1001c
0001003c: mov       x20, x0
00010040: strb      w23, [sp, #0x11]
00010044: ldrh      w8, [x24, x22]
00010048: rev       w8, w8
0001004c: lsr       w8, w8, #0x10
00010050: strh      w8, [sp, #0x12]
00010054: mov       x0, x19
00010058: bl        #0x85be4 ; ->_inet_addr
0001005c: str       w0, [sp, #0x14]
00010060: str       xzr, [sp]
00010064: str       w25, [sp, #8]
00010068: mov       x3, sp
0001006c: mov       x0, x20
00010070: mov       w1, #0xffff
00010074: mov       w2, #0x1006
00010078: mov       w4, #0x10
0001007c: bl        #0x85e00 ; ->_setsockopt
00010080: mov       x3, sp
00010084: mov       x0, x20
00010088: mov       w1, #0xffff
0001008c: mov       w2, #0x1005
00010090: mov       w4, #0x10
00010094: bl        #0x85e00 ; ->_setsockopt
00010098: add       x1, sp, #0x10
0001009c: mov       x0, x20
000100a0: mov       w2, #0x10
000100a4: bl        #0x85b3c ; ->_connect
000100a8: mov       x21, x0
000100ac: mov       x0, x20
000100b0: bl        #0x85b30 ; ->_close
000100b4: cbnz      w21, #0x1001c
000100b8: mov       w0, #1
000100bc: b         #0x1020c
000100c0: adrp      x8, #0x92000
000100c4: add       x8, x8, #0xa50
000100c8: ldr       q0, [x8]
000100cc: str       q0, [sp, #0x10]
000100d0: str       xzr, [sp]
000100d4: add       x0, sp, #0x10
000100d8: mov       x3, sp
000100dc: mov       w1, #4
000100e0: mov       x2, #0
000100e4: mov       x4, #0
000100e8: mov       x5, #0
000100ec: bl        #0x85e84 ; ->_sysctl
000100f0: cmn       w0, #1
000100f4: b.eq      #0x10208
000100f8: ldr       x0, [sp]
000100fc: bl        #0x85c14 ; ->_malloc
00010100: cbz       x0, #0x1020c
00010104: mov       x19, x0
00010108: add       x0, sp, #0x10
0001010c: mov       x3, sp
00010110: mov       w1, #4
00010114: mov       x2, x19
00010118: mov       x4, #0
0001011c: mov       x5, #0
00010120: bl        #0x85e84 ; ->_sysctl
00010124: cmn       w0, #1
00010128: b.eq      #0x10200
0001012c: ldr       x8, [sp]
00010130: lsr       x8, x8, #3
00010134: mov       x9, #0xc0cb
00010138: movk      x9, #0xadd3, lsl #16
0001013c: movk      x9, #0x61f9, lsl #32
00010140: movk      x9, #0x3291, lsl #48
00010144: umulh     x8, x8, x9
00010148: lsr       x8, x8, #4
0001014c: cmp       w8, #1
00010150: b.lt      #0x10200
00010154: mov       x27, #0
00010158: and       x28, x8, #0x7fffffff
0001015c: add       x20, x19, #0xf3 ; "tem"
00010160: adrp      x21, #0xa7000
00010164: add       x21, x21, #0xf78 ; @" frida"
00010168: adrp      x23, #0xa7000
0001016c: add       x23, x23, #0xff8 ; @" frida-server"
00010170: adrp      x24, #0xa8000
00010174: add       x24, x24, #0x18 ; @" frida-helper"
00010178: adrp      x25, #0xa8000
0001017c: add       x25, x25, #0x38 ; @" frida-agent"
00010180: mov       x2, x20
00010184: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
00010188: mov       x29, x29
0001018c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010190: mov       x22, x0
00010194: bl        #0x87e20 ; ->objc_msgSend$lowercaseString
00010198: mov       x29, x29
0001019c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000101a0: mov       x26, x0
000101a4: mov       x2, x21
000101a8: bl        #0x872e0 ; ->objc_msgSend$containsString:
000101ac: tbnz      w0, #0, #0x10244
000101b0: mov       x0, x26
000101b4: mov       x2, x23
000101b8: bl        #0x872e0 ; ->objc_msgSend$containsString:
000101bc: tbnz      w0, #0, #0x10244
000101c0: mov       x0, x26
000101c4: mov       x2, x24
000101c8: bl        #0x872e0 ; ->objc_msgSend$containsString:
000101cc: tbnz      w0, #0, #0x10244
000101d0: mov       x0, x26
000101d4: mov       x2, x25
000101d8: bl        #0x872e0 ; ->objc_msgSend$containsString:
000101dc: cbnz      w0, #0x10244
000101e0: mov       x0, x26
000101e4: bl        #0x85d1c ; ->_objc_release
000101e8: mov       x0, x22
000101ec: bl        #0x85d1c ; ->_objc_release
000101f0: add       x27, x27, #1
000101f4: add       x20, x20, #0x288 ; "ionManager"
000101f8: subs      x28, x28, #1
000101fc: b.ne      #0x10180
00010200: mov       x0, x19
00010204: bl        #0x85ba8 ; ->_free
00010208: mov       w0, #0
0001020c: ldr       x8, [sp, #0x28]
00010210: adrp      x9, #0xac000
00010214: ldr       x9, [x9, #0xa58] ; "n"
00010218: ldr       x9, [x9]
0001021c: cmp       x9, x8
00010220: b.ne      #0x1025c
00010224: ldp       x29, x30, [sp, #0x80]
00010228: ldp       x20, x19, [sp, #0x70]
0001022c: ldp       x22, x21, [sp, #0x60]
00010230: ldp       x24, x23, [sp, #0x50]
00010234: ldp       x26, x25, [sp, #0x40]
00010238: ldp       x28, x27, [sp, #0x30]
0001023c: add       sp, sp, #0x90
00010240: ret       
00010244: mov       x0, x19
00010248: bl        #0x85ba8 ; ->_free
0001024c: mov       x0, x26
00010250: bl        #0x85d1c ; ->_objc_release
00010254: mov       x0, x22
00010258: b         #0xfff0
0001025c: bl        #0x85aac ; ->___stack_chk_fail
00010260: mov       x19, x0
00010264: mov       x0, x22
00010268: b         #0x10298
0001026c: mov       x19, x0
00010270: mov       x0, x26
00010274: bl        #0x85d1c ; ->_objc_release
00010278: mov       x0, x22
0001027c: b         #0x10298
00010280: mov       x19, x0
00010284: b         #0x10294
00010288: mov       x19, x0
0001028c: mov       x0, x26
00010290: bl        #0x85d1c ; ->_objc_release
00010294: mov       x0, x25
00010298: bl        #0x85d1c ; ->_objc_release
0001029c: mov       x0, x19
000102a0: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x102a4 size=0xa0 -[SecurityGuard isDebugged] =====
000102a4: stp       x28, x27, [sp, #-0x20]!
000102a8: stp       x29, x30, [sp, #0x10]
000102ac: add       x29, sp, #0x10
000102b0: sub       sp, sp, #0x2b0
000102b4: adrp      x8, #0xac000
000102b8: ldr       x8, [x8, #0xa58] ; "n"
000102bc: ldr       x8, [x8]
000102c0: stur      x8, [x29, #-0x18]
000102c4: mov       w8, #0x288
000102c8: str       x8, [sp, #8]
000102cc: str       wzr, [sp, #0x30]
000102d0: mov       x8, #1
000102d4: movk      x8, #0xe, lsl #32
000102d8: stur      x8, [x29, #-0x28]
000102dc: mov       w8, #1
000102e0: stur      w8, [x29, #-0x20]
000102e4: bl        #0x85bc0 ; ->_getpid
000102e8: stur      w0, [x29, #-0x1c]
000102ec: sub       x0, x29, #0x28
000102f0: add       x2, sp, #0x10
000102f4: add       x3, sp, #8
000102f8: mov       w1, #4
000102fc: mov       x4, #0
00010300: mov       x5, #0
00010304: bl        #0x85e84 ; ->_sysctl
00010308: cmp       w0, #0
0001030c: ldr       w8, [sp, #0x30]
00010310: ubfx      w8, w8, #0xb, #1
00010314: csel      w0, wzr, w8, ne
00010318: ldur      x8, [x29, #-0x18]
0001031c: adrp      x9, #0xac000
00010320: ldr       x9, [x9, #0xa58] ; "n"
00010324: ldr       x9, [x9]
00010328: cmp       x9, x8
0001032c: b.ne      #0x10340
00010330: add       sp, sp, #0x2b0
00010334: ldp       x29, x30, [sp, #0x10]
00010338: ldp       x28, x27, [sp], #0x20
0001033c: ret       
00010340: bl        #0x85aac ; ->___stack_chk_fail

; ===== FUNCTION 0x10344 size=0xa8 -[SecurityGuard hasFridaEnvironment] =====
00010344: stp       x22, x21, [sp, #-0x30]!
00010348: stp       x20, x19, [sp, #0x10]
0001034c: stp       x29, x30, [sp, #0x20]
00010350: add       x29, sp, #0x20
00010354: adrp      x0, #0x93000
00010358: add       x0, x0, #0x35f ; "DYLD_INSERT_LIBRARIES"
0001035c: bl        #0x85bb4 ; ->_getenv
00010360: cbz       x0, #0x103b4
00010364: mov       x2, x0
00010368: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
0001036c: mov       x29, x29
00010370: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010374: mov       x19, x0
00010378: bl        #0x87e20 ; ->objc_msgSend$lowercaseString
0001037c: mov       x29, x29
00010380: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010384: mov       x20, x0
00010388: adrp      x2, #0xa7000
0001038c: add       x2, x2, #0xf78 ; @" frida"
00010390: bl        #0x872e0 ; ->objc_msgSend$containsString:
00010394: mov       x21, x0
00010398: mov       x0, x20
0001039c: bl        #0x85d1c ; ->_objc_release
000103a0: mov       x0, x19
000103a4: bl        #0x85d1c ; ->_objc_release
000103a8: tbz       w21, #0, #0x103b4
000103ac: mov       w0, #1
000103b0: b         #0x103b8
000103b4: mov       w0, #0
000103b8: ldp       x29, x30, [sp, #0x20]
000103bc: ldp       x20, x19, [sp, #0x10]
000103c0: ldp       x22, x21, [sp], #0x30
000103c4: ret       
000103c8: mov       x21, x0
000103cc: mov       x0, x20
000103d0: bl        #0x85d1c ; ->_objc_release
000103d4: b         #0x103dc
000103d8: mov       x21, x0
000103dc: mov       x0, x19
000103e0: bl        #0x85d1c ; ->_objc_release
000103e4: mov       x0, x21
000103e8: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x103ec size=0xe4 -[SecurityGuard performSecurityCheck] =====
000103ec: sub       sp, sp, #0x80
000103f0: stp       x22, x21, [sp, #0x50]
000103f4: stp       x20, x19, [sp, #0x60]
000103f8: stp       x29, x30, [sp, #0x70]
000103fc: add       x29, sp, #0x70
00010400: ldrb      w8, [x0, #8]
00010404: tbnz      w8, #0, #0x104a4
00010408: mov       x19, x0
0001040c: bl        #0x87b80 ; ->objc_msgSend$isFridaDetected
00010410: mov       x21, x0
00010414: mov       x0, x19
00010418: bl        #0x87820 ; ->objc_msgSend$hasFridaEnvironment
0001041c: mov       x20, x0
00010420: mov       x0, x19
00010424: bl        #0x87b20 ; ->objc_msgSend$isDebugged
00010428: tbnz      w21, #0, #0x1046c
0001042c: cbnz      w20, #0x1046c
00010430: cbz       w0, #0x104b8
00010434: adrp      x8, #0xac000
00010438: ldr       x8, [x8, #0xa38] ; "j"
0001043c: mov       w9, #-0x3e000000
00010440: adrp      x10, #0x10000
00010444: add       x10, x10, #0x4d8
00010448: stp       x8, x9, [sp]
0001044c: adrp      x8, #0xa0000
00010450: add       x8, x8, #0x100
00010454: stp       x10, x8, [sp, #0x10]
00010458: str       x19, [sp, #0x20]
0001045c: adrp      x0, #0xac000
00010460: ldr       x0, [x0, #0xa60] ; "o"
00010464: mov       x1, sp
00010468: b         #0x104a0
0001046c: adrp      x8, #0xac000
00010470: ldr       x8, [x8, #0xa38] ; "j"
00010474: mov       w9, #-0x3e000000
00010478: adrp      x10, #0x10000
0001047c: add       x10, x10, #0x4d0
00010480: stp       x8, x9, [sp, #0x28]
00010484: adrp      x8, #0xa0000
00010488: add       x8, x8, #0x100
0001048c: stp       x10, x8, [sp, #0x38]
00010490: str       x19, [sp, #0x48]
00010494: adrp      x0, #0xac000
00010498: ldr       x0, [x0, #0xa60] ; "o"
0001049c: add       x1, sp, #0x28
000104a0: bl        #0x85b60 ; ->_dispatch_async
000104a4: ldp       x29, x30, [sp, #0x70]
000104a8: ldp       x20, x19, [sp, #0x60]
000104ac: ldp       x22, x21, [sp, #0x50]
000104b0: add       sp, sp, #0x80
000104b4: ret       
000104b8: mov       x0, x19
000104bc: ldp       x29, x30, [sp, #0x70]
000104c0: ldp       x20, x19, [sp, #0x60]
000104c4: ldp       x22, x21, [sp, #0x50]
000104c8: add       sp, sp, #0x80
000104cc: b         #0x88fe0 ; ->objc_msgSend$startPeriodicCheck

; ===== FUNCTION 0x104e0 size=0xa4 -[SecurityGuard startPeriodicCheck] =====
000104e0: stp       x20, x19, [sp, #-0x20]!
000104e4: stp       x29, x30, [sp, #0x10]
000104e8: add       x29, sp, #0x10
000104ec: mov       x19, x0
000104f0: ldr       x0, [x0, #0x10]
000104f4: cbz       x0, #0x10508
000104f8: bl        #0x87b00 ; ->objc_msgSend$invalidate
000104fc: ldr       x0, [x19, #0x10]
00010500: str       xzr, [x19, #0x10]
00010504: bl        #0x85d1c ; ->_objc_release
00010508: adrp      x8, #0xb1000
0001050c: ldr       x3, [x8, #0x258] ; ">k	"
00010510: fmov      d0, #3.00000000
00010514: mov       x2, x19
00010518: mov       x4, #0
0001051c: mov       w5, #1
00010520: bl        #0x868e0 ; ->[_OBJC_CLASS_$_NSTimer scheduledTimerWithTimeInterval:target:selector:userInfo:repeats:]
00010524: mov       x29, x29
00010528: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001052c: ldr       x8, [x19, #0x10]
00010530: str       x0, [x19, #0x10]
00010534: mov       x0, x8
00010538: bl        #0x85d1c ; ->_objc_release
0001053c: bl        #0x866a0 ; ->[_OBJC_CLASS_$_NSRunLoop mainRunLoop]
00010540: mov       x29, x29
00010544: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010548: mov       x20, x0
0001054c: ldr       x2, [x19, #0x10]
00010550: adrp      x8, #0xac000
00010554: ldr       x8, [x8, #0xc58] ; GOT->_NSRunLoopCommonModes
00010558: ldr       x3, [x8]
0001055c: bl        #0x86f00 ; ->objc_msgSend$addTimer:forMode:
00010560: mov       x0, x20
00010564: ldp       x29, x30, [sp, #0x10]
00010568: ldp       x20, x19, [sp], #0x20
0001056c: b         #0x85d1c ; ->_objc_release
00010570: mov       x19, x0
00010574: mov       x0, x20
00010578: bl        #0x85d1c ; ->_objc_release
0001057c: mov       x0, x19
00010580: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x10584 size=0x90 -[SecurityGuard periodicCheck] =====
00010584: stp       x22, x21, [sp, #-0x30]!
00010588: stp       x20, x19, [sp, #0x10]
0001058c: stp       x29, x30, [sp, #0x20]
00010590: add       x29, sp, #0x20
00010594: mov       x19, x0
00010598: ldrb      w8, [x0, #8]
0001059c: cmp       w8, #1
000105a0: b.ne      #0x105c4
000105a4: ldr       x0, [x19, #0x10]
000105a8: bl        #0x87b00 ; ->objc_msgSend$invalidate
000105ac: ldr       x0, [x19, #0x10]
000105b0: str       xzr, [x19, #0x10]
000105b4: ldp       x29, x30, [sp, #0x20]
000105b8: ldp       x20, x19, [sp, #0x10]
000105bc: ldp       x22, x21, [sp], #0x30
000105c0: b         #0x85d1c ; ->_objc_release
000105c4: mov       x0, x19
000105c8: bl        #0x87b80 ; ->objc_msgSend$isFridaDetected
000105cc: mov       x21, x0
000105d0: mov       x0, x19
000105d4: bl        #0x87820 ; ->objc_msgSend$hasFridaEnvironment
000105d8: mov       x20, x0
000105dc: mov       x0, x19
000105e0: bl        #0x87b20 ; ->objc_msgSend$isDebugged
000105e4: tbnz      w21, #0, #0x105f0
000105e8: cbnz      w20, #0x105f0
000105ec: cbz       w0, #0x10604
000105f0: mov       x0, x19
000105f4: ldp       x29, x30, [sp, #0x20]
000105f8: ldp       x20, x19, [sp, #0x10]
000105fc: ldp       x22, x21, [sp], #0x30
00010600: b         #0x875e0 ; ->objc_msgSend$disableAndCrash
00010604: ldp       x29, x30, [sp, #0x20]
00010608: ldp       x20, x19, [sp, #0x10]
0001060c: ldp       x22, x21, [sp], #0x30
00010610: ret       

; ===== FUNCTION 0x10614 size=0x260 -[SecurityGuard getInjectedLibraries] =====
00010614: sub       sp, sp, #0x130
00010618: stp       x28, x27, [sp, #0xd0]
0001061c: stp       x26, x25, [sp, #0xe0]
00010620: stp       x24, x23, [sp, #0xf0]
00010624: stp       x22, x21, [sp, #0x100]
00010628: stp       x20, x19, [sp, #0x110]
0001062c: stp       x29, x30, [sp, #0x120]
00010630: add       x29, sp, #0x120
00010634: adrp      x8, #0xac000
00010638: ldr       x8, [x8, #0xa58] ; "n"
0001063c: ldr       x8, [x8]
00010640: stur      x8, [x29, #-0x60]
00010644: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
00010648: mov       x29, x29
0001064c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010650: mov       x19, x0
00010654: bl        #0x85ad0 ; ->__dyld_image_count
00010658: mov       x21, x0
0001065c: bl        #0x86680 ; ->[_OBJC_CLASS_$_NSBundle mainBundle]
00010660: mov       x29, x29
00010664: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010668: mov       x22, x0
0001066c: bl        #0x87680 ; ->objc_msgSend$executablePath
00010670: mov       x29, x29
00010674: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010678: mov       x20, x0
0001067c: mov       x0, x22
00010680: bl        #0x85d1c ; ->_objc_release
00010684: cmp       w21, #1
00010688: b.lt      #0x107c0
0001068c: mov       w22, #0
00010690: adrp      x24, #0xac000
00010694: add       x24, x24, #0x518 ; GOT->_OBJC_CLASS_$_NSConstantArray
00010698: b         #0x106b8
0001069c: mov       x0, x25
000106a0: bl        #0x85d1c ; ->_objc_release
000106a4: mov       x0, x23
000106a8: bl        #0x85d1c ; ->_objc_release
000106ac: add       w22, w22, #1
000106b0: cmp       w22, w21
000106b4: b.eq      #0x107c0
000106b8: mov       x0, x22
000106bc: bl        #0x85ac4 ; ->__dyld_get_image_name
000106c0: cbz       x0, #0x106ac
000106c4: mov       x2, x0
000106c8: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
000106cc: mov       x29, x29
000106d0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000106d4: mov       x23, x0
000106d8: bl        #0x87ca0 ; ->objc_msgSend$lastPathComponent
000106dc: mov       x29, x29
000106e0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000106e4: mov       x25, x0
000106e8: movi      v0.16b, #0
000106ec: stp       q0, q0, [sp, #0x20]
000106f0: stp       q0, q0, [sp]
000106f4: mov       x2, sp
000106f8: add       x3, sp, #0x40
000106fc: mov       x0, x24
00010700: mov       w4, #0x10
00010704: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00010708: mov       x26, x0
0001070c: cbz       x0, #0x10778
00010710: ldr       x8, [sp, #0x10]
00010714: ldr       x27, [x8]
00010718: mov       x28, #0
0001071c: ldr       x8, [sp, #0x10]
00010720: ldr       x8, [x8]
00010724: cmp       x8, x27
00010728: b.eq      #0x10734
0001072c: mov       x0, x24
00010730: bl        #0x85cc8 ; ->_objc_enumerationMutation
00010734: ldr       x8, [sp, #8]
00010738: ldr       x2, [x8, x28, lsl #3]
0001073c: mov       x0, x23
00010740: bl        #0x87840 ; ->objc_msgSend$hasPrefix:
00010744: tbnz      w0, #0, #0x10774
00010748: add       x28, x28, #1
0001074c: cmp       x26, x28
00010750: b.ne      #0x1071c
00010754: mov       x2, sp
00010758: add       x3, sp, #0x40
0001075c: mov       x0, x24
00010760: mov       w4, #0x10
00010764: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00010768: mov       x26, x0
0001076c: cbnz      x0, #0x10718
00010770: b         #0x10778
00010774: mov       w26, #1
00010778: mov       x0, x23
0001077c: mov       x2, x20
00010780: bl        #0x87b60 ; ->objc_msgSend$isEqualToString:
00010784: cmp       w26, w0
00010788: b.ne      #0x1069c
0001078c: eor       w8, w26, #1
00010790: eor       w9, w0, #1
00010794: orr       w8, w8, w9
00010798: eor       w8, w8, #1
0001079c: tbnz      w8, #0, #0x1069c
000107a0: mov       x0, x19
000107a4: mov       x2, x25
000107a8: bl        #0x872c0 ; ->objc_msgSend$containsObject:
000107ac: tbnz      w0, #0, #0x1069c
000107b0: mov       x0, x19
000107b4: mov       x2, x25
000107b8: bl        #0x86e60 ; ->objc_msgSend$addObject:
000107bc: b         #0x1069c
000107c0: mov       x0, x20
000107c4: bl        #0x85d1c ; ->_objc_release
000107c8: ldur      x8, [x29, #-0x60]
000107cc: adrp      x9, #0xac000
000107d0: ldr       x9, [x9, #0xa58] ; "n"
000107d4: ldr       x9, [x9]
000107d8: cmp       x9, x8
000107dc: b.ne      #0x10804
000107e0: mov       x0, x19
000107e4: ldp       x29, x30, [sp, #0x120]
000107e8: ldp       x20, x19, [sp, #0x110]
000107ec: ldp       x22, x21, [sp, #0x100]
000107f0: ldp       x24, x23, [sp, #0xf0]
000107f4: ldp       x26, x25, [sp, #0xe0]
000107f8: ldp       x28, x27, [sp, #0xd0]
000107fc: add       sp, sp, #0x130
00010800: b         #0x85ca4 ; ->_objc_autoreleaseReturnValue
00010804: bl        #0x85aac ; ->___stack_chk_fail
00010808: mov       x21, x0
0001080c: mov       x0, x22
00010810: b         #0x10860
00010814: mov       x21, x0
00010818: b         #0x10864
0001081c: mov       x21, x0
00010820: b         #0x10864
00010824: b         #0x10848
00010828: mov       x21, x0
0001082c: b         #0x1085c
00010830: mov       x21, x0
00010834: b         #0x10854
00010838: b         #0x10848
0001083c: mov       x21, x0
00010840: b         #0x1085c
00010844: b         #0x10848
00010848: mov       x21, x0
0001084c: mov       x0, x25
00010850: bl        #0x85d1c ; ->_objc_release
00010854: mov       x0, x23
00010858: bl        #0x85d1c ; ->_objc_release
0001085c: mov       x0, x20
00010860: bl        #0x85d1c ; ->_objc_release
00010864: mov       x0, x19
00010868: bl        #0x85d1c ; ->_objc_release
0001086c: mov       x0, x21
00010870: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x10874 size=0x25c -[SecurityGuard isSuspiciousLibrary:] =====
00010874: sub       sp, sp, #0x1f0
00010878: stp       x28, x27, [sp, #0x190]
0001087c: stp       x26, x25, [sp, #0x1a0]
00010880: stp       x24, x23, [sp, #0x1b0]
00010884: stp       x22, x21, [sp, #0x1c0]
00010888: stp       x20, x19, [sp, #0x1d0]
0001088c: stp       x29, x30, [sp, #0x1e0]
00010890: add       x29, sp, #0x1e0
00010894: mov       x19, x2
00010898: adrp      x8, #0xac000
0001089c: ldr       x8, [x8, #0xa58] ; "n"
000108a0: ldr       x8, [x8]
000108a4: stur      x8, [x29, #-0x58]
000108a8: mov       x0, x2
000108ac: bl        #0x85d28 ; ->_objc_retain
000108b0: mov       x0, x19
000108b4: bl        #0x87ce0 ; ->objc_msgSend$length
000108b8: cbz       x0, #0x10a28
000108bc: mov       x0, x19
000108c0: bl        #0x87e20 ; ->objc_msgSend$lowercaseString
000108c4: mov       x29, x29
000108c8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000108cc: mov       x20, x0
000108d0: movi      v0.16b, #0
000108d4: stp       q0, q0, [sp, #0x60]
000108d8: stp       q0, q0, [sp, #0x40]
000108dc: adrp      x0, #0xac000
000108e0: add       x0, x0, #0x548 ; GOT->_OBJC_CLASS_$_NSConstantArray
000108e4: add       x2, sp, #0x40
000108e8: sub       x3, x29, #0xd8
000108ec: mov       w4, #0x10
000108f0: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
000108f4: mov       x22, x0
000108f8: cbz       x0, #0x10984
000108fc: ldr       x8, [sp, #0x50]
00010900: ldr       x25, [x8]
00010904: adrp      x21, #0xac000
00010908: add       x21, x21, #0x548 ; GOT->_OBJC_CLASS_$_NSConstantArray
0001090c: mov       x26, #0
00010910: ldr       x8, [sp, #0x50]
00010914: ldr       x8, [x8]
00010918: cmp       x8, x25
0001091c: b.eq      #0x10928
00010920: mov       x0, x21
00010924: bl        #0x85cc8 ; ->_objc_enumerationMutation
00010928: ldr       x8, [sp, #0x48]
0001092c: ldr       x0, [x8, x26, lsl #3]
00010930: bl        #0x87e20 ; ->objc_msgSend$lowercaseString
00010934: mov       x29, x29
00010938: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001093c: mov       x23, x0
00010940: mov       x0, x20
00010944: mov       x2, x23
00010948: bl        #0x872e0 ; ->objc_msgSend$containsString:
0001094c: mov       x24, x0
00010950: mov       x0, x23
00010954: bl        #0x85d1c ; ->_objc_release
00010958: tbnz      w24, #0, #0x10a20
0001095c: add       x26, x26, #1
00010960: cmp       x22, x26
00010964: b.ne      #0x10910
00010968: add       x2, sp, #0x40
0001096c: sub       x3, x29, #0xd8
00010970: mov       x0, x21
00010974: mov       w4, #0x10
00010978: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
0001097c: mov       x22, x0
00010980: cbnz      x0, #0x1090c
00010984: movi      v0.16b, #0
00010988: stp       q0, q0, [sp, #0x20]
0001098c: stp       q0, q0, [sp]
00010990: adrp      x0, #0xac000
00010994: add       x0, x0, #0x530 ; GOT->_OBJC_CLASS_$_NSConstantArray
00010998: mov       x2, sp
0001099c: add       x3, sp, #0x88
000109a0: mov       w4, #0x10
000109a4: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
000109a8: mov       x22, x0
000109ac: cbz       x0, #0x10a20
000109b0: ldr       x8, [sp, #0x10]
000109b4: ldr       x24, [x8]
000109b8: adrp      x21, #0xac000
000109bc: add       x21, x21, #0x530 ; GOT->_OBJC_CLASS_$_NSConstantArray
000109c0: mov       x23, #0
000109c4: ldr       x8, [sp, #0x10]
000109c8: ldr       x8, [x8]
000109cc: cmp       x8, x24
000109d0: b.eq      #0x109dc
000109d4: mov       x0, x21
000109d8: bl        #0x85cc8 ; ->_objc_enumerationMutation
000109dc: ldr       x8, [sp, #8]
000109e0: ldr       x2, [x8, x23, lsl #3]
000109e4: mov       x0, x20
000109e8: bl        #0x872e0 ; ->objc_msgSend$containsString:
000109ec: tbnz      w0, #0, #0x10a30
000109f0: add       x23, x23, #1
000109f4: cmp       x22, x23
000109f8: b.ne      #0x109c4
000109fc: mov       x2, sp
00010a00: add       x3, sp, #0x88
00010a04: mov       x0, x21
00010a08: mov       w4, #0x10
00010a0c: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00010a10: mov       x22, x0
00010a14: mov       w23, #0
00010a18: cbnz      x0, #0x109c0
00010a1c: b         #0x10a34
00010a20: mov       w23, #0
00010a24: b         #0x10a34
00010a28: mov       w23, #0
00010a2c: b         #0x10a3c
00010a30: mov       w23, #1
00010a34: mov       x0, x20
00010a38: bl        #0x85d1c ; ->_objc_release
00010a3c: mov       x0, x19
00010a40: bl        #0x85d1c ; ->_objc_release
00010a44: ldur      x8, [x29, #-0x58]
00010a48: adrp      x9, #0xac000
00010a4c: ldr       x9, [x9, #0xa58] ; "n"
00010a50: ldr       x9, [x9]
00010a54: cmp       x9, x8
00010a58: b.ne      #0x10a80
00010a5c: mov       x0, x23
00010a60: ldp       x29, x30, [sp, #0x1e0]
00010a64: ldp       x20, x19, [sp, #0x1d0]
00010a68: ldp       x22, x21, [sp, #0x1c0]
00010a6c: ldp       x24, x23, [sp, #0x1b0]
00010a70: ldp       x26, x25, [sp, #0x1a0]
00010a74: ldp       x28, x27, [sp, #0x190]
00010a78: add       sp, sp, #0x1f0
00010a7c: ret       
00010a80: bl        #0x85aac ; ->___stack_chk_fail
00010a84: b         #0x10ab4
00010a88: b         #0x10ab4
00010a8c: b         #0x10ab4
00010a90: b         #0x10ab4
00010a94: b         #0x10a98
00010a98: mov       x21, x0
00010a9c: b         #0x10ac0
00010aa0: b         #0x10ab4
00010aa4: mov       x21, x0
00010aa8: mov       x0, x23
00010aac: bl        #0x85d1c ; ->_objc_release
00010ab0: b         #0x10ab8
00010ab4: mov       x21, x0
00010ab8: mov       x0, x20
00010abc: bl        #0x85d1c ; ->_objc_release
00010ac0: mov       x0, x19
00010ac4: bl        #0x85d1c ; ->_objc_release
00010ac8: mov       x0, x21
00010acc: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x10ad0 size=0x224 -[SecurityGuard performOneTimeSecurityCheck] =====
00010ad0: sub       sp, sp, #0x120
00010ad4: stp       x26, x25, [sp, #0xd0]
00010ad8: stp       x24, x23, [sp, #0xe0]
00010adc: stp       x22, x21, [sp, #0xf0]
00010ae0: stp       x20, x19, [sp, #0x100]
00010ae4: stp       x29, x30, [sp, #0x110]
00010ae8: add       x29, sp, #0x110
00010aec: adrp      x8, #0xac000
00010af0: ldr       x8, [x8, #0xa58] ; "n"
00010af4: ldr       x8, [x8]
00010af8: stur      x8, [x29, #-0x48]
00010afc: ldrb      w8, [x0, #9]
00010b00: tbnz      w8, #0, #0x10c90
00010b04: mov       x19, x0
00010b08: bl        #0x86a00
00010b0c: mov       x29, x29
00010b10: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010b14: mov       x20, x0
00010b18: bl        #0x87be0 ; ->objc_msgSend$isLicenseValid
00010b1c: mov       x21, x0
00010b20: mov       x0, x20
00010b24: bl        #0x85d1c ; ->_objc_release
00010b28: tbz       w21, #0, #0x10c90
00010b2c: mov       w8, #1
00010b30: strb      w8, [x19, #9]
00010b34: mov       x0, x19
00010b38: bl        #0x87b80 ; ->objc_msgSend$isFridaDetected
00010b3c: tbnz      w0, #0, #0x10b4c
00010b40: mov       x0, x19
00010b44: bl        #0x87820 ; ->objc_msgSend$hasFridaEnvironment
00010b48: cbz       w0, #0x10b98
00010b4c: adrp      x2, #0xa7000
00010b50: add       x2, x2, #0xf78 ; @" frida"
00010b54: mov       x0, x19
00010b58: mov       x3, x2
00010b5c: bl        #0x88320 ; ->objc_msgSend$reportSecurityEventOnce:libraryName:
00010b60: ldur      x8, [x29, #-0x48]
00010b64: adrp      x9, #0xac000
00010b68: ldr       x9, [x9, #0xa58] ; "n"
00010b6c: ldr       x9, [x9]
00010b70: cmp       x9, x8
00010b74: b.ne      #0x10cc4
00010b78: mov       x0, x19
00010b7c: ldp       x29, x30, [sp, #0x110]
00010b80: ldp       x20, x19, [sp, #0x100]
00010b84: ldp       x22, x21, [sp, #0xf0]
00010b88: ldp       x24, x23, [sp, #0xe0]
00010b8c: ldp       x26, x25, [sp, #0xd0]
00010b90: add       sp, sp, #0x120
00010b94: b         #0x875e0 ; ->objc_msgSend$disableAndCrash
00010b98: mov       x0, x19
00010b9c: bl        #0x87b20 ; ->objc_msgSend$isDebugged
00010ba0: cbz       w0, #0x10bb8
00010ba4: adrp      x2, #0xa8000
00010ba8: add       x2, x2, #0x558 ; @" debugger"
00010bac: mov       x0, x19
00010bb0: mov       x3, #0
00010bb4: b         #0x10b5c
00010bb8: mov       x0, x19
00010bbc: bl        #0x877c0 ; ->objc_msgSend$getInjectedLibraries
00010bc0: mov       x29, x29
00010bc4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010bc8: mov       x20, x0
00010bcc: movi      v0.16b, #0
00010bd0: stp       q0, q0, [sp]
00010bd4: stp       q0, q0, [sp, #0x20]
00010bd8: bl        #0x85d28 ; ->_objc_retain
00010bdc: mov       x2, sp
00010be0: add       x3, sp, #0x48
00010be4: mov       w4, #0x10
00010be8: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00010bec: mov       x22, x0
00010bf0: cbz       x0, #0x10c80
00010bf4: ldr       x8, [sp, #0x10]
00010bf8: ldr       x24, [x8]
00010bfc: adrp      x21, #0xa8000
00010c00: add       x21, x21, #0x578 ; @" suspicious_library"
00010c04: mov       x25, #0
00010c08: b         #0x10c20
00010c0c: and       x8, x25, #1
00010c10: eor       x9, x25, #1
00010c14: add       x25, x9, x8, lsl #1
00010c18: cmp       x25, x22
00010c1c: b.eq      #0x10c64
00010c20: ldr       x8, [sp, #0x10]
00010c24: ldr       x8, [x8]
00010c28: cmp       x8, x24
00010c2c: b.eq      #0x10c38
00010c30: mov       x0, x20
00010c34: bl        #0x85cc8 ; ->_objc_enumerationMutation
00010c38: ldr       x8, [sp, #8]
00010c3c: ldr       x23, [x8, x25, lsl #3]
00010c40: mov       x0, x19
00010c44: mov       x2, x23
00010c48: bl        #0x87c40 ; ->objc_msgSend$isSuspiciousLibrary:
00010c4c: cbz       w0, #0x10c0c
00010c50: mov       x0, x19
00010c54: mov       x2, x21
00010c58: mov       x3, x23
00010c5c: bl        #0x88320 ; ->objc_msgSend$reportSecurityEventOnce:libraryName:
00010c60: b         #0x10c0c
00010c64: mov       x2, sp
00010c68: add       x3, sp, #0x48
00010c6c: mov       x0, x20
00010c70: mov       w4, #0x10
00010c74: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00010c78: mov       x22, x0
00010c7c: cbnz      x0, #0x10c04
00010c80: mov       x0, x20
00010c84: bl        #0x85d1c ; ->_objc_release
00010c88: mov       x0, x20
00010c8c: bl        #0x85d1c ; ->_objc_release
00010c90: ldur      x8, [x29, #-0x48]
00010c94: adrp      x9, #0xac000
00010c98: ldr       x9, [x9, #0xa58] ; "n"
00010c9c: ldr       x9, [x9]
00010ca0: cmp       x9, x8
00010ca4: b.ne      #0x10cc4
00010ca8: ldp       x29, x30, [sp, #0x110]
00010cac: ldp       x20, x19, [sp, #0x100]
00010cb0: ldp       x22, x21, [sp, #0xf0]
00010cb4: ldp       x24, x23, [sp, #0xe0]
00010cb8: ldp       x26, x25, [sp, #0xd0]
00010cbc: add       sp, sp, #0x120
00010cc0: ret       
00010cc4: bl        #0x85aac ; ->___stack_chk_fail
00010cc8: b         #0x10cd8
00010ccc: mov       x19, x0
00010cd0: b         #0x10ce4
00010cd4: b         #0x10cd8
00010cd8: mov       x19, x0
00010cdc: mov       x0, x20
00010ce0: bl        #0x85d1c ; ->_objc_release
00010ce4: mov       x0, x20
00010ce8: bl        #0x85d1c ; ->_objc_release
00010cec: mov       x0, x19
00010cf0: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x10cf4 size=0x7c8 -[SecurityGuard reportSecurityEventOnce:libraryName:] =====
00010cf4: sub       sp, sp, #0xc0
00010cf8: stp       x28, x27, [sp, #0x60]
00010cfc: stp       x26, x25, [sp, #0x70]
00010d00: stp       x24, x23, [sp, #0x80]
00010d04: stp       x22, x21, [sp, #0x90]
00010d08: stp       x20, x19, [sp, #0xa0]
00010d0c: stp       x29, x30, [sp, #0xb0]
00010d10: add       x29, sp, #0xb0
00010d14: mov       x20, x3
00010d18: mov       x19, x2
00010d1c: mov       x27, x0
00010d20: adrp      x8, #0xac000
00010d24: ldr       x8, [x8, #0xa58] ; "n"
00010d28: ldr       x8, [x8]
00010d2c: str       x8, [sp, #0x58]
00010d30: mov       x0, x2
00010d34: bl        #0x85d28 ; ->_objc_retain
00010d38: mov       x0, x20
00010d3c: bl        #0x85d28 ; ->_objc_retain
00010d40: adrp      x8, #0x2d0000
00010d44: ldr       x8, [x8, #0x680]
00010d48: cmn       x8, #1
00010d4c: b.ne      #0x10d74
00010d50: cbz       x20, #0x10d8c
00010d54: stp       x19, x20, [sp]
00010d58: adrp      x2, #0xa8000
00010d5c: add       x2, x2, #0x598 ; @" %@_%@"
00010d60: bl        #0x86b20 ; ->[_OBJC_CLASS_$_NSString stringWithFormat:]
00010d64: mov       x29, x29
00010d68: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010d6c: mov       x24, x0
00010d70: b         #0x10d98
00010d74: adrp      x0, #0x2d0000
00010d78: add       x0, x0, #0x680
00010d7c: adrp      x1, #0xa0000
00010d80: add       x1, x1, #0x400 ; GOT->__NSConcreteGlobalBlock
00010d84: bl        #0x85b78 ; ->_dispatch_once
00010d88: cbnz      x20, #0x10d54
00010d8c: mov       x0, x19
00010d90: bl        #0x85d28 ; ->_objc_retain
00010d94: mov       x24, x19
00010d98: adrp      x21, #0x2d0000
00010d9c: ldr       x22, [x21, #0x678]
00010da0: mov       x0, x22
00010da4: bl        #0x85d28 ; ->_objc_retain
00010da8: bl        #0x85d94 ; ->_objc_sync_enter
00010dac: ldr       x0, [x21, #0x678]
00010db0: mov       x2, x24
00010db4: bl        #0x872c0 ; ->objc_msgSend$containsObject:
00010db8: tbz       w0, #0, #0x10dd0
00010dbc: mov       x0, x22
00010dc0: bl        #0x85da0 ; ->_objc_sync_exit
00010dc4: mov       x0, x22
00010dc8: bl        #0x85d1c ; ->_objc_release
00010dcc: b         #0x112f8
00010dd0: ldr       x0, [x21, #0x678]
00010dd4: mov       x2, x24
00010dd8: bl        #0x86e60 ; ->objc_msgSend$addObject:
00010ddc: mov       x0, x22
00010de0: bl        #0x85da0 ; ->_objc_sync_exit
00010de4: mov       x0, x22
00010de8: bl        #0x85d1c ; ->_objc_release
00010dec: str       x24, [sp, #0x18]
00010df0: bl        #0x86a20
00010df4: mov       x29, x29
00010df8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010dfc: str       x0, [sp, #0x10]
00010e00: bl        #0x87800 ; ->objc_msgSend$getRiderInfo
00010e04: mov       x29, x29
00010e08: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010e0c: mov       x23, x0
00010e10: bl        #0x86a00
00010e14: mov       x29, x29
00010e18: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010e1c: mov       x22, x0
00010e20: bl        #0x87d40 ; ->objc_msgSend$loadFromCache
00010e24: mov       x29, x29
00010e28: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010e2c: adrp      x26, #0xa7000
00010e30: add       x26, x26, #0x4b8 ; GOT->___CFConstantStringClassReference
00010e34: cmp       x0, #0
00010e38: csel      x8, x26, x0, eq
00010e3c: mov       x24, x0
00010e40: str       x8, [sp, #0x20]
00010e44: mov       x0, x8
00010e48: bl        #0x85d28 ; ->_objc_retain
00010e4c: mov       x0, x24
00010e50: bl        #0x85d1c ; ->_objc_release
00010e54: mov       x0, x22
00010e58: bl        #0x85d1c ; ->_objc_release
00010e5c: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
00010e60: mov       x29, x29
00010e64: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010e68: mov       x25, x0
00010e6c: adrp      x3, #0xa8000
00010e70: add       x3, x3, #0x5b8 ; @" eventType"
00010e74: mov       x2, x19
00010e78: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00010e7c: cmp       x20, #0
00010e80: csel      x2, x26, x20, eq
00010e84: adrp      x3, #0xa8000
00010e88: add       x3, x3, #0x5d8 ; @" libraryName"
00010e8c: mov       x0, x25
00010e90: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00010e94: adrp      x2, #0xa7000
00010e98: add       x2, x2, #0x498 ; @" riderId"
00010e9c: mov       x0, x23
00010ea0: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00010ea4: mov       x29, x29
00010ea8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010eac: mov       x22, x0
00010eb0: cmp       x0, #0
00010eb4: csel      x2, x26, x0, eq
00010eb8: adrp      x3, #0xa7000
00010ebc: add       x3, x3, #0x498 ; @" riderId"
00010ec0: mov       x0, x25
00010ec4: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00010ec8: mov       x0, x22
00010ecc: bl        #0x85d1c ; ->_objc_release
00010ed0: adrp      x2, #0xa7000
00010ed4: add       x2, x2, #0x4f8 ; @" riderName"
00010ed8: mov       x0, x23
00010edc: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00010ee0: mov       x29, x29
00010ee4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010ee8: mov       x22, x0
00010eec: cmp       x0, #0
00010ef0: csel      x2, x26, x0, eq
00010ef4: adrp      x3, #0xa7000
00010ef8: add       x3, x3, #0x4f8 ; @" riderName"
00010efc: mov       x0, x25
00010f00: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00010f04: mov       x0, x22
00010f08: bl        #0x85d1c ; ->_objc_release
00010f0c: adrp      x2, #0xa7000
00010f10: add       x2, x2, #0x518 ; @" phone"
00010f14: mov       x0, x23
00010f18: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00010f1c: mov       x29, x29
00010f20: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010f24: mov       x22, x0
00010f28: cmp       x0, #0
00010f2c: csel      x2, x26, x0, eq
00010f30: adrp      x3, #0xa7000
00010f34: add       x3, x3, #0x518 ; @" phone"
00010f38: mov       x0, x25
00010f3c: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00010f40: mov       x0, x22
00010f44: bl        #0x85d1c ; ->_objc_release
00010f48: adrp      x2, #0xa7000
00010f4c: add       x2, x2, #0x4d8 ; @" city"
00010f50: mov       x0, x23
00010f54: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00010f58: mov       x29, x29
00010f5c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010f60: mov       x22, x0
00010f64: cmp       x0, #0
00010f68: csel      x2, x26, x0, eq
00010f6c: adrp      x3, #0xa7000
00010f70: add       x3, x3, #0x4d8 ; @" city"
00010f74: mov       x0, x25
00010f78: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00010f7c: mov       x0, x22
00010f80: bl        #0x85d1c ; ->_objc_release
00010f84: adrp      x2, #0xa8000
00010f88: add       x2, x2, #0x5f8 ; @" workBenchName"
00010f8c: mov       x0, x23
00010f90: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00010f94: mov       x29, x29
00010f98: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010f9c: mov       x22, x0
00010fa0: cmp       x0, #0
00010fa4: csel      x2, x26, x0, eq
00010fa8: adrp      x3, #0xa8000
00010fac: add       x3, x3, #0x5f8 ; @" workBenchName"
00010fb0: mov       x0, x25
00010fb4: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00010fb8: mov       x0, x22
00010fbc: bl        #0x85d1c ; ->_objc_release
00010fc0: adrp      x3, #0xa7000
00010fc4: add       x3, x3, #0x658 ; @" licenseKey"
00010fc8: mov       x0, x25
00010fcc: ldr       x2, [sp, #0x20]
00010fd0: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00010fd4: bl        #0x86440 ; ->[_OBJC_CLASS_$_UIDevice currentDevice]
00010fd8: mov       x29, x29
00010fdc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010fe0: mov       x26, x0
00010fe4: mov       x0, x27
00010fe8: bl        #0x875c0 ; ->objc_msgSend$deviceModel
00010fec: mov       x29, x29
00010ff0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00010ff4: mov       x22, x0
00010ff8: adrp      x3, #0xa8000
00010ffc: add       x3, x3, #0x618 ; @" deviceModel"
00011000: mov       x0, x25
00011004: mov       x2, x22
00011008: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001100c: mov       x0, x22
00011010: bl        #0x85d1c ; ->_objc_release
00011014: mov       x0, x26
00011018: bl        #0x891a0 ; ->objc_msgSend$systemName
0001101c: mov       x29, x29
00011020: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011024: mov       x22, x0
00011028: mov       x0, x26
0001102c: bl        #0x891c0 ; ->objc_msgSend$systemVersion
00011030: mov       x29, x29
00011034: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011038: mov       x27, x0
0001103c: stp       x22, x0, [sp]
00011040: adrp      x2, #0xa8000
00011044: add       x2, x2, #0x638 ; @" %@ %@"
00011048: bl        #0x86b20 ; ->[_OBJC_CLASS_$_NSString stringWithFormat:]
0001104c: mov       x29, x29
00011050: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011054: mov       x24, x0
00011058: adrp      x3, #0xa8000
0001105c: add       x3, x3, #0x658 ; @" systemVersion"
00011060: mov       x0, x25
00011064: mov       x2, x24
00011068: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001106c: mov       x0, x24
00011070: bl        #0x85d1c ; ->_objc_release
00011074: mov       x0, x27
00011078: bl        #0x85d1c ; ->_objc_release
0001107c: mov       x0, x22
00011080: bl        #0x85d1c ; ->_objc_release
00011084: adrp      x8, #0x92000
00011088: add       x8, x8, #0xab0
0001108c: ldr       x27, [x8]
00011090: str       x27, [sp, #0x48]
00011094: mov       w8, #0x218f
00011098: movk      w8, #0x4b43, lsl #16
0001109c: stur      w8, [sp, #0x4f]
000110a0: add       x0, sp, #0x48
000110a4: mov       w1, #0xb
000110a8: mov       w2, #0x67ba
000110ac: bl        #0x83820
000110b0: adrp      x8, #0x92000
000110b4: add       x9, x8, #0xb52
000110b8: adrp      x8, #0x92000
000110bc: ldr       q0, [x8, #0x900]
000110c0: stur      q0, [sp, #0x38]
000110c4: adrp      x21, #0x5b000
000110c8: add       x21, x21, #0x5a0
000110cc: stp       x21, x9, [sp, #0x28]
000110d0: add       x0, sp, #0x48
000110d4: add       x2, sp, #0x30
000110d8: add       x4, sp, #0x28
000110dc: mov       w1, #0xb
000110e0: mov       w3, #3
000110e4: mov       w5, #1
000110e8: bl        #0x8387c
000110ec: mov       x22, x0
000110f0: adrp      x28, #0xa7000
000110f4: add       x28, x28, #0x4b8 ; GOT->___CFConstantStringClassReference
000110f8: cbz       x0, #0x11130
000110fc: mov       x2, x22
00011100: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
00011104: mov       x29, x29
00011108: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001110c: cmp       x0, #0
00011110: csel      x28, x28, x0, eq
00011114: mov       x24, x0
00011118: mov       x0, x28
0001111c: bl        #0x85d28 ; ->_objc_retain
00011120: mov       x0, x24
00011124: bl        #0x85d1c ; ->_objc_release
00011128: mov       x0, x22
0001112c: bl        #0x85ba8 ; ->_free
00011130: str       x27, [sp, #0x48]
00011134: mov       w8, #0x218f
00011138: movk      w8, #0x4b43, lsl #16
0001113c: stur      w8, [sp, #0x4f]
00011140: add       x0, sp, #0x48
00011144: mov       w1, #0xb
00011148: mov       w2, #0x67ba
0001114c: bl        #0x83820
00011150: adrp      x8, #0x92000
00011154: add       x8, x8, #0xbd3
00011158: stp       x21, x8, [sp, #0x28]
0001115c: adrp      x8, #0x92000
00011160: ldr       q0, [x8, #0x910]
00011164: stur      q0, [sp, #0x38]
00011168: add       x0, sp, #0x48
0001116c: add       x2, sp, #0x30
00011170: add       x4, sp, #0x28
00011174: mov       w1, #0xb
00011178: mov       w3, #3
0001117c: mov       w5, #1
00011180: bl        #0x8387c
00011184: mov       x27, x0
00011188: adrp      x22, #0xa7000
0001118c: add       x22, x22, #0x4b8 ; GOT->___CFConstantStringClassReference
00011190: cbz       x0, #0x111c8
00011194: mov       x2, x27
00011198: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
0001119c: mov       x29, x29
000111a0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000111a4: cmp       x0, #0
000111a8: csel      x22, x22, x0, eq
000111ac: mov       x24, x0
000111b0: mov       x0, x22
000111b4: bl        #0x85d28 ; ->_objc_retain
000111b8: mov       x0, x24
000111bc: bl        #0x85d1c ; ->_objc_release
000111c0: mov       x0, x27
000111c4: bl        #0x85ba8 ; ->_free
000111c8: stp       x28, x22, [sp]
000111cc: adrp      x2, #0xa7000
000111d0: add       x2, x2, #0x7f8 ; @" %@%@"
000111d4: bl        #0x86b20 ; ->[_OBJC_CLASS_$_NSString stringWithFormat:]
000111d8: mov       x29, x29
000111dc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000111e0: mov       x24, x0
000111e4: mov       x2, x0
000111e8: bl        #0x85f00 ; ->[_OBJC_CLASS_$_NSURL URLWithString:]
000111ec: mov       x29, x29
000111f0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000111f4: mov       x27, x0
000111f8: mov       x0, x24
000111fc: bl        #0x85d1c ; ->_objc_release
00011200: mov       x0, x22
00011204: bl        #0x85d1c ; ->_objc_release
00011208: mov       x0, x28
0001120c: bl        #0x85d1c ; ->_objc_release
00011210: mov       x2, x27
00011214: bl        #0x868a0 ; ->[_OBJC_CLASS_$_NSMutableURLRequest requestWithURL:]
00011218: mov       x29, x29
0001121c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011220: mov       x28, x0
00011224: adrp      x2, #0xa7000
00011228: add       x2, x2, #0x818 ; @" POST"
0001122c: bl        #0x887a0 ; ->objc_msgSend$setHTTPMethod:
00011230: adrp      x2, #0xa7000
00011234: add       x2, x2, #0x838 ; @" application/json"
00011238: adrp      x3, #0xa7000
0001123c: add       x3, x3, #0x858 ; @" Content-Type"
00011240: mov       x0, x28
00011244: bl        #0x88ea0 ; ->objc_msgSend$setValue:forHTTPHeaderField:
00011248: mov       x2, x25
0001124c: mov       x3, #0
00011250: mov       x4, #0
00011254: bl        #0x86500 ; ->[_OBJC_CLASS_$_NSJSONSerialization dataWithJSONObject:options:error:]
00011258: mov       x29, x29
0001125c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011260: mov       x22, x0
00011264: mov       x0, x28
00011268: mov       x2, x22
0001126c: bl        #0x88780 ; ->objc_msgSend$setHTTPBody:
00011270: mov       x0, x22
00011274: bl        #0x85d1c ; ->_objc_release
00011278: bl        #0x86a40 ; ->[_OBJC_CLASS_$_NSURLSession sharedSession]
0001127c: mov       x29, x29
00011280: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011284: mov       x22, x0
00011288: adrp      x3, #0xa0000
0001128c: add       x3, x3, #0x440 ; GOT->__NSConcreteGlobalBlock
00011290: mov       x2, x28
00011294: bl        #0x87460 ; ->objc_msgSend$dataTaskWithRequest:completionHandler:
00011298: mov       x29, x29
0001129c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000112a0: mov       x24, x0
000112a4: mov       x0, x22
000112a8: bl        #0x85d1c ; ->_objc_release
000112ac: mov       x0, x24
000112b0: bl        #0x88360 ; ->objc_msgSend$resume
000112b4: mov       x0, x24
000112b8: bl        #0x85d1c ; ->_objc_release
000112bc: mov       x0, x28
000112c0: bl        #0x85d1c ; ->_objc_release
000112c4: mov       x0, x27
000112c8: bl        #0x85d1c ; ->_objc_release
000112cc: mov       x0, x26
000112d0: bl        #0x85d1c ; ->_objc_release
000112d4: mov       x0, x25
000112d8: bl        #0x85d1c ; ->_objc_release
000112dc: ldr       x0, [sp, #0x20]
000112e0: bl        #0x85d1c ; ->_objc_release
000112e4: mov       x0, x23
000112e8: bl        #0x85d1c ; ->_objc_release
000112ec: ldr       x0, [sp, #0x10]
000112f0: bl        #0x85d1c ; ->_objc_release
000112f4: ldr       x24, [sp, #0x18]
000112f8: mov       x0, x24
000112fc: bl        #0x85d1c ; ->_objc_release
00011300: mov       x0, x20
00011304: bl        #0x85d1c ; ->_objc_release
00011308: mov       x0, x19
0001130c: bl        #0x85d1c ; ->_objc_release
00011310: ldr       x8, [sp, #0x58]
00011314: adrp      x9, #0xac000
00011318: ldr       x9, [x9, #0xa58] ; "n"
0001131c: ldr       x9, [x9]
00011320: cmp       x9, x8
00011324: b.ne      #0x11348
00011328: ldp       x29, x30, [sp, #0xb0]
0001132c: ldp       x20, x19, [sp, #0xa0]
00011330: ldp       x22, x21, [sp, #0x90]
00011334: ldp       x24, x23, [sp, #0x80]
00011338: ldp       x26, x25, [sp, #0x70]
0001133c: ldp       x28, x27, [sp, #0x60]
00011340: add       sp, sp, #0xc0
00011344: ret       
00011348: bl        #0x85aac ; ->___stack_chk_fail
0001134c: mov       x21, x0
00011350: mov       x0, x24
00011354: b         #0x11368
00011358: b         #0x11360
0001135c: b         #0x11440
00011360: mov       x21, x0
00011364: mov       x0, x22
00011368: bl        #0x85d1c ; ->_objc_release
0001136c: b         #0x11444
00011370: mov       x21, x0
00011374: b         #0x1144c
00011378: mov       x21, x0
0001137c: mov       x0, x24
00011380: bl        #0x85d1c ; ->_objc_release
00011384: b         #0x1138c
00011388: mov       x21, x0
0001138c: mov       x0, x22
00011390: bl        #0x85d1c ; ->_objc_release
00011394: mov       x0, x28
00011398: b         #0x11450
0001139c: mov       x21, x0
000113a0: mov       x0, x24
000113a4: bl        #0x85d1c ; ->_objc_release
000113a8: b         #0x113b0
000113ac: mov       x21, x0
000113b0: mov       x0, x27
000113b4: bl        #0x85d1c ; ->_objc_release
000113b8: mov       x0, x22
000113bc: b         #0x11450
000113c0: b         #0x113c4
000113c4: mov       x21, x0
000113c8: mov       x0, x22
000113cc: b         #0x11450
000113d0: b         #0x11478
000113d4: b         #0x113e4
000113d8: b         #0x113e4
000113dc: b         #0x113e4
000113e0: b         #0x113e4
000113e4: mov       x21, x0
000113e8: mov       x0, x22
000113ec: b         #0x11458
000113f0: mov       x21, x0
000113f4: b         #0x11484
000113f8: mov       x21, x0
000113fc: mov       x0, x22
00011400: b         #0x11488
00011404: mov       x21, x0
00011408: b         #0x1148c
0001140c: mov       x21, x0
00011410: b         #0x11494
00011414: mov       x21, x0
00011418: b         #0x1149c
0001141c: mov       x21, x0
00011420: b         #0x114a4
00011424: mov       x21, x0
00011428: b         #0x11454
0001142c: mov       x21, x0
00011430: mov       x0, x28
00011434: b         #0x11450
00011438: mov       x21, x0
0001143c: b         #0x11454
00011440: mov       x21, x0
00011444: mov       x0, x28
00011448: bl        #0x85d1c ; ->_objc_release
0001144c: mov       x0, x27
00011450: bl        #0x85d1c ; ->_objc_release
00011454: mov       x0, x26
00011458: bl        #0x85d1c ; ->_objc_release
0001145c: b         #0x1147c
00011460: str       x24, [sp, #0x18]
00011464: mov       x21, x0
00011468: mov       x0, x22
0001146c: bl        #0x85da0 ; ->_objc_sync_exit
00011470: mov       x0, x22
00011474: b         #0x11498
00011478: mov       x21, x0
0001147c: mov       x0, x25
00011480: bl        #0x85d1c ; ->_objc_release
00011484: ldr       x0, [sp, #0x20]
00011488: bl        #0x85d1c ; ->_objc_release
0001148c: mov       x0, x23
00011490: bl        #0x85d1c ; ->_objc_release
00011494: ldr       x0, [sp, #0x10]
00011498: bl        #0x85d1c ; ->_objc_release
0001149c: ldr       x0, [sp, #0x18]
000114a0: bl        #0x85d1c ; ->_objc_release
000114a4: mov       x0, x20
000114a8: bl        #0x85d1c ; ->_objc_release
000114ac: mov       x0, x19
000114b0: bl        #0x85d1c ; ->_objc_release
000114b4: mov       x0, x21
000114b8: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x114ec size=0xe4 -[SecurityGuard disableAndCrash] =====
000114ec: ldrb      w8, [x0, #8]
000114f0: tbnz      w8, #0, #0x115cc
000114f4: sub       sp, sp, #0x50
000114f8: stp       x20, x19, [sp, #0x30]
000114fc: stp       x29, x30, [sp, #0x40]
00011500: add       x29, sp, #0x40
00011504: mov       x19, x0
00011508: mov       w8, #1
0001150c: strb      w8, [x0, #8]
00011510: ldr       x0, [x0, #0x10]
00011514: cbz       x0, #0x11528
00011518: bl        #0x87b00 ; ->objc_msgSend$invalidate
0001151c: ldr       x0, [x19, #0x10]
00011520: str       xzr, [x19, #0x10]
00011524: bl        #0x85d1c ; ->_objc_release
00011528: adrp      x8, #0x2d0000
0001152c: ldrb      w9, [x8, #0x688]
00011530: cmp       w9, #1
00011534: b.ne      #0x11564
00011538: strb      wzr, [x8, #0x688]
0001153c: adrp      x20, #0x2d0000
00011540: ldr       x0, [x20, #0x590]
00011544: cbz       x0, #0x11564
00011548: mov       w2, #0
0001154c: bl        #0x88b80 ; ->objc_msgSend$setSelected:
00011550: ldr       x0, [x20, #0x590]
00011554: adrp      x2, #0xa8000
00011558: add       x2, x2, #0x678 ; GOT->___CFConstantStringClassReference
0001155c: mov       x3, #0
00011560: bl        #0x88de0 ; ->objc_msgSend$setTitle:forState:
00011564: adrp      x8, #0x2d0000
00011568: ldr       x0, [x8, #0x578]
0001156c: cbz       x0, #0x11578
00011570: mov       w2, #1
00011574: bl        #0x887c0 ; ->objc_msgSend$setHidden:
00011578: mov       x0, #0
0001157c: mov       w1, #0x6500
00011580: movk      w1, #0x1dcd, lsl #16
00011584: bl        #0x85b84 ; ->_dispatch_time
00011588: adrp      x8, #0xac000
0001158c: ldr       x8, [x8, #0xa38] ; "j"
00011590: mov       w9, #-0x3e000000
00011594: adrp      x10, #0x11000
00011598: add       x10, x10, #0x5d0
0001159c: stp       x8, x9, [sp, #8]
000115a0: adrp      x8, #0xa0000
000115a4: add       x8, x8, #0x100
000115a8: stp       x10, x8, [sp, #0x18]
000115ac: str       x19, [sp, #0x28]
000115b0: adrp      x1, #0xac000
000115b4: ldr       x1, [x1, #0xa60] ; "o"
000115b8: add       x2, sp, #8
000115bc: bl        #0x85b54 ; ->_dispatch_after
000115c0: ldp       x29, x30, [sp, #0x40]
000115c4: ldp       x20, x19, [sp, #0x30]
000115c8: add       sp, sp, #0x50
000115cc: ret       

; ===== FUNCTION 0x115d8 size=0x30 -[SecurityGuard forceCrash] =====
000115d8: stp       x29, x30, [sp, #-0x10]!
000115dc: mov       x29, sp
000115e0: adrp      x2, #0xa7000
000115e4: add       x2, x2, #0x698 ; @" ForceCrashException"
000115e8: adrp      x3, #0xa7000
000115ec: add       x3, x3, #0x6b8 ; @" License disabled"
000115f0: mov       x4, #0
000115f4: bl        #0x86600 ; ->[_OBJC_CLASS_$_NSException exceptionWithName:reason:userInfo:]
000115f8: mov       x29, x29
000115fc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011600: bl        #0x85c80 ; ->_objc_autorelease
00011604: bl        #0x85cd4 ; ->_objc_exception_throw

; ===== FUNCTION 0x11608 size=0x84 -[SecurityGuard deviceModel] =====
00011608: sub       sp, sp, #0x30
0001160c: stp       x20, x19, [sp, #0x10]
00011610: stp       x29, x30, [sp, #0x20]
00011614: add       x29, sp, #0x20
00011618: adrp      x19, #0x93000
0001161c: add       x19, x19, #0x31 ; "hw.machine"
00011620: add       x2, sp, #8
00011624: mov       x0, x19
00011628: mov       x1, #0
0001162c: mov       x3, #0
00011630: mov       x4, #0
00011634: bl        #0x85e90 ; ->_sysctlbyname
00011638: ldr       x0, [sp, #8]
0001163c: bl        #0x85c14 ; ->_malloc
00011640: mov       x20, x0
00011644: add       x2, sp, #8
00011648: mov       x0, x19
0001164c: mov       x1, x20
00011650: mov       x3, #0
00011654: mov       x4, #0
00011658: bl        #0x85e90 ; ->_sysctlbyname
0001165c: mov       x2, x20
00011660: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
00011664: mov       x29, x29
00011668: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001166c: mov       x19, x0
00011670: mov       x0, x20
00011674: bl        #0x85ba8 ; ->_free
00011678: mov       x0, x19
0001167c: ldp       x29, x30, [sp, #0x20]
00011680: ldp       x20, x19, [sp, #0x10]
00011684: add       sp, sp, #0x30
00011688: b         #0x85ca4 ; ->_objc_autoreleaseReturnValue

; ===== FUNCTION 0x1168c size=0xc -[SecurityGuard .cxx_destruct] =====
0001168c: add       x0, x0, #0x10
00011690: mov       x1, #0
00011694: b         #0x85d7c ; ->_objc_storeStrong