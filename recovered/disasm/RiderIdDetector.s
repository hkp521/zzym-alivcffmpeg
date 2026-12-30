
; ===== FUNCTION 0x12f8c size=0x6c +[RiderIdDetector sharedDetector] =====
00012f8c: adrp      x8, #0x2d0000
00012f90: ldr       x8, [x8, #0x6a0]
00012f94: cmn       x8, #1
00012f98: b.ne      #0x12fa8
00012f9c: adrp      x8, #0x2d0000
00012fa0: ldr       x0, [x8, #0x698]
00012fa4: b         #0x85d40 ; ->_objc_retainAutoreleaseReturnValue
00012fa8: stp       x29, x30, [sp, #-0x10]!
00012fac: mov       x29, sp
00012fb0: adrp      x0, #0x2d0000
00012fb4: add       x0, x0, #0x6a0
00012fb8: adrp      x1, #0xa0000
00012fbc: add       x1, x1, #0x500 ; GOT->__NSConcreteGlobalBlock
00012fc0: bl        #0x85b78 ; ->_dispatch_once
00012fc4: ldp       x29, x30, [sp], #0x10
00012fc8: b         #0x12f9c
00012fcc: stp       x29, x30, [sp, #-0x10]!
00012fd0: mov       x29, sp
00012fd4: adrp      x8, #0xb2000
00012fd8: ldr       x0, [x8, #0x698]
00012fdc: bl        #0x85c74 ; ->_objc_alloc_init
00012fe0: adrp      x9, #0x2d0000
00012fe4: ldr       x8, [x9, #0x698]
00012fe8: str       x0, [x9, #0x698]
00012fec: mov       x0, x8
00012ff0: ldp       x29, x30, [sp], #0x10
00012ff4: b         #0x85d1c ; ->_objc_release

; ===== FUNCTION 0x12ff8 size=0x78 -[RiderIdDetector getCurrentRiderId] =====
00012ff8: stp       x20, x19, [sp, #-0x20]!
00012ffc: stp       x29, x30, [sp, #0x10]
00013000: add       x29, sp, #0x10
00013004: mov       x19, x0
00013008: ldr       x0, [x0, #8]
0001300c: bl        #0x87ce0 ; ->objc_msgSend$length
00013010: cbz       x0, #0x13024
00013014: ldr       x19, [x19, #8]
00013018: mov       x0, x19
0001301c: bl        #0x85d28 ; ->_objc_retain
00013020: b         #0x1304c
00013024: bl        #0x86a20
00013028: mov       x29, x29
0001302c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00013030: mov       x20, x0
00013034: bl        #0x877e0 ; ->objc_msgSend$getRiderId
00013038: mov       x29, x29
0001303c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00013040: mov       x19, x0
00013044: mov       x0, x20
00013048: bl        #0x85d1c ; ->_objc_release
0001304c: mov       x0, x19
00013050: ldp       x29, x30, [sp, #0x10]
00013054: ldp       x20, x19, [sp], #0x20
00013058: b         #0x85ca4 ; ->_objc_autoreleaseReturnValue
0001305c: mov       x19, x0
00013060: mov       x0, x20
00013064: bl        #0x85d1c ; ->_objc_release
00013068: mov       x0, x19
0001306c: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x13070 size=0x148 -[RiderIdDetector startMonitoring] =====
00013070: sub       sp, sp, #0x60
00013074: stp       x22, x21, [sp, #0x30]
00013078: stp       x20, x19, [sp, #0x40]
0001307c: stp       x29, x30, [sp, #0x50]
00013080: add       x29, sp, #0x50
00013084: mov       x20, x0
00013088: bl        #0x877a0 ; ->objc_msgSend$getCurrentRiderId
0001308c: mov       x29, x29
00013090: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00013094: mov       x19, x0
00013098: bl        #0x87ce0 ; ->objc_msgSend$length
0001309c: cbz       x0, #0x130e8
000130a0: mov       x0, x20
000130a4: bl        #0x87f60 ; ->objc_msgSend$onRiderIdDetected
000130a8: mov       x29, x29
000130ac: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000130b0: mov       x21, x0
000130b4: bl        #0x85d1c ; ->_objc_release
000130b8: cbz       x21, #0x130e8
000130bc: mov       x0, x20
000130c0: bl        #0x87f60 ; ->objc_msgSend$onRiderIdDetected
000130c4: mov       x29, x29
000130c8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000130cc: mov       x21, x0
000130d0: ldr       x8, [x0, #0x10]
000130d4: mov       x1, x19
000130d8: blr       x8
000130dc: mov       x0, x21
000130e0: bl        #0x85d1c ; ->_objc_release
000130e4: b         #0x1316c
000130e8: adrp      x8, #0xac000
000130ec: ldr       x8, [x8, #0xa38] ; "j"
000130f0: mov       w9, #-0x3e000000
000130f4: adrp      x10, #0x13000
000130f8: add       x10, x10, #0x1b8
000130fc: stp       x8, x9, [sp, #8]
00013100: adrp      x8, #0xa0000
00013104: add       x8, x8, #0x520
00013108: stp       x10, x8, [sp, #0x18]
0001310c: str       x20, [sp, #0x28]
00013110: fmov      d0, #1.00000000
00013114: add       x3, sp, #8
00013118: mov       w2, #1
0001311c: bl        #0x868c0 ; ->[_OBJC_CLASS_$_NSTimer scheduledTimerWithTimeInterval:repeats:block:]
00013120: mov       x29, x29
00013124: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00013128: ldr       x8, [x20, #0x10]
0001312c: str       x0, [x20, #0x10]
00013130: mov       x0, x8
00013134: bl        #0x85d1c ; ->_objc_release
00013138: bl        #0x866a0 ; ->[_OBJC_CLASS_$_NSRunLoop mainRunLoop]
0001313c: mov       x29, x29
00013140: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00013144: mov       x21, x0
00013148: ldr       x2, [x20, #0x10]
0001314c: adrp      x8, #0xac000
00013150: ldr       x8, [x8, #0xc58] ; GOT->_NSRunLoopCommonModes
00013154: ldr       x3, [x8]
00013158: bl        #0x86f00 ; ->objc_msgSend$addTimer:forMode:
0001315c: mov       x0, x21
00013160: bl        #0x85d1c ; ->_objc_release
00013164: mov       x0, x20
00013168: bl        #0x88440 ; ->objc_msgSend$scanForRiderId
0001316c: mov       x0, x19
00013170: bl        #0x85d1c ; ->_objc_release
00013174: ldp       x29, x30, [sp, #0x50]
00013178: ldp       x20, x19, [sp, #0x40]
0001317c: ldp       x22, x21, [sp, #0x30]
00013180: add       sp, sp, #0x60
00013184: ret       
00013188: b         #0x1318c
0001318c: mov       x20, x0
00013190: mov       x0, x21
00013194: bl        #0x85d1c ; ->_objc_release
00013198: b         #0x131a8
0001319c: b         #0x131a4
000131a0: b         #0x131a4
000131a4: mov       x20, x0
000131a8: mov       x0, x19
000131ac: bl        #0x85d1c ; ->_objc_release
000131b0: mov       x0, x20
000131b4: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x13214 size=0x50 -[RiderIdDetector scanForRiderId] =====
00013214: sub       sp, sp, #0x40
00013218: stp       x29, x30, [sp, #0x30]
0001321c: add       x29, sp, #0x30
00013220: adrp      x8, #0xac000
00013224: ldr       x8, [x8, #0xa38] ; "j"
00013228: mov       w9, #-0x3e000000
0001322c: adrp      x10, #0x13000
00013230: add       x10, x10, #0x264
00013234: stp       x8, x9, [sp, #8]
00013238: adrp      x8, #0xa0000
0001323c: add       x8, x8, #0x100
00013240: stp       x10, x8, [sp, #0x18]
00013244: str       x0, [sp, #0x28]
00013248: adrp      x0, #0xac000
0001324c: ldr       x0, [x0, #0xa60] ; "o"
00013250: add       x1, sp, #8
00013254: bl        #0x85b60 ; ->_dispatch_async
00013258: ldp       x29, x30, [sp, #0x30]
0001325c: add       sp, sp, #0x40
00013260: ret       

; ===== FUNCTION 0x13378 size=0x10 -[RiderIdDetector onRiderIdDetected] =====
00013378: ldr       x0, [x0, #0x18]
0001337c: ret       
00013380: mov       w3, #0x18
00013384: b         #0x85d70 ; ->_objc_setProperty_nonatomic_copy

; ===== FUNCTION 0x13388 size=0x3c -[RiderIdDetector .cxx_destruct] =====
00013388: stp       x20, x19, [sp, #-0x20]!
0001338c: stp       x29, x30, [sp, #0x10]
00013390: add       x29, sp, #0x10
00013394: mov       x19, x0
00013398: add       x0, x0, #0x18
0001339c: mov       x1, #0
000133a0: bl        #0x85d7c ; ->_objc_storeStrong
000133a4: add       x0, x19, #0x10
000133a8: mov       x1, #0
000133ac: bl        #0x85d7c ; ->_objc_storeStrong
000133b0: add       x0, x19, #8
000133b4: mov       x1, #0
000133b8: ldp       x29, x30, [sp, #0x10]
000133bc: ldp       x20, x19, [sp], #0x20
000133c0: b         #0x85d7c ; ->_objc_storeStrong