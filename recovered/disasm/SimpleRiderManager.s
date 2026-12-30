
; ===== FUNCTION 0x4000 size=0x6c +[SimpleRiderManager sharedManager] =====
00004000: adrp      x8, #0x2d0000
00004004: ldr       x8, [x8, #0x5c8]
00004008: cmn       x8, #1
0000400c: b.ne      #0x401c
00004010: adrp      x8, #0x2d0000
00004014: ldr       x0, [x8, #0x5c0]
00004018: b         #0x85d40 ; ->_objc_retainAutoreleaseReturnValue
0000401c: stp       x29, x30, [sp, #-0x10]!
00004020: mov       x29, sp
00004024: adrp      x0, #0x2d0000
00004028: add       x0, x0, #0x5c8
0000402c: adrp      x1, #0xa0000
00004030: add       x1, x1, #0x20 ; GOT->__NSConcreteGlobalBlock
00004034: bl        #0x85b78 ; ->_dispatch_once
00004038: ldp       x29, x30, [sp], #0x10
0000403c: b         #0x4010
00004040: stp       x29, x30, [sp, #-0x10]!
00004044: mov       x29, sp
00004048: adrp      x8, #0xb2000
0000404c: ldr       x0, [x8, #0x538]
00004050: bl        #0x85c74 ; ->_objc_alloc_init
00004054: adrp      x9, #0x2d0000
00004058: ldr       x8, [x9, #0x5c0]
0000405c: str       x0, [x9, #0x5c0]
00004060: mov       x0, x8
00004064: ldp       x29, x30, [sp], #0x10
00004068: b         #0x85d1c ; ->_objc_release

; ===== FUNCTION 0x406c size=0x84 -[SimpleRiderManager init] =====
0000406c: sub       sp, sp, #0x30
00004070: stp       x20, x19, [sp, #0x10]
00004074: stp       x29, x30, [sp, #0x20]
00004078: add       x29, sp, #0x20
0000407c: adrp      x8, #0xb2000
00004080: ldr       x8, [x8, #0x798]
00004084: stp       x0, x8, [sp]
00004088: adrp      x8, #0xb1000
0000408c: ldr       x1, [x8, #0x238]
00004090: mov       x20, #0
00004094: mov       x0, sp
00004098: bl        #0x85d10 ; ->_objc_msgSendSuper2
0000409c: mov       x19, x0
000040a0: cbz       x0, #0x40c8
000040a4: ldr       x0, [x19, #8]
000040a8: adrp      x8, #0xac000
000040ac: ldr       x8, [x8, #0xcf8] ; GOT->___NSDictionary0__struct
000040b0: str       x8, [x19, #8]
000040b4: bl        #0x85d1c ; ->_objc_release
000040b8: strb      wzr, [x19, #0x10]
000040bc: mov       x20, x19
000040c0: mov       x0, x19
000040c4: bl        #0x88140 ; ->objc_msgSend$refreshRiderInfo
000040c8: mov       x0, x19
000040cc: ldp       x29, x30, [sp, #0x20]
000040d0: ldp       x20, x19, [sp, #0x10]
000040d4: add       sp, sp, #0x30
000040d8: ret       
000040dc: mov       x19, x0
000040e0: mov       x0, x20
000040e4: bl        #0x85d1c ; ->_objc_release
000040e8: mov       x0, x19
000040ec: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x40f0 size=0x150 -[SimpleRiderManager refreshRiderInfo] =====
000040f0: stp       x22, x21, [sp, #-0x30]!
000040f4: stp       x20, x19, [sp, #0x10]
000040f8: stp       x29, x30, [sp, #0x20]
000040fc: add       x29, sp, #0x20
00004100: mov       x20, x0
00004104: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
00004108: mov       x29, x29
0000410c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00004110: mov       x19, x0
00004114: adrp      x8, #0x2d0000
00004118: ldrb      w8, [x8, #0x5d0]
0000411c: cmp       w8, #1
00004120: b.ne      #0x41d4
00004124: adrp      x21, #0x2d0000
00004128: ldr       x0, [x21, #0x4d0]
0000412c: bl        #0x87ce0 ; ->objc_msgSend$length
00004130: cbz       x0, #0x41d4
00004134: ldr       x2, [x21, #0x4d0]
00004138: adrp      x3, #0xa7000
0000413c: add       x3, x3, #0x498 ; @" riderId"
00004140: mov       x0, x19
00004144: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00004148: adrp      x8, #0x2d0000
0000414c: ldr       x8, [x8, #0x4e8]
00004150: adrp      x21, #0xa7000
00004154: add       x21, x21, #0x4b8 ; GOT->___CFConstantStringClassReference
00004158: cmp       x8, #0
0000415c: csel      x2, x21, x8, eq
00004160: adrp      x3, #0xa7000
00004164: add       x3, x3, #0x4d8 ; @" city"
00004168: mov       x0, x19
0000416c: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00004170: adrp      x8, #0x2d0000
00004174: ldr       x8, [x8, #0x4e0]
00004178: cmp       x8, #0
0000417c: csel      x2, x21, x8, eq
00004180: adrp      x3, #0xa7000
00004184: add       x3, x3, #0x4f8 ; @" riderName"
00004188: mov       x0, x19
0000418c: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00004190: adrp      x22, #0x2d0000
00004194: ldr       x8, [x22, #0x4d8]
00004198: cmp       x8, #0
0000419c: csel      x2, x21, x8, eq
000041a0: adrp      x3, #0xa7000
000041a4: add       x3, x3, #0x518 ; @" phone"
000041a8: mov       x0, x19
000041ac: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
000041b0: ldr       x8, [x22, #0x4d8]
000041b4: cmp       x8, #0
000041b8: csel      x2, x21, x8, eq
000041bc: adrp      x3, #0xa7000
000041c0: add       x3, x3, #0x538 ; @" mobile"
000041c4: mov       x0, x19
000041c8: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
000041cc: mov       w8, #1
000041d0: strb      w8, [x20, #0x10]
000041d4: mov       x0, x19
000041d8: bl        #0x873a0 ; ->objc_msgSend$copy
000041dc: ldr       x8, [x20, #8]
000041e0: str       x0, [x20, #8]
000041e4: mov       x0, x8
000041e8: bl        #0x85d1c ; ->_objc_release
000041ec: mov       x0, x19
000041f0: ldp       x29, x30, [sp, #0x20]
000041f4: ldp       x20, x19, [sp, #0x10]
000041f8: ldp       x22, x21, [sp], #0x30
000041fc: b         #0x85d1c ; ->_objc_release
00004200: mov       x21, x1
00004204: mov       x20, x0
00004208: b         #0x421c
0000420c: mov       x21, x1
00004210: mov       x20, x0
00004214: mov       x0, x19
00004218: bl        #0x85d1c ; ->_objc_release
0000421c: mov       x0, x20
00004220: cmp       w21, #1
00004224: b.ne      #0x423c
00004228: bl        #0x85cb0 ; ->_objc_begin_catch
0000422c: ldp       x29, x30, [sp, #0x20]
00004230: ldp       x20, x19, [sp, #0x10]
00004234: ldp       x22, x21, [sp], #0x30
00004238: b         #0x85cbc ; ->_objc_end_catch
0000423c: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x4240 size=0x30 -[SimpleRiderManager getRiderInfo] =====
00004240: stp       x20, x19, [sp, #-0x20]!
00004244: stp       x29, x30, [sp, #0x10]
00004248: add       x29, sp, #0x10
0000424c: mov       x19, x0
00004250: ldrb      w8, [x0, #0x10]
00004254: tbnz      w8, #0, #0x4260
00004258: mov       x0, x19
0000425c: bl        #0x88140 ; ->objc_msgSend$refreshRiderInfo
00004260: ldr       x0, [x19, #8]
00004264: ldp       x29, x30, [sp, #0x10]
00004268: ldp       x20, x19, [sp], #0x20
0000426c: b         #0x85d40 ; ->_objc_retainAutoreleaseReturnValue

; ===== FUNCTION 0x4270 size=0xc8 -[SimpleRiderManager getRiderId] =====
00004270: stp       x22, x21, [sp, #-0x30]!
00004274: stp       x20, x19, [sp, #0x10]
00004278: stp       x29, x30, [sp, #0x20]
0000427c: add       x29, sp, #0x20
00004280: adrp      x8, #0x2d0000
00004284: ldrb      w8, [x8, #0x5d0]
00004288: cmp       w8, #1
0000428c: b.ne      #0x42c0
00004290: adrp      x19, #0x2d0000
00004294: ldr       x8, [x19, #0x4d0]
00004298: mov       x20, x0
0000429c: mov       x0, x8
000042a0: bl        #0x87ce0 ; ->objc_msgSend$length
000042a4: mov       x8, x0
000042a8: mov       x0, x20
000042ac: cbz       x8, #0x42c0
000042b0: ldr       x20, [x19, #0x4d0]
000042b4: mov       x0, x20
000042b8: bl        #0x85d28 ; ->_objc_retain
000042bc: b         #0x4310
000042c0: bl        #0x87800 ; ->objc_msgSend$getRiderInfo
000042c4: mov       x29, x29
000042c8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000042cc: mov       x19, x0
000042d0: adrp      x2, #0xa7000
000042d4: add       x2, x2, #0x498 ; @" riderId"
000042d8: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
000042dc: mov       x29, x29
000042e0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000042e4: adrp      x8, #0xa7000
000042e8: add       x8, x8, #0x4b8 ; GOT->___CFConstantStringClassReference
000042ec: cmp       x0, #0
000042f0: csel      x20, x8, x0, eq
000042f4: mov       x21, x0
000042f8: mov       x0, x20
000042fc: bl        #0x85d28 ; ->_objc_retain
00004300: mov       x0, x21
00004304: bl        #0x85d1c ; ->_objc_release
00004308: mov       x0, x19
0000430c: bl        #0x85d1c ; ->_objc_release
00004310: mov       x0, x20
00004314: ldp       x29, x30, [sp, #0x20]
00004318: ldp       x20, x19, [sp, #0x10]
0000431c: ldp       x22, x21, [sp], #0x30
00004320: b         #0x85ca4 ; ->_objc_autoreleaseReturnValue
00004324: mov       x20, x0
00004328: mov       x0, x19
0000432c: bl        #0x85d1c ; ->_objc_release
00004330: mov       x0, x20
00004334: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x4338 size=0x3c -[SimpleRiderManager hasRiderInfo] =====
00004338: adrp      x8, #0x2d0000
0000433c: ldrb      w8, [x8, #0x5d0]
00004340: cmp       w8, #1
00004344: b.ne      #0x436c
00004348: stp       x29, x30, [sp, #-0x10]!
0000434c: mov       x29, sp
00004350: adrp      x8, #0x2d0000
00004354: ldr       x0, [x8, #0x4d0]
00004358: bl        #0x87ce0 ; ->objc_msgSend$length
0000435c: cmp       x0, #0
00004360: cset      w0, ne
00004364: ldp       x29, x30, [sp], #0x10
00004368: ret       
0000436c: mov       w0, #0
00004370: ret       

; ===== FUNCTION 0x4374 size=0xc4 -[SimpleRiderManager safeString:] =====
00004374: stp       x20, x19, [sp, #-0x20]!
00004378: stp       x29, x30, [sp, #0x10]
0000437c: add       x29, sp, #0x10
00004380: mov       x19, x2
00004384: mov       x0, x2
00004388: bl        #0x85d28 ; ->_objc_retain
0000438c: cbz       x19, #0x4408
00004390: bl        #0x86760 ; ->[_OBJC_CLASS_$_NSNull null]
00004394: mov       x29, x29
00004398: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0000439c: mov       x20, x0
000043a0: bl        #0x85d1c ; ->_objc_release
000043a4: cmp       x19, x20
000043a8: b.eq      #0x4408
000043ac: bl        #0x86280 ; ->[_OBJC_CLASS_$_NSString class]
000043b0: mov       x2, x0
000043b4: mov       x0, x19
000043b8: bl        #0x87bc0 ; ->objc_msgSend$isKindOfClass:
000043bc: cbz       w0, #0x43dc
000043c0: mov       x0, x19
000043c4: bl        #0x87ce0 ; ->objc_msgSend$length
000043c8: cmp       x0, #0
000043cc: csel      x20, xzr, x19, eq
000043d0: mov       x0, x20
000043d4: bl        #0x85d28 ; ->_objc_retain
000043d8: b         #0x440c
000043dc: bl        #0x86260 ; ->[_OBJC_CLASS_$_NSNumber class]
000043e0: mov       x2, x0
000043e4: mov       x0, x19
000043e8: bl        #0x87bc0 ; ->objc_msgSend$isKindOfClass:
000043ec: cbz       w0, #0x4408
000043f0: mov       x0, x19
000043f4: bl        #0x890c0 ; ->objc_msgSend$stringValue
000043f8: mov       x29, x29
000043fc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00004400: mov       x20, x0
00004404: b         #0x440c
00004408: mov       x20, #0
0000440c: mov       x0, x19
00004410: bl        #0x85d1c ; ->_objc_release
00004414: mov       x0, x20
00004418: ldp       x29, x30, [sp, #0x10]
0000441c: ldp       x20, x19, [sp], #0x20
00004420: b         #0x85ca4 ; ->_objc_autoreleaseReturnValue
00004424: mov       x20, x0
00004428: mov       x0, x19
0000442c: bl        #0x85d1c ; ->_objc_release
00004430: mov       x0, x20
00004434: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x4438 size=0x2c -[SimpleRiderManager .cxx_destruct] =====
00004438: add       x0, x0, #8
0000443c: mov       x1, #0
00004440: b         #0x85d7c ; ->_objc_storeStrong
00004444: ldp       d0, d1, [x0, #0x10]
00004448: ret       
0000444c: stp       d0, d1, [x0, #0x10]
00004450: ret       
00004454: ldr       d0, [x0, #8]
00004458: ret       
0000445c: str       d0, [x0, #8]
00004460: ret       