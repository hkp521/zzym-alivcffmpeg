
; ===== FUNCTION 0x14548 size=0x6c +[ConfigHandler sharedInstance] =====
00014548: adrp      x8, #0x2d0000
0001454c: ldr       x8, [x8, #0x750]
00014550: cmn       x8, #1
00014554: b.ne      #0x14564
00014558: adrp      x8, #0x2d0000
0001455c: ldr       x0, [x8, #0x748]
00014560: b         #0x85d40 ; ->_objc_retainAutoreleaseReturnValue
00014564: stp       x29, x30, [sp, #-0x10]!
00014568: mov       x29, sp
0001456c: adrp      x0, #0x2d0000
00014570: add       x0, x0, #0x750
00014574: adrp      x1, #0xa0000
00014578: add       x1, x1, #0x610 ; GOT->__NSConcreteGlobalBlock
0001457c: bl        #0x85b78 ; ->_dispatch_once
00014580: ldp       x29, x30, [sp], #0x10
00014584: b         #0x14558
00014588: stp       x29, x30, [sp, #-0x10]!
0001458c: mov       x29, sp
00014590: adrp      x8, #0xb2000
00014594: ldr       x0, [x8, #0x658]
00014598: bl        #0x85c74 ; ->_objc_alloc_init
0001459c: adrp      x9, #0x2d0000
000145a0: ldr       x8, [x9, #0x748]
000145a4: str       x0, [x9, #0x748]
000145a8: mov       x0, x8
000145ac: ldp       x29, x30, [sp], #0x10
000145b0: b         #0x85d1c ; ->_objc_release

; ===== FUNCTION 0x145b4 size=0x198 +[ConfigHandler openHelp] =====
000145b4: stp       x22, x21, [sp, #-0x30]!
000145b8: stp       x20, x19, [sp, #0x10]
000145bc: stp       x29, x30, [sp, #0x20]
000145c0: add       x29, sp, #0x20
000145c4: bl        #0x87200 ; ->objc_msgSend$collectConfigFromUI
000145c8: mov       x29, x29
000145cc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000145d0: mov       x19, x0
000145d4: cbz       x0, #0x146c4
000145d8: mov       x0, x19
000145dc: bl        #0x873c0 ; ->objc_msgSend$count
000145e0: cbz       x0, #0x146c4
000145e4: adrp      x20, #0x2d0000
000145e8: ldr       x0, [x20, #0x508]
000145ec: cbnz      x0, #0x145f8
000145f0: bl        #0x27a98
000145f4: ldr       x0, [x20, #0x508]
000145f8: adrp      x21, #0x2d0000
000145fc: ldr       x22, [x21, #0xf38]
00014600: bl        #0x873c0 ; ->objc_msgSend$count
00014604: cmp       x22, x0
00014608: b.hs      #0x14648
0001460c: ldr       x0, [x20, #0x508]
00014610: ldr       x2, [x21, #0xf38]
00014614: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00014618: mov       x29, x29
0001461c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00014620: mov       x21, x0
00014624: adrp      x2, #0xa9000
00014628: add       x2, x2, #0xd98 ; @" config"
0001462c: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00014630: mov       x29, x29
00014634: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00014638: mov       x20, x0
0001463c: mov       x0, x21
00014640: bl        #0x85d1c ; ->_objc_release
00014644: b         #0x1464c
00014648: mov       x20, #0
0001464c: mov       x0, x20
00014650: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
00014654: mov       x22, x0
00014658: cbz       x0, #0x1466c
0001465c: mov       x0, x22
00014660: bl        #0x85d28 ; ->_objc_retain
00014664: mov       x21, x22
00014668: b         #0x1467c
0001466c: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
00014670: mov       x29, x29
00014674: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00014678: mov       x21, x0
0001467c: mov       x0, x22
00014680: bl        #0x85d1c ; ->_objc_release
00014684: mov       x0, x20
00014688: bl        #0x85d1c ; ->_objc_release
0001468c: mov       x0, x21
00014690: mov       x2, x19
00014694: bl        #0x86e20 ; ->objc_msgSend$addEntriesFromDictionary:
00014698: mov       x0, x21
0001469c: bl        #0x1474c
000146a0: adrp      x8, #0x2d0000
000146a4: ldr       x0, [x8, #0x520]
000146a8: str       xzr, [x8, #0x520]
000146ac: bl        #0x85d1c ; ->_objc_release
000146b0: bl        #0x13bc4
000146b4: mov       x29, x29
000146b8: bl        #0x85dac ; ->_objc_unsafeClaimAutoreleasedReturnValue
000146bc: mov       x0, x21
000146c0: bl        #0x85d1c ; ->_objc_release
000146c4: adrp      x20, #0x2d0000
000146c8: ldr       x0, [x20, #0x5a0]
000146cc: cbz       x0, #0x146e4
000146d0: mov       w2, #1
000146d4: bl        #0x887c0 ; ->objc_msgSend$setHidden:
000146d8: ldr       x0, [x20, #0x5a0]
000146dc: str       xzr, [x20, #0x5a0]
000146e0: bl        #0x85d1c ; ->_objc_release
000146e4: adrp      x0, #0xac000
000146e8: ldr       x0, [x0, #0xa60] ; "o"
000146ec: adrp      x1, #0xa0000
000146f0: add       x1, x1, #0x630 ; GOT->__NSConcreteGlobalBlock
000146f4: bl        #0x85b60 ; ->_dispatch_async
000146f8: mov       x0, x19
000146fc: ldp       x29, x30, [sp, #0x20]
00014700: ldp       x20, x19, [sp, #0x10]
00014704: ldp       x22, x21, [sp], #0x30
00014708: b         #0x85d1c ; ->_objc_release
0001470c: b         #0x14714
00014710: b         #0x14728
00014714: mov       x22, x0
00014718: mov       x0, x20
0001471c: bl        #0x85d1c ; ->_objc_release
00014720: b         #0x1473c
00014724: b         #0x14738
00014728: mov       x22, x0
0001472c: mov       x0, x21
00014730: bl        #0x85d1c ; ->_objc_release
00014734: b         #0x1473c
00014738: mov       x22, x0
0001473c: mov       x0, x19
00014740: bl        #0x85d1c ; ->_objc_release
00014744: mov       x0, x22
00014748: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x14d9c size=0x14 +[ConfigHandler closeHelp] =====
00014d9c: adrp      x0, #0xac000
00014da0: ldr       x0, [x0, #0xa60] ; "o"
00014da4: adrp      x1, #0xa0000
00014da8: add       x1, x1, #0x650 ; GOT->__NSConcreteGlobalBlock
00014dac: b         #0x85b60 ; ->_dispatch_async

; ===== FUNCTION 0x14de4 size=0x208 +[ConfigHandler onNoBookedSwitchChanged:] =====
00014de4: stp       x24, x23, [sp, #-0x40]!
00014de8: stp       x22, x21, [sp, #0x10]
00014dec: stp       x20, x19, [sp, #0x20]
00014df0: stp       x29, x30, [sp, #0x30]
00014df4: add       x29, sp, #0x30
00014df8: mov       x19, x2
00014dfc: mov       x20, x0
00014e00: mov       x0, x2
00014e04: bl        #0x85d28 ; ->_objc_retain
00014e08: adrp      x21, #0x2d0000
00014e0c: ldr       x0, [x21, #0x508]
00014e10: cbnz      x0, #0x14e1c
00014e14: bl        #0x27a98
00014e18: ldr       x0, [x21, #0x508]
00014e1c: adrp      x22, #0x2d0000
00014e20: ldr       x23, [x22, #0xf38]
00014e24: bl        #0x873c0 ; ->objc_msgSend$count
00014e28: cmp       x23, x0
00014e2c: b.hs      #0x14e6c
00014e30: ldr       x0, [x21, #0x508]
00014e34: ldr       x2, [x22, #0xf38]
00014e38: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00014e3c: mov       x29, x29
00014e40: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00014e44: mov       x21, x0
00014e48: adrp      x2, #0xa9000
00014e4c: add       x2, x2, #0xd98 ; @" config"
00014e50: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00014e54: mov       x29, x29
00014e58: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00014e5c: mov       x22, x0
00014e60: mov       x0, x21
00014e64: bl        #0x85d1c ; ->_objc_release
00014e68: b         #0x14e70
00014e6c: mov       x22, #0
00014e70: mov       x0, x22
00014e74: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
00014e78: mov       x23, x0
00014e7c: cbz       x0, #0x14e90
00014e80: mov       x0, x23
00014e84: bl        #0x85d28 ; ->_objc_retain
00014e88: mov       x21, x23
00014e8c: b         #0x14ea0
00014e90: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
00014e94: mov       x29, x29
00014e98: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00014e9c: mov       x21, x0
00014ea0: mov       x0, x23
00014ea4: bl        #0x85d1c ; ->_objc_release
00014ea8: mov       x0, x22
00014eac: bl        #0x85d1c ; ->_objc_release
00014eb0: mov       x0, x19
00014eb4: bl        #0x87c00 ; ->objc_msgSend$isOn
00014eb8: mov       x2, x0
00014ebc: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
00014ec0: mov       x29, x29
00014ec4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00014ec8: mov       x22, x0
00014ecc: adrp      x8, #0x2d0000
00014ed0: ldr       x8, [x8, #0x760]
00014ed4: cmn       x8, #1
00014ed8: b.ne      #0x14f64
00014edc: adrp      x8, #0x2d0000
00014ee0: ldr       x3, [x8, #0x758]
00014ee4: mov       x0, x21
00014ee8: mov       x2, x22
00014eec: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00014ef0: mov       x0, x22
00014ef4: bl        #0x85d1c ; ->_objc_release
00014ef8: mov       x0, x21
00014efc: bl        #0x1474c
00014f00: adrp      x8, #0x2d0000
00014f04: ldr       x0, [x8, #0x520]
00014f08: str       xzr, [x8, #0x520]
00014f0c: bl        #0x85d1c ; ->_objc_release
00014f10: bl        #0x13bc4
00014f14: mov       x29, x29
00014f18: bl        #0x85dac ; ->_objc_unsafeClaimAutoreleasedReturnValue
00014f1c: mov       x0, x19
00014f20: bl        #0x87c00 ; ->objc_msgSend$isOn
00014f24: adrp      x8, #0xa8000
00014f28: add       x8, x8, #0x838 ; GOT->___CFConstantStringClassReference
00014f2c: adrp      x9, #0xa8000
00014f30: add       x9, x9, #0x818 ; GOT->___CFConstantStringClassReference
00014f34: cmp       w0, #0
00014f38: csel      x2, x9, x8, ne
00014f3c: mov       x0, x20
00014f40: bl        #0x88f20 ; ->objc_msgSend$showHint:
00014f44: mov       x0, x21
00014f48: bl        #0x85d1c ; ->_objc_release
00014f4c: mov       x0, x19
00014f50: ldp       x29, x30, [sp, #0x30]
00014f54: ldp       x20, x19, [sp, #0x20]
00014f58: ldp       x22, x21, [sp, #0x10]
00014f5c: ldp       x24, x23, [sp], #0x40
00014f60: b         #0x85d1c ; ->_objc_release
00014f64: adrp      x0, #0x2d0000
00014f68: add       x0, x0, #0x760
00014f6c: adrp      x1, #0xa0000
00014f70: add       x1, x1, #0x670 ; GOT->__NSConcreteGlobalBlock
00014f74: bl        #0x85b78 ; ->_dispatch_once
00014f78: b         #0x14edc
00014f7c: b         #0x14f98
00014f80: b         #0x14fb4
00014f84: mov       x23, x1
00014f88: mov       x20, x0
00014f8c: mov       x0, x22
00014f90: bl        #0x85d1c ; ->_objc_release
00014f94: b         #0x14fbc
00014f98: mov       x23, x1
00014f9c: mov       x20, x0
00014fa0: mov       x0, x22
00014fa4: b         #0x14fc0
00014fa8: mov       x23, x1
00014fac: mov       x20, x0
00014fb0: b         #0x14fc4
00014fb4: mov       x23, x1
00014fb8: mov       x20, x0
00014fbc: mov       x0, x21
00014fc0: bl        #0x85d1c ; ->_objc_release
00014fc4: cmp       w23, #1
00014fc8: b.ne      #0x14fdc
00014fcc: mov       x0, x20
00014fd0: bl        #0x85cb0 ; ->_objc_begin_catch
00014fd4: bl        #0x85cbc ; ->_objc_end_catch
00014fd8: b         #0x14f4c
00014fdc: mov       x0, x19
00014fe0: bl        #0x85d1c ; ->_objc_release
00014fe4: mov       x0, x20
00014fe8: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x151dc size=0x208 +[ConfigHandler onNoFastSwitchChanged:] =====
000151dc: stp       x24, x23, [sp, #-0x40]!
000151e0: stp       x22, x21, [sp, #0x10]
000151e4: stp       x20, x19, [sp, #0x20]
000151e8: stp       x29, x30, [sp, #0x30]
000151ec: add       x29, sp, #0x30
000151f0: mov       x19, x2
000151f4: mov       x20, x0
000151f8: mov       x0, x2
000151fc: bl        #0x85d28 ; ->_objc_retain
00015200: adrp      x21, #0x2d0000
00015204: ldr       x0, [x21, #0x508]
00015208: cbnz      x0, #0x15214
0001520c: bl        #0x27a98
00015210: ldr       x0, [x21, #0x508]
00015214: adrp      x22, #0x2d0000
00015218: ldr       x23, [x22, #0xf38]
0001521c: bl        #0x873c0 ; ->objc_msgSend$count
00015220: cmp       x23, x0
00015224: b.hs      #0x15264
00015228: ldr       x0, [x21, #0x508]
0001522c: ldr       x2, [x22, #0xf38]
00015230: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00015234: mov       x29, x29
00015238: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001523c: mov       x21, x0
00015240: adrp      x2, #0xa9000
00015244: add       x2, x2, #0xd98 ; @" config"
00015248: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001524c: mov       x29, x29
00015250: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00015254: mov       x22, x0
00015258: mov       x0, x21
0001525c: bl        #0x85d1c ; ->_objc_release
00015260: b         #0x15268
00015264: mov       x22, #0
00015268: mov       x0, x22
0001526c: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
00015270: mov       x23, x0
00015274: cbz       x0, #0x15288
00015278: mov       x0, x23
0001527c: bl        #0x85d28 ; ->_objc_retain
00015280: mov       x21, x23
00015284: b         #0x15298
00015288: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
0001528c: mov       x29, x29
00015290: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00015294: mov       x21, x0
00015298: mov       x0, x23
0001529c: bl        #0x85d1c ; ->_objc_release
000152a0: mov       x0, x22
000152a4: bl        #0x85d1c ; ->_objc_release
000152a8: mov       x0, x19
000152ac: bl        #0x87c00 ; ->objc_msgSend$isOn
000152b0: mov       x2, x0
000152b4: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
000152b8: mov       x29, x29
000152bc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000152c0: mov       x22, x0
000152c4: adrp      x8, #0x2d0000
000152c8: ldr       x8, [x8, #0x790]
000152cc: cmn       x8, #1
000152d0: b.ne      #0x1535c
000152d4: adrp      x8, #0x2d0000
000152d8: ldr       x3, [x8, #0x788]
000152dc: mov       x0, x21
000152e0: mov       x2, x22
000152e4: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
000152e8: mov       x0, x22
000152ec: bl        #0x85d1c ; ->_objc_release
000152f0: mov       x0, x21
000152f4: bl        #0x1474c
000152f8: adrp      x8, #0x2d0000
000152fc: ldr       x0, [x8, #0x520]
00015300: str       xzr, [x8, #0x520]
00015304: bl        #0x85d1c ; ->_objc_release
00015308: bl        #0x13bc4
0001530c: mov       x29, x29
00015310: bl        #0x85dac ; ->_objc_unsafeClaimAutoreleasedReturnValue
00015314: mov       x0, x19
00015318: bl        #0x87c00 ; ->objc_msgSend$isOn
0001531c: adrp      x8, #0xa8000
00015320: add       x8, x8, #0x878 ; GOT->___CFConstantStringClassReference
00015324: adrp      x9, #0xa8000
00015328: add       x9, x9, #0x858 ; GOT->___CFConstantStringClassReference
0001532c: cmp       w0, #0
00015330: csel      x2, x9, x8, ne
00015334: mov       x0, x20
00015338: bl        #0x88f20 ; ->objc_msgSend$showHint:
0001533c: mov       x0, x21
00015340: bl        #0x85d1c ; ->_objc_release
00015344: mov       x0, x19
00015348: ldp       x29, x30, [sp, #0x30]
0001534c: ldp       x20, x19, [sp, #0x20]
00015350: ldp       x22, x21, [sp, #0x10]
00015354: ldp       x24, x23, [sp], #0x40
00015358: b         #0x85d1c ; ->_objc_release
0001535c: adrp      x0, #0x2d0000
00015360: add       x0, x0, #0x790
00015364: adrp      x1, #0xa0000
00015368: add       x1, x1, #0x6b0 ; GOT->__NSConcreteGlobalBlock
0001536c: bl        #0x85b78 ; ->_dispatch_once
00015370: b         #0x152d4
00015374: b         #0x15390
00015378: b         #0x153ac
0001537c: mov       x23, x1
00015380: mov       x20, x0
00015384: mov       x0, x22
00015388: bl        #0x85d1c ; ->_objc_release
0001538c: b         #0x153b4
00015390: mov       x23, x1
00015394: mov       x20, x0
00015398: mov       x0, x22
0001539c: b         #0x153b8
000153a0: mov       x23, x1
000153a4: mov       x20, x0
000153a8: b         #0x153bc
000153ac: mov       x23, x1
000153b0: mov       x20, x0
000153b4: mov       x0, x21
000153b8: bl        #0x85d1c ; ->_objc_release
000153bc: cmp       w23, #1
000153c0: b.ne      #0x153d4
000153c4: mov       x0, x20
000153c8: bl        #0x85cb0 ; ->_objc_begin_catch
000153cc: bl        #0x85cbc ; ->_objc_end_catch
000153d0: b         #0x15344
000153d4: mov       x0, x19
000153d8: bl        #0x85d1c ; ->_objc_release
000153dc: mov       x0, x20
000153e0: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x1560c size=0x264 +[ConfigHandler onNoDispatchSwitchChanged:] =====
0001560c: stp       x24, x23, [sp, #-0x40]!
00015610: stp       x22, x21, [sp, #0x10]
00015614: stp       x20, x19, [sp, #0x20]
00015618: stp       x29, x30, [sp, #0x30]
0001561c: add       x29, sp, #0x30
00015620: mov       x19, x2
00015624: mov       x20, x0
00015628: mov       x0, x2
0001562c: bl        #0x85d28 ; ->_objc_retain
00015630: adrp      x21, #0x2d0000
00015634: ldr       x0, [x21, #0x508]
00015638: cbnz      x0, #0x15644
0001563c: bl        #0x27a98
00015640: ldr       x0, [x21, #0x508]
00015644: adrp      x22, #0x2d0000
00015648: ldr       x23, [x22, #0xf38]
0001564c: bl        #0x873c0 ; ->objc_msgSend$count
00015650: cmp       x23, x0
00015654: b.hs      #0x15694
00015658: ldr       x0, [x21, #0x508]
0001565c: ldr       x2, [x22, #0xf38]
00015660: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00015664: mov       x29, x29
00015668: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001566c: mov       x21, x0
00015670: adrp      x2, #0xa9000
00015674: add       x2, x2, #0xd98 ; @" config"
00015678: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001567c: mov       x29, x29
00015680: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00015684: mov       x23, x0
00015688: mov       x0, x21
0001568c: bl        #0x85d1c ; ->_objc_release
00015690: b         #0x15698
00015694: mov       x23, #0
00015698: mov       x0, x23
0001569c: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
000156a0: mov       x22, x0
000156a4: cbz       x0, #0x156b8
000156a8: mov       x0, x22
000156ac: bl        #0x85d28 ; ->_objc_retain
000156b0: mov       x21, x22
000156b4: b         #0x156c8
000156b8: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
000156bc: mov       x29, x29
000156c0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000156c4: mov       x21, x0
000156c8: mov       x0, x22
000156cc: bl        #0x85d1c ; ->_objc_release
000156d0: mov       x0, x23
000156d4: bl        #0x85d1c ; ->_objc_release
000156d8: mov       x0, x19
000156dc: bl        #0x87c00 ; ->objc_msgSend$isOn
000156e0: mov       x2, x0
000156e4: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
000156e8: mov       x29, x29
000156ec: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000156f0: mov       x23, x0
000156f4: adrp      x8, #0x2d0000
000156f8: ldr       x8, [x8, #0x7c0]
000156fc: cmn       x8, #1
00015700: b.ne      #0x157e0
00015704: adrp      x8, #0x2d0000
00015708: ldr       x3, [x8, #0x7b8]
0001570c: mov       x0, x21
00015710: mov       x2, x23
00015714: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00015718: mov       x0, x23
0001571c: bl        #0x85d1c ; ->_objc_release
00015720: mov       x0, x21
00015724: bl        #0x1474c
00015728: adrp      x8, #0x2d0000
0001572c: ldr       x0, [x8, #0x520]
00015730: str       xzr, [x8, #0x520]
00015734: bl        #0x85d1c ; ->_objc_release
00015738: bl        #0x13bc4
0001573c: mov       x29, x29
00015740: bl        #0x85dac ; ->_objc_unsafeClaimAutoreleasedReturnValue
00015744: bl        #0x86a00
00015748: mov       x29, x29
0001574c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00015750: mov       x23, x0
00015754: bl        #0x87be0 ; ->objc_msgSend$isLicenseValid
00015758: mov       x22, x0
0001575c: mov       x0, x23
00015760: bl        #0x85d1c ; ->_objc_release
00015764: mov       x0, x19
00015768: bl        #0x87c00 ; ->objc_msgSend$isOn
0001576c: and       w8, w22, w0
00015770: adrp      x23, #0x2d0000
00015774: strb      w8, [x23, #0x7e8]
00015778: mov       x0, x19
0001577c: bl        #0x87c00 ; ->objc_msgSend$isOn
00015780: ldrb      w8, [x23, #0x7e8]
00015784: tbz       w8, #0, #0x15794
00015788: adrp      x2, #0xa8000
0001578c: add       x2, x2, #0x898 ; GOT->___CFConstantStringClassReference
00015790: b         #0x157b8
00015794: mov       x0, x19
00015798: bl        #0x87c00 ; ->objc_msgSend$isOn
0001579c: eor       w8, w22, #1
000157a0: adrp      x9, #0xa8000
000157a4: add       x9, x9, #0x8d8 ; GOT->___CFConstantStringClassReference
000157a8: adrp      x10, #0xa8000
000157ac: add       x10, x10, #0x8b8 ; GOT->___CFConstantStringClassReference
000157b0: tst       w0, w8
000157b4: csel      x2, x10, x9, ne
000157b8: mov       x0, x20
000157bc: bl        #0x88f20 ; ->objc_msgSend$showHint:
000157c0: mov       x0, x21
000157c4: bl        #0x85d1c ; ->_objc_release
000157c8: mov       x0, x19
000157cc: ldp       x29, x30, [sp, #0x30]
000157d0: ldp       x20, x19, [sp, #0x20]
000157d4: ldp       x22, x21, [sp, #0x10]
000157d8: ldp       x24, x23, [sp], #0x40
000157dc: b         #0x85d1c ; ->_objc_release
000157e0: adrp      x0, #0x2d0000
000157e4: add       x0, x0, #0x7c0
000157e8: adrp      x1, #0xa0000
000157ec: add       x1, x1, #0x6f0 ; GOT->__NSConcreteGlobalBlock
000157f0: bl        #0x85b78 ; ->_dispatch_once
000157f4: b         #0x15704
000157f8: b         #0x15818
000157fc: b         #0x15838
00015800: b         #0x15804
00015804: mov       x22, x1
00015808: mov       x20, x0
0001580c: mov       x0, x23
00015810: bl        #0x85d1c ; ->_objc_release
00015814: b         #0x15840
00015818: mov       x22, x1
0001581c: mov       x20, x0
00015820: mov       x0, x23
00015824: b         #0x15844
00015828: mov       x22, x1
0001582c: mov       x20, x0
00015830: b         #0x15848
00015834: b         #0x15838
00015838: mov       x22, x1
0001583c: mov       x20, x0
00015840: mov       x0, x21
00015844: bl        #0x85d1c ; ->_objc_release
00015848: cmp       w22, #1
0001584c: b.ne      #0x15860
00015850: mov       x0, x20
00015854: bl        #0x85cb0 ; ->_objc_begin_catch
00015858: bl        #0x85cbc ; ->_objc_end_catch
0001585c: b         #0x157c8
00015860: mov       x0, x19
00015864: bl        #0x85d1c ; ->_objc_release
00015868: mov       x0, x20
0001586c: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x15aa0 size=0x208 +[ConfigHandler onHelpGrabSwitchChanged:] =====
00015aa0: stp       x24, x23, [sp, #-0x40]!
00015aa4: stp       x22, x21, [sp, #0x10]
00015aa8: stp       x20, x19, [sp, #0x20]
00015aac: stp       x29, x30, [sp, #0x30]
00015ab0: add       x29, sp, #0x30
00015ab4: mov       x19, x2
00015ab8: mov       x20, x0
00015abc: mov       x0, x2
00015ac0: bl        #0x85d28 ; ->_objc_retain
00015ac4: adrp      x21, #0x2d0000
00015ac8: ldr       x0, [x21, #0x508]
00015acc: cbnz      x0, #0x15ad8
00015ad0: bl        #0x27a98
00015ad4: ldr       x0, [x21, #0x508]
00015ad8: adrp      x22, #0x2d0000
00015adc: ldr       x23, [x22, #0xf38]
00015ae0: bl        #0x873c0 ; ->objc_msgSend$count
00015ae4: cmp       x23, x0
00015ae8: b.hs      #0x15b28
00015aec: ldr       x0, [x21, #0x508]
00015af0: ldr       x2, [x22, #0xf38]
00015af4: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00015af8: mov       x29, x29
00015afc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00015b00: mov       x21, x0
00015b04: adrp      x2, #0xa9000
00015b08: add       x2, x2, #0xd98 ; @" config"
00015b0c: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00015b10: mov       x29, x29
00015b14: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00015b18: mov       x22, x0
00015b1c: mov       x0, x21
00015b20: bl        #0x85d1c ; ->_objc_release
00015b24: b         #0x15b2c
00015b28: mov       x22, #0
00015b2c: mov       x0, x22
00015b30: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
00015b34: mov       x23, x0
00015b38: cbz       x0, #0x15b4c
00015b3c: mov       x0, x23
00015b40: bl        #0x85d28 ; ->_objc_retain
00015b44: mov       x21, x23
00015b48: b         #0x15b5c
00015b4c: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
00015b50: mov       x29, x29
00015b54: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00015b58: mov       x21, x0
00015b5c: mov       x0, x23
00015b60: bl        #0x85d1c ; ->_objc_release
00015b64: mov       x0, x22
00015b68: bl        #0x85d1c ; ->_objc_release
00015b6c: mov       x0, x19
00015b70: bl        #0x87c00 ; ->objc_msgSend$isOn
00015b74: mov       x2, x0
00015b78: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
00015b7c: mov       x29, x29
00015b80: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00015b84: mov       x22, x0
00015b88: adrp      x8, #0x2d0000
00015b8c: ldr       x8, [x8, #0x7f8]
00015b90: cmn       x8, #1
00015b94: b.ne      #0x15c20
00015b98: adrp      x8, #0x2d0000
00015b9c: ldr       x3, [x8, #0x7f0]
00015ba0: mov       x0, x21
00015ba4: mov       x2, x22
00015ba8: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00015bac: mov       x0, x22
00015bb0: bl        #0x85d1c ; ->_objc_release
00015bb4: mov       x0, x21
00015bb8: bl        #0x1474c
00015bbc: adrp      x8, #0x2d0000
00015bc0: ldr       x0, [x8, #0x520]
00015bc4: str       xzr, [x8, #0x520]
00015bc8: bl        #0x85d1c ; ->_objc_release
00015bcc: bl        #0x13bc4
00015bd0: mov       x29, x29
00015bd4: bl        #0x85dac ; ->_objc_unsafeClaimAutoreleasedReturnValue
00015bd8: mov       x0, x19
00015bdc: bl        #0x87c00 ; ->objc_msgSend$isOn
00015be0: adrp      x8, #0xa8000
00015be4: add       x8, x8, #0x918 ; GOT->___CFConstantStringClassReference
00015be8: adrp      x9, #0xa8000
00015bec: add       x9, x9, #0x8f8 ; GOT->___CFConstantStringClassReference
00015bf0: cmp       w0, #0
00015bf4: csel      x2, x9, x8, ne
00015bf8: mov       x0, x20
00015bfc: bl        #0x88f20 ; ->objc_msgSend$showHint:
00015c00: mov       x0, x21
00015c04: bl        #0x85d1c ; ->_objc_release
00015c08: mov       x0, x19
00015c0c: ldp       x29, x30, [sp, #0x30]
00015c10: ldp       x20, x19, [sp, #0x20]
00015c14: ldp       x22, x21, [sp, #0x10]
00015c18: ldp       x24, x23, [sp], #0x40
00015c1c: b         #0x85d1c ; ->_objc_release
00015c20: adrp      x0, #0x2d0000
00015c24: add       x0, x0, #0x7f8
00015c28: adrp      x1, #0xa0000
00015c2c: add       x1, x1, #0x730 ; GOT->__NSConcreteGlobalBlock
00015c30: bl        #0x85b78 ; ->_dispatch_once
00015c34: b         #0x15b98
00015c38: b         #0x15c54
00015c3c: b         #0x15c70
00015c40: mov       x23, x1
00015c44: mov       x20, x0
00015c48: mov       x0, x22
00015c4c: bl        #0x85d1c ; ->_objc_release
00015c50: b         #0x15c78
00015c54: mov       x23, x1
00015c58: mov       x20, x0
00015c5c: mov       x0, x22
00015c60: b         #0x15c7c
00015c64: mov       x23, x1
00015c68: mov       x20, x0
00015c6c: b         #0x15c80
00015c70: mov       x23, x1
00015c74: mov       x20, x0
00015c78: mov       x0, x21
00015c7c: bl        #0x85d1c ; ->_objc_release
00015c80: cmp       w23, #1
00015c84: b.ne      #0x15c98
00015c88: mov       x0, x20
00015c8c: bl        #0x85cb0 ; ->_objc_begin_catch
00015c90: bl        #0x85cbc ; ->_objc_end_catch
00015c94: b         #0x15c08
00015c98: mov       x0, x19
00015c9c: bl        #0x85d1c ; ->_objc_release
00015ca0: mov       x0, x20
00015ca4: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x15e68 size=0x1c +[ConfigHandler onNewDevFloatTapped:] =====
00015e68: stp       x29, x30, [sp, #-0x10]!
00015e6c: mov       x29, sp
00015e70: bl        #0x15e84
00015e74: adrp      x2, #0xa8000
00015e78: add       x2, x2, #0x938 ; @" 	c"
00015e7c: ldp       x29, x30, [sp], #0x10
00015e80: b         #0x86a60

; ===== FUNCTION 0x16bac size=0x74 +[ConfigHandler onNewDeviceSwitchChanged:] =====
00016bac: stp       x20, x19, [sp, #-0x20]!
00016bb0: stp       x29, x30, [sp, #0x10]
00016bb4: add       x29, sp, #0x10
00016bb8: mov       x19, x2
00016bbc: mov       x20, x0
00016bc0: mov       x0, x2
00016bc4: bl        #0x85d28 ; ->_objc_retain
00016bc8: cbz       x19, #0x16bd8
00016bcc: mov       x0, x19
00016bd0: bl        #0x87c00 ; ->objc_msgSend$isOn
00016bd4: tbz       w0, #0, #0x16bfc
00016bd8: mov       x0, x19
00016bdc: mov       w2, #0
00016be0: mov       w3, #1
00016be4: bl        #0x88a80 ; ->objc_msgSend$setOn:animated:
00016be8: bl        #0x15e84
00016bec: adrp      x2, #0xa8000
00016bf0: add       x2, x2, #0x938 ; @" 	c"
00016bf4: mov       x0, x20
00016bf8: bl        #0x88f20 ; ->objc_msgSend$showHint:
00016bfc: mov       x0, x19
00016c00: ldp       x29, x30, [sp, #0x10]
00016c04: ldp       x20, x19, [sp], #0x20
00016c08: b         #0x85d1c ; ->_objc_release
00016c0c: mov       x20, x0
00016c10: mov       x0, x19
00016c14: bl        #0x85d1c ; ->_objc_release
00016c18: mov       x0, x20
00016c1c: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x16c20 size=0x1b4 +[ConfigHandler onSoundSwitchChanged:] =====
00016c20: stp       x24, x23, [sp, #-0x40]!
00016c24: stp       x22, x21, [sp, #0x10]
00016c28: stp       x20, x19, [sp, #0x20]
00016c2c: stp       x29, x30, [sp, #0x30]
00016c30: add       x29, sp, #0x30
00016c34: mov       x19, x2
00016c38: mov       x0, x2
00016c3c: bl        #0x85d28 ; ->_objc_retain
00016c40: bl        #0x863e0
00016c44: mov       x29, x29
00016c48: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00016c4c: cbz       x0, #0x16cf4
00016c50: mov       x20, x0
00016c54: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
00016c58: mov       x21, x0
00016c5c: mov       x0, x19
00016c60: bl        #0x87c00 ; ->objc_msgSend$isOn
00016c64: mov       x2, x0
00016c68: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
00016c6c: mov       x29, x29
00016c70: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00016c74: mov       x22, x0
00016c78: adrp      x8, #0x2d0000
00016c7c: ldr       x8, [x8, #0x820]
00016c80: cmn       x8, #1
00016c84: b.ne      #0x16d74
00016c88: adrp      x8, #0x2d0000
00016c8c: ldr       x3, [x8, #0x818]
00016c90: mov       x0, x21
00016c94: mov       x2, x22
00016c98: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00016c9c: mov       x0, x22
00016ca0: bl        #0x85d1c ; ->_objc_release
00016ca4: mov       x0, x21
00016ca8: bl        #0x1474c
00016cac: mov       x0, x19
00016cb0: bl        #0x87c00 ; ->objc_msgSend$isOn
00016cb4: mov       x0, x19
00016cb8: bl        #0x87c00 ; ->objc_msgSend$isOn
00016cbc: cbz       w0, #0x16cdc
00016cc0: adrp      x22, #0x2d0000
00016cc4: ldr       x8, [x22, #0x5b8]
00016cc8: cbz       x8, #0x16d10
00016ccc: bl        #0x16f90
00016cd0: adrp      x2, #0xa8000
00016cd4: add       x2, x2, #0x958 ; GOT->___CFConstantStringClassReference
00016cd8: b         #0x16ce4
00016cdc: adrp      x2, #0xa8000
00016ce0: add       x2, x2, #0x978 ; GOT->___CFConstantStringClassReference
00016ce4: bl        #0x86a60
00016ce8: mov       x0, x21
00016cec: bl        #0x85d1c ; ->_objc_release
00016cf0: mov       x0, x20
00016cf4: bl        #0x85d1c ; ->_objc_release
00016cf8: mov       x0, x19
00016cfc: ldp       x29, x30, [sp, #0x30]
00016d00: ldp       x20, x19, [sp, #0x20]
00016d04: ldp       x22, x21, [sp, #0x10]
00016d08: ldp       x24, x23, [sp], #0x40
00016d0c: b         #0x85d1c ; ->_objc_release
00016d10: adrp      x8, #0xb9000
00016d14: ldr       w3, [x8, #0x604]
00016d18: cbz       w3, #0x16ccc
00016d1c: adrp      x2, #0xb2000
00016d20: add       x2, x2, #0xbf0
00016d24: bl        #0x864a0 ; ->[_OBJC_CLASS_$_NSData dataWithBytes:length:]
00016d28: mov       x29, x29
00016d2c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00016d30: adrp      x23, #0x2d1000
00016d34: ldr       x8, [x23, #0x390]
00016d38: str       x0, [x23, #0x390]
00016d3c: mov       x0, x8
00016d40: bl        #0x85d1c ; ->_objc_release
00016d44: ldr       x0, [x23, #0x390]
00016d48: cbz       x0, #0x16ccc
00016d4c: bl        #0x87ce0 ; ->objc_msgSend$length
00016d50: cbz       x0, #0x16ccc
00016d54: ldr       x0, [x22, #0x5b8]
00016d58: adrp      x8, #0xa9000
00016d5c: add       x8, x8, #0xf18 ; @" (builtin)"
00016d60: str       x8, [x22, #0x5b8]
00016d64: bl        #0x85d1c ; ->_objc_release
00016d68: ldr       x0, [x23, #0x390]
00016d6c: bl        #0x87ce0 ; ->objc_msgSend$length
00016d70: b         #0x16ccc
00016d74: adrp      x0, #0x2d0000
00016d78: add       x0, x0, #0x820
00016d7c: adrp      x1, #0xa0000
00016d80: add       x1, x1, #0x770 ; GOT->__NSConcreteGlobalBlock
00016d84: bl        #0x85b78 ; ->_dispatch_once
00016d88: b         #0x16c88
00016d8c: mov       x1, x22
00016d90: mov       x22, x0
00016d94: mov       x0, x1
00016d98: bl        #0x85d1c ; ->_objc_release
00016d9c: b         #0x16db4
00016da0: mov       x22, x0
00016da4: b         #0x16dbc
00016da8: mov       x22, x0
00016dac: b         #0x16dc4
00016db0: mov       x22, x0
00016db4: mov       x0, x21
00016db8: bl        #0x85d1c ; ->_objc_release
00016dbc: mov       x0, x20
00016dc0: bl        #0x85d1c ; ->_objc_release
00016dc4: mov       x0, x19
00016dc8: bl        #0x85d1c ; ->_objc_release
00016dcc: mov       x0, x22
00016dd0: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x17114 size=0xd8 +[ConfigHandler onGrabLimitFieldChanged:] =====
00017114: sub       sp, sp, #0x30
00017118: stp       x20, x19, [sp, #0x10]
0001711c: stp       x29, x30, [sp, #0x20]
00017120: add       x29, sp, #0x20
00017124: mov       x0, x2
00017128: bl        #0x89200 ; ->objc_msgSend$text
0001712c: mov       x29, x29
00017130: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017134: mov       x19, x0
00017138: bl        #0x87ae0 ; ->objc_msgSend$integerValue
0001713c: mov       x20, x0
00017140: mov       x0, x19
00017144: bl        #0x85d1c ; ->_objc_release
00017148: adrp      x8, #0x2d0000
0001714c: ldr       x0, [x8, #0x5a0]
00017150: mov       w2, #0x320
00017154: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00017158: mov       x29, x29
0001715c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017160: mov       x19, x0
00017164: cbz       x0, #0x171ac
00017168: cmp       x20, #1
0001716c: csinc     x8, x20, xzr, gt
00017170: cmp       x8, #0x32
00017174: mov       w9, #0x32
00017178: csel      x8, x8, x9, lt
0001717c: str       x8, [sp]
00017180: adrp      x2, #0xa8000
00017184: add       x2, x2, #0x998 ; GOT->___CFConstantStringClassReference
00017188: bl        #0x86b20 ; ->[_OBJC_CLASS_$_NSString stringWithFormat:]
0001718c: mov       x29, x29
00017190: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017194: mov       x20, x0
00017198: mov       x0, x19
0001719c: mov       x2, x20
000171a0: bl        #0x88cc0 ; ->objc_msgSend$setText:
000171a4: mov       x0, x20
000171a8: bl        #0x85d1c ; ->_objc_release
000171ac: mov       x0, x19
000171b0: ldp       x29, x30, [sp, #0x20]
000171b4: ldp       x20, x19, [sp, #0x10]
000171b8: add       sp, sp, #0x30
000171bc: b         #0x85d1c ; ->_objc_release
000171c0: mov       x1, x20
000171c4: mov       x20, x0
000171c8: mov       x0, x1
000171cc: bl        #0x85d1c ; ->_objc_release
000171d0: b         #0x171dc
000171d4: b         #0x171d8
000171d8: mov       x20, x0
000171dc: mov       x0, x19
000171e0: bl        #0x85d1c ; ->_objc_release
000171e4: mov       x0, x20
000171e8: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x171ec size=0x2e4 +[ConfigHandler onSpeedSliderChanged:] =====
000171ec: sub       sp, sp, #0x90
000171f0: stp       d9, d8, [sp, #0x30]
000171f4: stp       x26, x25, [sp, #0x40]
000171f8: stp       x24, x23, [sp, #0x50]
000171fc: stp       x22, x21, [sp, #0x60]
00017200: stp       x20, x19, [sp, #0x70]
00017204: stp       x29, x30, [sp, #0x80]
00017208: add       x29, sp, #0x80
0001720c: mov       x19, x2
00017210: mov       x0, x2
00017214: bl        #0x85d28 ; ->_objc_retain
00017218: mov       x0, x19
0001721c: bl        #0x89380 ; ->objc_msgSend$value
00017220: mov       v8.16b, v0.16b
00017224: adrp      x8, #0xa8000
00017228: add       x8, x8, #0x9d8 ; @" slow"
0001722c: adrp      x9, #0xa8000
00017230: add       x9, x9, #0x9b8 ; @" fast"
00017234: fmov      s0, #0.50000000
00017238: fcmp      s8, s0
0001723c: csel      x20, x9, x8, mi
00017240: mov       x0, x20
00017244: bl        #0x85d28 ; ->_objc_retain
00017248: bl        #0x85d28 ; ->_objc_retain
0001724c: adrp      x25, #0xb9000
00017250: ldr       x0, [x25, #0x608] ; "xt
"
00017254: str       x20, [x25, #0x608] ; "xt
"
00017258: bl        #0x85d1c ; ->_objc_release
0001725c: bl        #0x863e0
00017260: mov       x29, x29
00017264: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017268: mov       x21, x0
0001726c: cbz       x0, #0x1727c
00017270: mov       x0, x21
00017274: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
00017278: b         #0x17288
0001727c: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
00017280: mov       x29, x29
00017284: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017288: mov       x22, x0
0001728c: adrp      x8, #0x2d0000
00017290: ldr       x8, [x8, #0x850]
00017294: cmn       x8, #1
00017298: b.ne      #0x1743c
0001729c: adrp      x8, #0x2d0000
000172a0: ldr       x3, [x8, #0x848]
000172a4: mov       x0, x22
000172a8: mov       x2, x20
000172ac: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
000172b0: mov       x0, x22
000172b4: bl        #0x1474c
000172b8: mov       x0, x19
000172bc: bl        #0x89160 ; ->objc_msgSend$superview
000172c0: mov       x29, x29
000172c4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000172c8: mov       x23, x0
000172cc: mov       w2, #0x2bd
000172d0: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
000172d4: mov       x29, x29
000172d8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000172dc: mov       x24, x0
000172e0: cbz       x0, #0x17308
000172e4: adrp      x8, #0xa8000
000172e8: add       x8, x8, #0xa18 ; @" ba3"
000172ec: adrp      x9, #0xa8000
000172f0: add       x9, x9, #0x9f8 ; GOT->___CFConstantStringClassReference
000172f4: fmov      s0, #0.50000000
000172f8: fcmp      s8, s0
000172fc: csel      x2, x9, x8, mi
00017300: mov       x0, x24
00017304: bl        #0x88cc0 ; ->objc_msgSend$setText:
00017308: adrp      x8, #0x2d0000
0001730c: ldrb      w8, [x8, #0x6a8]
00017310: cmp       w8, #1
00017314: b.ne      #0x173cc
00017318: ldr       x0, [x25, #0x608] ; "xt
"
0001731c: adrp      x2, #0xa8000
00017320: add       x2, x2, #0x9b8 ; @" fast"
00017324: bl        #0x87b60 ; ->objc_msgSend$isEqualToString:
00017328: mov       x25, x0
0001732c: cmp       w0, #0
00017330: mov       w8, #0x3e9
00017334: mov       w9, #0x259
00017338: csel      w0, w9, w8, ne
0001733c: bl        #0x85adc ; ->_arc4random_uniform
00017340: cmp       w25, #0
00017344: fmov      d0, #3.00000000
00017348: fmov      d1, #2.00000000
0001734c: fcsel     d0, d1, d0, ne
00017350: ucvtf     d1, w0
00017354: mov       x8, #0x400000000000
00017358: movk      x8, #0x408f, lsl #48
0001735c: fmov      d2, x8
00017360: fdiv      d1, d1, d2
00017364: fadd      d0, d0, d1
00017368: adrp      x8, #0x2d1000
0001736c: ldr       w9, [x8, #0x8f4]
00017370: add       w25, w9, #1
00017374: str       w25, [x8, #0x8f4]
00017378: mov       x8, #0xcd6500000000
0001737c: movk      x8, #0x41cd, lsl #48
00017380: fmov      d1, x8
00017384: fmul      d0, d0, d1
00017388: fcvtzs    x1, d0
0001738c: mov       x0, #0
00017390: bl        #0x85b84 ; ->_dispatch_time
00017394: adrp      x8, #0xac000
00017398: ldr       x8, [x8, #0xa38] ; "j"
0001739c: mov       w9, #-0x40000000
000173a0: adrp      x10, #0x38000
000173a4: add       x10, x10, #0x950
000173a8: stp       x8, x9, [sp, #8]
000173ac: adrp      x8, #0xa2000
000173b0: add       x8, x8, #0x950
000173b4: stp       x10, x8, [sp, #0x18]
000173b8: str       w25, [sp, #0x28]
000173bc: adrp      x1, #0xac000
000173c0: ldr       x1, [x1, #0xa60] ; "o"
000173c4: add       x2, sp, #8
000173c8: bl        #0x85b54 ; ->_dispatch_after
000173cc: adrp      x8, #0xa8000
000173d0: add       x8, x8, #0xa58 ; GOT->___CFConstantStringClassReference
000173d4: adrp      x9, #0xa8000
000173d8: add       x9, x9, #0xa38 ; GOT->___CFConstantStringClassReference
000173dc: fmov      s0, #0.50000000
000173e0: fcmp      s8, s0
000173e4: csel      x2, x9, x8, mi
000173e8: bl        #0x86a60
000173ec: mov       x0, x24
000173f0: bl        #0x85d1c ; ->_objc_release
000173f4: mov       x0, x23
000173f8: bl        #0x85d1c ; ->_objc_release
000173fc: mov       x0, x22
00017400: bl        #0x85d1c ; ->_objc_release
00017404: mov       x0, x21
00017408: bl        #0x85d1c ; ->_objc_release
0001740c: mov       x0, x20
00017410: bl        #0x85d1c ; ->_objc_release
00017414: mov       x0, x19
00017418: bl        #0x85d1c ; ->_objc_release
0001741c: ldp       x29, x30, [sp, #0x80]
00017420: ldp       x20, x19, [sp, #0x70]
00017424: ldp       x22, x21, [sp, #0x60]
00017428: ldp       x24, x23, [sp, #0x50]
0001742c: ldp       x26, x25, [sp, #0x40]
00017430: ldp       d9, d8, [sp, #0x30]
00017434: add       sp, sp, #0x90
00017438: ret       
0001743c: adrp      x0, #0x2d0000
00017440: add       x0, x0, #0x850
00017444: adrp      x1, #0xa0000
00017448: add       x1, x1, #0x7b0 ; GOT->__NSConcreteGlobalBlock
0001744c: bl        #0x85b78 ; ->_dispatch_once
00017450: b         #0x1729c
00017454: mov       x25, x0
00017458: b         #0x174b0
0001745c: mov       x25, x0
00017460: b         #0x174b0
00017464: mov       x25, x0
00017468: b         #0x174a0
0001746c: mov       x25, x0
00017470: b         #0x174a8
00017474: mov       x25, x0
00017478: b         #0x174a8
0001747c: mov       x25, x0
00017480: b         #0x174a8
00017484: mov       x25, x0
00017488: b         #0x174b8
0001748c: mov       x25, x0
00017490: b         #0x174c0
00017494: mov       x25, x0
00017498: mov       x0, x24
0001749c: bl        #0x85d1c ; ->_objc_release
000174a0: mov       x0, x23
000174a4: bl        #0x85d1c ; ->_objc_release
000174a8: mov       x0, x22
000174ac: bl        #0x85d1c ; ->_objc_release
000174b0: mov       x0, x21
000174b4: bl        #0x85d1c ; ->_objc_release
000174b8: mov       x0, x20
000174bc: bl        #0x85d1c ; ->_objc_release
000174c0: mov       x0, x19
000174c4: bl        #0x85d1c ; ->_objc_release
000174c8: mov       x0, x25
000174cc: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x176f0 size=0x190c +[ConfigHandler saveConfig:] =====
000176f0: stp       d9, d8, [sp, #-0x70]!
000176f4: stp       x28, x27, [sp, #0x10]
000176f8: stp       x26, x25, [sp, #0x20]
000176fc: stp       x24, x23, [sp, #0x30]
00017700: stp       x22, x21, [sp, #0x40]
00017704: stp       x20, x19, [sp, #0x50]
00017708: stp       x29, x30, [sp, #0x60]
0001770c: add       x29, sp, #0x60
00017710: sub       sp, sp, #0x450
00017714: mov       x0, x2
00017718: adrp      x8, #0xac000
0001771c: ldr       x8, [x8, #0xa58] ; "n"
00017720: ldr       x8, [x8]
00017724: stur      x8, [x29, #-0x70]
00017728: str       x2, [sp, #0x30]
0001772c: bl        #0x85d28 ; ->_objc_retain
00017730: adrp      x8, #0x2d0000
00017734: ldr       x0, [x8, #0x5a0]
00017738: cbz       x0, #0x18878
0001773c: movi      v0.16b, #0
00017740: stp       q0, q0, [sp, #0x150]
00017744: stp       q0, q0, [sp, #0x130]
00017748: bl        #0x89140 ; ->objc_msgSend$subviews
0001774c: mov       x29, x29
00017750: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017754: mov       x20, x0
00017758: bl        #0x876a0 ; ->objc_msgSend$firstObject
0001775c: mov       x29, x29
00017760: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017764: mov       x21, x0
00017768: bl        #0x89140 ; ->objc_msgSend$subviews
0001776c: mov       x29, x29
00017770: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017774: mov       x28, x0
00017778: mov       x0, x21
0001777c: bl        #0x85d1c ; ->_objc_release
00017780: mov       x0, x20
00017784: bl        #0x85d1c ; ->_objc_release
00017788: add       x2, sp, #0x130
0001778c: sub       x3, x29, #0xf0
00017790: mov       x0, x28
00017794: mov       w4, #0x10
00017798: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
0001779c: mov       x20, x0
000177a0: cbz       x0, #0x18870
000177a4: ldr       x8, [sp, #0x140]
000177a8: ldr       x21, [x8]
000177ac: mov       x22, #0
000177b0: ldr       x8, [sp, #0x140]
000177b4: ldr       x8, [x8]
000177b8: cmp       x8, x21
000177bc: b.eq      #0x177c8
000177c0: mov       x0, x28
000177c4: bl        #0x85cc8 ; ->_objc_enumerationMutation
000177c8: ldr       x8, [sp, #0x138]
000177cc: ldr       x23, [x8, x22, lsl #3]
000177d0: bl        #0x86320 ; ->[_OBJC_CLASS_$_UIScrollView class]
000177d4: mov       x2, x0
000177d8: mov       x0, x23
000177dc: bl        #0x87bc0 ; ->objc_msgSend$isKindOfClass:
000177e0: tbnz      w0, #0, #0x17810
000177e4: add       x22, x22, #1
000177e8: cmp       x20, x22
000177ec: b.ne      #0x177b0
000177f0: add       x2, sp, #0x130
000177f4: sub       x3, x29, #0xf0
000177f8: mov       x0, x28
000177fc: mov       w4, #0x10
00017800: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00017804: mov       x20, x0
00017808: cbnz      x0, #0x177ac
0001780c: b         #0x18870
00017810: mov       x0, x23
00017814: bl        #0x85d28 ; ->_objc_retain
00017818: mov       x0, x28
0001781c: bl        #0x85d1c ; ->_objc_release
00017820: cbz       x23, #0x18878
00017824: adrp      x8, #0x2d0000
00017828: ldr       x8, [x8, #0x880]
0001782c: cmn       x8, #1
00017830: b.ne      #0x188bc
00017834: adrp      x8, #0x2d0000
00017838: ldr       x0, [x8, #0x878]
0001783c: bl        #0x85d28 ; ->_objc_retain
00017840: str       x0, [sp, #0x68]
00017844: str       x0, [sp, #0x350]
00017848: adrp      x8, #0x2d0000
0001784c: ldr       x8, [x8, #0x8b0]
00017850: cmn       x8, #1
00017854: b.ne      #0x188d4
00017858: adrp      x8, #0x2d0000
0001785c: ldr       x0, [x8, #0x8a8]
00017860: bl        #0x85d28 ; ->_objc_retain
00017864: str       x0, [sp, #0x58]
00017868: str       x0, [sp, #0x358]
0001786c: adrp      x8, #0x2d0000
00017870: ldr       x8, [x8, #0x8e0]
00017874: cmn       x8, #1
00017878: b.ne      #0x188ec
0001787c: adrp      x8, #0x2d0000
00017880: ldr       x0, [x8, #0x8d8]
00017884: bl        #0x85d28 ; ->_objc_retain
00017888: str       x0, [sp, #0x50]
0001788c: str       x0, [sp, #0x360]
00017890: adrp      x8, #0x2d0000
00017894: ldr       x8, [x8, #0x910]
00017898: cmn       x8, #1
0001789c: b.ne      #0x18904
000178a0: adrp      x8, #0x2d0000
000178a4: ldr       x0, [x8, #0x908]
000178a8: bl        #0x85d28 ; ->_objc_retain
000178ac: str       x0, [sp, #0x48]
000178b0: str       x0, [sp, #0x368]
000178b4: adrp      x8, #0x2d0000
000178b8: ldr       x8, [x8, #0x948]
000178bc: cmn       x8, #1
000178c0: b.ne      #0x1891c
000178c4: adrp      x8, #0x2d0000
000178c8: ldr       x26, [x8, #0x940]
000178cc: mov       x0, x26
000178d0: bl        #0x85d28 ; ->_objc_retain
000178d4: str       x26, [sp, #0x370]
000178d8: adrp      x8, #0x2d0000
000178dc: ldr       x8, [x8, #0x978]
000178e0: cmn       x8, #1
000178e4: b.ne      #0x18934
000178e8: adrp      x8, #0x2d0000
000178ec: ldr       x27, [x8, #0x970]
000178f0: mov       x0, x27
000178f4: bl        #0x85d28 ; ->_objc_retain
000178f8: str       x27, [sp, #0x378]
000178fc: adrp      x8, #0x2d0000
00017900: ldr       x8, [x8, #0x9a8]
00017904: cmn       x8, #1
00017908: str       x23, [sp, #0x60]
0001790c: b.ne      #0x1894c
00017910: adrp      x8, #0x2d0000
00017914: ldr       x28, [x8, #0x9a0]
00017918: mov       x0, x28
0001791c: bl        #0x85d28 ; ->_objc_retain
00017920: str       x28, [sp, #0x380]
00017924: adrp      x8, #0x2d0000
00017928: ldr       x8, [x8, #0x9d8]
0001792c: cmn       x8, #1
00017930: b.ne      #0x18964
00017934: adrp      x8, #0x2d0000
00017938: ldr       x19, [x8, #0x9d0]
0001793c: mov       x0, x19
00017940: bl        #0x85d28 ; ->_objc_retain
00017944: str       x19, [sp, #0x388]
00017948: adrp      x8, #0x2d0000
0001794c: ldr       x8, [x8, #0xa08]
00017950: cmn       x8, #1
00017954: b.ne      #0x1897c
00017958: adrp      x8, #0x2d0000
0001795c: ldr       x22, [x8, #0xa00]
00017960: mov       x0, x22
00017964: bl        #0x85d28 ; ->_objc_retain
00017968: str       x22, [sp, #0x390]
0001796c: adrp      x8, #0x2d0000
00017970: ldr       x8, [x8, #0xa38]
00017974: cmn       x8, #1
00017978: b.ne      #0x18994
0001797c: adrp      x8, #0x2d0000
00017980: ldr       x23, [x8, #0xa30]
00017984: mov       x0, x23
00017988: bl        #0x85d28 ; ->_objc_retain
0001798c: str       x23, [sp, #0x398]
00017990: adrp      x8, #0x2d0000
00017994: ldr       x8, [x8, #0xa68]
00017998: cmn       x8, #1
0001799c: b.ne      #0x189ac
000179a0: adrp      x8, #0x2d0000
000179a4: ldr       x24, [x8, #0xa60]
000179a8: mov       x0, x24
000179ac: bl        #0x85d28 ; ->_objc_retain
000179b0: str       x24, [sp, #0x3a0]
000179b4: adrp      x8, #0x2d0000
000179b8: ldr       x8, [x8, #0xa98]
000179bc: cmn       x8, #1
000179c0: b.ne      #0x189c4
000179c4: adrp      x8, #0x2d0000
000179c8: ldr       x25, [x8, #0xa90]
000179cc: mov       x0, x25
000179d0: bl        #0x85d28 ; ->_objc_retain
000179d4: str       x25, [sp, #0x3a8]
000179d8: adrp      x8, #0x2d0000
000179dc: ldr       x8, [x8, #0xac8]
000179e0: cmn       x8, #1
000179e4: b.ne      #0x189dc
000179e8: adrp      x8, #0x2d0000
000179ec: ldr       x20, [x8, #0xac0]
000179f0: mov       x0, x20
000179f4: bl        #0x85d28 ; ->_objc_retain
000179f8: str       x20, [sp, #0x3b0]
000179fc: adrp      x8, #0x2d0000
00017a00: ldr       x8, [x8, #0xaf8]
00017a04: cmn       x8, #1
00017a08: b.ne      #0x189f4
00017a0c: adrp      x8, #0x2d0000
00017a10: ldr       x21, [x8, #0xaf0]
00017a14: mov       x0, x21
00017a18: bl        #0x85d28 ; ->_objc_retain
00017a1c: str       x21, [sp, #0x3b8]
00017a20: add       x2, sp, #0x350
00017a24: mov       w3, #0xe
00017a28: bl        #0x86020 ; ->[_OBJC_CLASS_$_NSArray arrayWithObjects:count:]
00017a2c: mov       x29, x29
00017a30: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017a34: str       x0, [sp, #0x38]
00017a38: mov       x0, x21
00017a3c: bl        #0x85d1c ; ->_objc_release
00017a40: mov       x0, x20
00017a44: bl        #0x85d1c ; ->_objc_release
00017a48: mov       x0, x25
00017a4c: bl        #0x85d1c ; ->_objc_release
00017a50: mov       x0, x24
00017a54: bl        #0x85d1c ; ->_objc_release
00017a58: mov       x0, x23
00017a5c: bl        #0x85d1c ; ->_objc_release
00017a60: mov       x0, x22
00017a64: bl        #0x85d1c ; ->_objc_release
00017a68: mov       x0, x19
00017a6c: bl        #0x85d1c ; ->_objc_release
00017a70: mov       x0, x28
00017a74: bl        #0x85d1c ; ->_objc_release
00017a78: mov       x0, x27
00017a7c: bl        #0x85d1c ; ->_objc_release
00017a80: mov       x0, x26
00017a84: bl        #0x85d1c ; ->_objc_release
00017a88: ldr       x0, [sp, #0x48]
00017a8c: bl        #0x85d1c ; ->_objc_release
00017a90: ldr       x0, [sp, #0x50]
00017a94: bl        #0x85d1c ; ->_objc_release
00017a98: ldr       x0, [sp, #0x58]
00017a9c: bl        #0x85d1c ; ->_objc_release
00017aa0: ldr       x0, [sp, #0x68]
00017aa4: bl        #0x85d1c ; ->_objc_release
00017aa8: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
00017aac: mov       x29, x29
00017ab0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017ab4: str       x0, [sp, #0x68]
00017ab8: mov       x19, #0
00017abc: ldr       x28, [sp, #0x60]
00017ac0: ldr       x0, [sp, #0x38]
00017ac4: bl        #0x873c0 ; ->objc_msgSend$count
00017ac8: cmp       x19, x0
00017acc: b.hs      #0x17b88
00017ad0: add       x21, x19, #0x64
00017ad4: mov       x0, x28
00017ad8: mov       x2, x21
00017adc: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00017ae0: mov       x29, x29
00017ae4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017ae8: mov       x19, x0
00017aec: bl        #0x86360 ; ->[_OBJC_CLASS_$_UITextField class]
00017af0: mov       x2, x0
00017af4: mov       x0, x19
00017af8: bl        #0x87bc0 ; ->objc_msgSend$isKindOfClass:
00017afc: mov       x20, x0
00017b00: cbz       w0, #0x17b20
00017b04: mov       x0, x19
00017b08: bl        #0x89200 ; ->objc_msgSend$text
00017b0c: mov       x29, x29
00017b10: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017b14: mov       x25, x0
00017b18: mov       x24, x0
00017b1c: b         #0x17b38
00017b20: mov       x0, x19
00017b24: bl        #0x89200 ; ->objc_msgSend$text
00017b28: mov       x29, x29
00017b2c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017b30: mov       x25, x0
00017b34: mov       x23, x0
00017b38: sub       x21, x21, #0x64
00017b3c: ldr       x0, [sp, #0x38]
00017b40: mov       x2, x21
00017b44: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00017b48: mov       x29, x29
00017b4c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017b50: mov       x26, x0
00017b54: ldr       x0, [sp, #0x68]
00017b58: mov       x2, x25
00017b5c: mov       x3, x26
00017b60: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00017b64: mov       x0, x26
00017b68: bl        #0x85d1c ; ->_objc_release
00017b6c: cmp       w20, #0
00017b70: csel      x0, x24, x23, ne
00017b74: bl        #0x85d1c ; ->_objc_release
00017b78: mov       x0, x19
00017b7c: bl        #0x85d1c ; ->_objc_release
00017b80: add       x19, x21, #1
00017b84: b         #0x17ac0
00017b88: mov       x0, x28
00017b8c: mov       w2, #0x1f4
00017b90: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00017b94: mov       x29, x29
00017b98: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017b9c: mov       x26, x0
00017ba0: cbz       x0, #0x17bfc
00017ba4: mov       x0, x26
00017ba8: bl        #0x89380 ; ->objc_msgSend$value
00017bac: bl        #0x867c0 ; ->[_OBJC_CLASS_$_NSNumber numberWithFloat:]
00017bb0: mov       x29, x29
00017bb4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017bb8: mov       x19, x0
00017bbc: adrp      x8, #0x2d0000
00017bc0: ldr       x8, [x8, #0xb28]
00017bc4: cmn       x8, #1
00017bc8: b.ne      #0x18a0c
00017bcc: adrp      x8, #0x2d0000
00017bd0: ldr       x20, [x8, #0xb20]
00017bd4: mov       x0, x20
00017bd8: bl        #0x85d28 ; ->_objc_retain
00017bdc: ldr       x0, [sp, #0x68]
00017be0: mov       x2, x19
00017be4: mov       x3, x20
00017be8: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00017bec: mov       x0, x20
00017bf0: bl        #0x85d1c ; ->_objc_release
00017bf4: mov       x0, x19
00017bf8: bl        #0x85d1c ; ->_objc_release
00017bfc: mov       x0, x28
00017c00: mov       w2, #0x258
00017c04: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00017c08: mov       x29, x29
00017c0c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017c10: str       x0, [sp, #0x28]
00017c14: cbz       x0, #0x17c74
00017c18: ldr       x0, [sp, #0x28]
00017c1c: bl        #0x87c00 ; ->objc_msgSend$isOn
00017c20: mov       x2, x0
00017c24: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
00017c28: mov       x29, x29
00017c2c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017c30: mov       x19, x0
00017c34: adrp      x8, #0x2d0000
00017c38: ldr       x8, [x8, #0xb58]
00017c3c: cmn       x8, #1
00017c40: b.ne      #0x18a24
00017c44: adrp      x8, #0x2d0000
00017c48: ldr       x20, [x8, #0xb50]
00017c4c: mov       x0, x20
00017c50: bl        #0x85d28 ; ->_objc_retain
00017c54: ldr       x0, [sp, #0x68]
00017c58: mov       x2, x19
00017c5c: mov       x3, x20
00017c60: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00017c64: mov       x0, x20
00017c68: bl        #0x85d1c ; ->_objc_release
00017c6c: mov       x0, x19
00017c70: bl        #0x85d1c ; ->_objc_release
00017c74: mov       x0, x28
00017c78: mov       w2, #0x25a
00017c7c: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00017c80: mov       x29, x29
00017c84: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017c88: str       x0, [sp, #0x20]
00017c8c: cbz       x0, #0x17cec
00017c90: ldr       x0, [sp, #0x20]
00017c94: bl        #0x87c00 ; ->objc_msgSend$isOn
00017c98: mov       x2, x0
00017c9c: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
00017ca0: mov       x29, x29
00017ca4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017ca8: mov       x19, x0
00017cac: adrp      x8, #0x2d0000
00017cb0: ldr       x8, [x8, #0xb88]
00017cb4: cmn       x8, #1
00017cb8: b.ne      #0x18a3c
00017cbc: adrp      x8, #0x2d0000
00017cc0: ldr       x20, [x8, #0xb80]
00017cc4: mov       x0, x20
00017cc8: bl        #0x85d28 ; ->_objc_retain
00017ccc: ldr       x0, [sp, #0x68]
00017cd0: mov       x2, x19
00017cd4: mov       x3, x20
00017cd8: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00017cdc: mov       x0, x20
00017ce0: bl        #0x85d1c ; ->_objc_release
00017ce4: mov       x0, x19
00017ce8: bl        #0x85d1c ; ->_objc_release
00017cec: mov       x0, x28
00017cf0: mov       w2, #0x25b
00017cf4: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00017cf8: mov       x29, x29
00017cfc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017d00: str       x0, [sp, #0x18]
00017d04: cbz       x0, #0x17d64
00017d08: ldr       x0, [sp, #0x18]
00017d0c: bl        #0x87c00 ; ->objc_msgSend$isOn
00017d10: mov       x2, x0
00017d14: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
00017d18: mov       x29, x29
00017d1c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017d20: mov       x19, x0
00017d24: adrp      x8, #0x2d0000
00017d28: ldr       x8, [x8, #0xbb0]
00017d2c: cmn       x8, #1
00017d30: b.ne      #0x18a54
00017d34: adrp      x8, #0x2d0000
00017d38: ldr       x20, [x8, #0xba8]
00017d3c: mov       x0, x20
00017d40: bl        #0x85d28 ; ->_objc_retain
00017d44: ldr       x0, [sp, #0x68]
00017d48: mov       x2, x19
00017d4c: mov       x3, x20
00017d50: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00017d54: mov       x0, x20
00017d58: bl        #0x85d1c ; ->_objc_release
00017d5c: mov       x0, x19
00017d60: bl        #0x85d1c ; ->_objc_release
00017d64: mov       x0, x28
00017d68: mov       w2, #0x25c
00017d6c: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00017d70: mov       x29, x29
00017d74: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017d78: str       x0, [sp, #0x10]
00017d7c: cbz       x0, #0x17ddc
00017d80: ldr       x0, [sp, #0x10]
00017d84: bl        #0x87c00 ; ->objc_msgSend$isOn
00017d88: mov       x2, x0
00017d8c: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
00017d90: mov       x29, x29
00017d94: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017d98: mov       x19, x0
00017d9c: adrp      x8, #0x2d0000
00017da0: ldr       x8, [x8, #0xbe0]
00017da4: cmn       x8, #1
00017da8: b.ne      #0x18a6c
00017dac: adrp      x8, #0x2d0000
00017db0: ldr       x20, [x8, #0xbd8]
00017db4: mov       x0, x20
00017db8: bl        #0x85d28 ; ->_objc_retain
00017dbc: ldr       x0, [sp, #0x68]
00017dc0: mov       x2, x19
00017dc4: mov       x3, x20
00017dc8: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00017dcc: mov       x0, x20
00017dd0: bl        #0x85d1c ; ->_objc_release
00017dd4: mov       x0, x19
00017dd8: bl        #0x85d1c ; ->_objc_release
00017ddc: mov       x0, x28
00017de0: mov       w2, #0x2bc
00017de4: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00017de8: mov       x29, x29
00017dec: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017df0: str       x0, [sp, #8]
00017df4: cbz       x0, #0x17e54
00017df8: ldr       x0, [sp, #8]
00017dfc: bl        #0x89380 ; ->objc_msgSend$value
00017e00: adrp      x8, #0xa8000
00017e04: add       x8, x8, #0x9d8 ; @" slow"
00017e08: adrp      x9, #0xa8000
00017e0c: add       x9, x9, #0x9b8 ; @" fast"
00017e10: fmov      s1, #0.50000000
00017e14: fcmp      s0, s1
00017e18: csel      x19, x9, x8, mi
00017e1c: adrp      x8, #0x2d0000
00017e20: ldr       x8, [x8, #0xc10]
00017e24: cmn       x8, #1
00017e28: b.ne      #0x18a84
00017e2c: adrp      x8, #0x2d0000
00017e30: ldr       x20, [x8, #0xc08]
00017e34: mov       x0, x20
00017e38: bl        #0x85d28 ; ->_objc_retain
00017e3c: ldr       x0, [sp, #0x68]
00017e40: mov       x2, x19
00017e44: mov       x3, x20
00017e48: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00017e4c: mov       x0, x20
00017e50: bl        #0x85d1c ; ->_objc_release
00017e54: adrp      x24, #0x2d0000
00017e58: ldr       x0, [x24, #0x508]
00017e5c: cbnz      x0, #0x17e68
00017e60: bl        #0x27a98
00017e64: ldr       x0, [x24, #0x508]
00017e68: adrp      x25, #0x2d0000
00017e6c: ldr       x19, [x25, #0xf38]
00017e70: bl        #0x873c0 ; ->objc_msgSend$count
00017e74: cmp       x19, x0
00017e78: b.hs      #0x17ebc
00017e7c: ldr       x0, [x24, #0x508]
00017e80: ldr       x2, [x25, #0xf38]
00017e84: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00017e88: mov       x29, x29
00017e8c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017e90: mov       x19, x0
00017e94: adrp      x2, #0xa9000
00017e98: add       x2, x2, #0xd98 ; @" config"
00017e9c: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00017ea0: mov       x29, x29
00017ea4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017ea8: mov       x20, x0
00017eac: mov       x0, x19
00017eb0: bl        #0x85d1c ; ->_objc_release
00017eb4: mov       x0, x20
00017eb8: b         #0x17ec0
00017ebc: mov       x0, #0
00017ec0: movi      v0.16b, #0
00017ec4: stp       q0, q0, [sp, #0x110]
00017ec8: stp       q0, q0, [sp, #0xf0]
00017ecc: bl        #0x85d28 ; ->_objc_retain
00017ed0: add       x2, sp, #0xf0
00017ed4: add       x3, sp, #0x2d0
00017ed8: str       x0, [sp, #0x50]
00017edc: mov       w4, #0x10
00017ee0: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00017ee4: mov       x19, x0
00017ee8: cbz       x0, #0x17f98
00017eec: ldr       x8, [sp, #0x100]
00017ef0: ldr       x22, [x8]
00017ef4: mov       x23, #0
00017ef8: b         #0x17f10
00017efc: mov       x0, x21
00017f00: bl        #0x85d1c ; ->_objc_release
00017f04: add       x23, x23, #1
00017f08: cmp       x19, x23
00017f0c: b.eq      #0x17f7c
00017f10: ldr       x8, [sp, #0x100]
00017f14: ldr       x8, [x8]
00017f18: cmp       x8, x22
00017f1c: b.eq      #0x17f28
00017f20: ldr       x0, [sp, #0x50]
00017f24: bl        #0x85cc8 ; ->_objc_enumerationMutation
00017f28: ldr       x8, [sp, #0xf8]
00017f2c: ldr       x20, [x8, x23, lsl #3]
00017f30: ldr       x0, [sp, #0x68]
00017f34: mov       x2, x20
00017f38: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00017f3c: mov       x29, x29
00017f40: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017f44: mov       x21, x0
00017f48: bl        #0x85d1c ; ->_objc_release
00017f4c: cbnz      x21, #0x17f04
00017f50: ldr       x0, [sp, #0x50]
00017f54: mov       x2, x20
00017f58: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00017f5c: mov       x29, x29
00017f60: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017f64: mov       x21, x0
00017f68: ldr       x0, [sp, #0x68]
00017f6c: mov       x2, x21
00017f70: mov       x3, x20
00017f74: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00017f78: b         #0x17efc
00017f7c: add       x2, sp, #0xf0
00017f80: add       x3, sp, #0x2d0
00017f84: ldr       x0, [sp, #0x50]
00017f88: mov       w4, #0x10
00017f8c: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00017f90: mov       x19, x0
00017f94: cbnz      x0, #0x17ef4
00017f98: ldr       x0, [sp, #0x50]
00017f9c: bl        #0x85d1c ; ->_objc_release
00017fa0: adrp      x21, #0x2d0000
00017fa4: ldr       x0, [x21, #0x510]
00017fa8: bl        #0x873c0 ; ->objc_msgSend$count
00017fac: str       x26, [sp, #0x58]
00017fb0: cbz       x0, #0x181d8
00017fb4: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
00017fb8: mov       x29, x29
00017fbc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00017fc0: str       x0, [sp, #0x40]
00017fc4: movi      v0.16b, #0
00017fc8: stp       q0, q0, [sp, #0xd0]
00017fcc: stp       q0, q0, [sp, #0xb0]
00017fd0: ldr       x0, [x21, #0x510]
00017fd4: bl        #0x85d28 ; ->_objc_retain
00017fd8: add       x2, sp, #0xb0
00017fdc: add       x3, sp, #0x250
00017fe0: str       x0, [sp, #0x48]
00017fe4: mov       w4, #0x10
00017fe8: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00017fec: mov       x19, x0
00017ff0: cbz       x0, #0x1818c
00017ff4: ldr       x8, [sp, #0xc0]
00017ff8: ldr       x25, [x8]
00017ffc: adrp      x24, #0xa8000
00018000: add       x24, x24, #0xa78 ; @" radius"
00018004: mov       x22, #0
00018008: ldr       x8, [sp, #0xc0]
0001800c: ldr       x8, [x8]
00018010: cmp       x8, x25
00018014: ldr       x0, [sp, #0x48]
00018018: b.eq      #0x18020
0001801c: bl        #0x85cc8 ; ->_objc_enumerationMutation
00018020: ldr       x8, [sp, #0xb8]
00018024: ldr       x20, [x8, x22, lsl #3]
00018028: adrp      x8, #0x2d0000
0001802c: ldr       x8, [x8, #0xc40]
00018030: cmn       x8, #1
00018034: b.ne      #0x18140
00018038: adrp      x8, #0x2d0000
0001803c: ldr       x26, [x8, #0xc38]
00018040: mov       x0, x26
00018044: bl        #0x85d28 ; ->_objc_retain
00018048: str       x26, [sp, #0x220]
0001804c: mov       x0, x20
00018050: bl        #0x87120 ; ->objc_msgSend$center
00018054: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
00018058: mov       x29, x29
0001805c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00018060: mov       x27, x0
00018064: str       x0, [sp, #0x238]
00018068: adrp      x8, #0x2d0000
0001806c: ldr       x8, [x8, #0xc60]
00018070: cmn       x8, #1
00018074: b.ne      #0x18158
00018078: adrp      x8, #0x2d0000
0001807c: ldr       x28, [x8, #0xc58]
00018080: mov       x0, x28
00018084: bl        #0x85d28 ; ->_objc_retain
00018088: str       x28, [sp, #0x228]
0001808c: mov       x0, x20
00018090: bl        #0x87120 ; ->objc_msgSend$center
00018094: mov       v0.16b, v1.16b
00018098: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
0001809c: mov       x29, x29
000180a0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000180a4: mov       x21, x0
000180a8: str       x0, [sp, #0x240]
000180ac: str       x24, [sp, #0x230]
000180b0: mov       x0, x20
000180b4: bl        #0x880a0 ; ->objc_msgSend$radius
000180b8: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
000180bc: mov       x29, x29
000180c0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000180c4: mov       x20, x0
000180c8: str       x0, [sp, #0x248]
000180cc: add       x2, sp, #0x238
000180d0: add       x3, sp, #0x220
000180d4: mov       w4, #3
000180d8: bl        #0x865c0 ; ->[_OBJC_CLASS_$_NSDictionary dictionaryWithObjects:forKeys:count:]
000180dc: mov       x29, x29
000180e0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000180e4: mov       x23, x0
000180e8: ldr       x0, [sp, #0x40]
000180ec: mov       x2, x23
000180f0: bl        #0x86e60 ; ->objc_msgSend$addObject:
000180f4: mov       x0, x23
000180f8: bl        #0x85d1c ; ->_objc_release
000180fc: mov       x0, x20
00018100: bl        #0x85d1c ; ->_objc_release
00018104: mov       x0, x21
00018108: bl        #0x85d1c ; ->_objc_release
0001810c: mov       x0, x28
00018110: bl        #0x85d1c ; ->_objc_release
00018114: mov       x0, x27
00018118: bl        #0x85d1c ; ->_objc_release
0001811c: mov       x0, x26
00018120: bl        #0x85d1c ; ->_objc_release
00018124: and       x8, x22, #1
00018128: orr       x9, x22, #1
0001812c: add       x22, x8, x9
00018130: cmp       x22, x19
00018134: ldp       x26, x28, [sp, #0x58]
00018138: b.ne      #0x18008
0001813c: b         #0x18170
00018140: adrp      x0, #0x2d0000
00018144: add       x0, x0, #0xc40
00018148: adrp      x1, #0xa0000
0001814c: add       x1, x1, #0xcf0 ; GOT->__NSConcreteGlobalBlock
00018150: bl        #0x85b78 ; ->_dispatch_once
00018154: b         #0x18038
00018158: adrp      x0, #0x2d0000
0001815c: add       x0, x0, #0xc60
00018160: adrp      x1, #0xa0000
00018164: add       x1, x1, #0xd30 ; GOT->__NSConcreteGlobalBlock
00018168: bl        #0x85b78 ; ->_dispatch_once
0001816c: b         #0x18078
00018170: add       x2, sp, #0xb0
00018174: add       x3, sp, #0x250
00018178: ldr       x0, [sp, #0x48]
0001817c: mov       w4, #0x10
00018180: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00018184: mov       x19, x0
00018188: cbnz      x0, #0x18004
0001818c: ldr       x0, [sp, #0x48]
00018190: bl        #0x85d1c ; ->_objc_release
00018194: adrp      x8, #0x2d0000
00018198: ldr       x8, [x8, #0xc80]
0001819c: cmn       x8, #1
000181a0: b.ne      #0x18a9c
000181a4: adrp      x8, #0x2d0000
000181a8: ldr       x19, [x8, #0xc78]
000181ac: mov       x0, x19
000181b0: bl        #0x85d28 ; ->_objc_retain
000181b4: ldr       x0, [sp, #0x68]
000181b8: ldr       x2, [sp, #0x40]
000181bc: str       x19, [sp, #0x48]
000181c0: mov       x3, x19
000181c4: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
000181c8: adrp      x21, #0x2d0000
000181cc: adrp      x24, #0x2d0000
000181d0: adrp      x25, #0x2d0000
000181d4: b         #0x18338
000181d8: ldr       x0, [x24, #0x508]
000181dc: cbnz      x0, #0x181e8
000181e0: bl        #0x27a98
000181e4: ldr       x0, [x24, #0x508]
000181e8: ldr       x19, [x25, #0xf38]
000181ec: bl        #0x873c0 ; ->objc_msgSend$count
000181f0: cmp       x19, x0
000181f4: b.hs      #0x18234
000181f8: ldr       x0, [x24, #0x508]
000181fc: ldr       x2, [x25, #0xf38]
00018200: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00018204: mov       x29, x29
00018208: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001820c: mov       x19, x0
00018210: adrp      x2, #0xa9000
00018214: add       x2, x2, #0xd98 ; @" config"
00018218: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001821c: mov       x29, x29
00018220: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00018224: str       x0, [sp, #0x40]
00018228: mov       x0, x19
0001822c: bl        #0x85d1c ; ->_objc_release
00018230: b         #0x18238
00018234: str       xzr, [sp, #0x40]
00018238: adrp      x8, #0x2d0000
0001823c: ldr       x8, [x8, #0xcb0]
00018240: cmn       x8, #1
00018244: b.ne      #0x18ae4
00018248: adrp      x8, #0x2d0000
0001824c: ldr       x20, [x8, #0xca8]
00018250: mov       x0, x20
00018254: bl        #0x85d28 ; ->_objc_retain
00018258: ldr       x0, [sp, #0x40]
0001825c: mov       x2, x20
00018260: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00018264: mov       x29, x29
00018268: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001826c: mov       x19, x0
00018270: bl        #0x85d1c ; ->_objc_release
00018274: mov       x0, x20
00018278: bl        #0x85d1c ; ->_objc_release
0001827c: cbz       x19, #0x18300
00018280: adrp      x8, #0x2d0000
00018284: ldr       x8, [x8, #0xce0]
00018288: cmn       x8, #1
0001828c: b.ne      #0x18b14
00018290: adrp      x8, #0x2d0000
00018294: ldr       x19, [x8, #0xcd8]
00018298: mov       x0, x19
0001829c: bl        #0x85d28 ; ->_objc_retain
000182a0: ldr       x0, [sp, #0x40]
000182a4: str       x19, [sp, #0x48]
000182a8: mov       x2, x19
000182ac: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
000182b0: mov       x29, x29
000182b4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000182b8: mov       x19, x0
000182bc: adrp      x8, #0x2d0000
000182c0: ldr       x8, [x8, #0xd10]
000182c4: cmn       x8, #1
000182c8: b.ne      #0x18b2c
000182cc: adrp      x8, #0x2d0000
000182d0: ldr       x20, [x8, #0xd08]
000182d4: mov       x0, x20
000182d8: bl        #0x85d28 ; ->_objc_retain
000182dc: ldr       x0, [sp, #0x68]
000182e0: mov       x2, x19
000182e4: mov       x3, x20
000182e8: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
000182ec: mov       x0, x20
000182f0: bl        #0x85d1c ; ->_objc_release
000182f4: mov       x0, x19
000182f8: bl        #0x85d1c ; ->_objc_release
000182fc: b         #0x18338
00018300: adrp      x8, #0x2d0000
00018304: ldr       x8, [x8, #0xd40]
00018308: cmn       x8, #1
0001830c: b.ne      #0x18b74
00018310: adrp      x8, #0x2d0000
00018314: ldr       x19, [x8, #0xd38]
00018318: mov       x0, x19
0001831c: bl        #0x85d28 ; ->_objc_retain
00018320: adrp      x2, #0xac000
00018324: ldr       x2, [x2, #0xcf0] ; GOT->___NSArray0__struct
00018328: ldr       x0, [sp, #0x68]
0001832c: str       x19, [sp, #0x48]
00018330: mov       x3, x19
00018334: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00018338: ldr       x0, [sp, #0x48]
0001833c: bl        #0x85d1c ; ->_objc_release
00018340: ldr       x0, [sp, #0x40]
00018344: bl        #0x85d1c ; ->_objc_release
00018348: adrp      x22, #0x2d0000
0001834c: ldr       x0, [x22, #0x518]
00018350: bl        #0x873c0 ; ->objc_msgSend$count
00018354: cbz       x0, #0x18570
00018358: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
0001835c: mov       x29, x29
00018360: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00018364: str       x0, [sp, #0x48]
00018368: movi      v0.16b, #0
0001836c: stp       q0, q0, [sp, #0x90]
00018370: stp       q0, q0, [sp, #0x70]
00018374: ldr       x0, [x22, #0x518]
00018378: bl        #0x85d28 ; ->_objc_retain
0001837c: add       x2, sp, #0x70
00018380: add       x3, sp, #0x1a0
00018384: mov       x24, x0
00018388: mov       w4, #0x10
0001838c: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00018390: mov       x19, x0
00018394: cbz       x0, #0x18528
00018398: ldr       x8, [sp, #0x80]
0001839c: ldr       x25, [x8]
000183a0: mov       x22, #0
000183a4: ldr       x8, [sp, #0x80]
000183a8: ldr       x8, [x8]
000183ac: cmp       x8, x25
000183b0: b.eq      #0x183bc
000183b4: mov       x0, x24
000183b8: bl        #0x85cc8 ; ->_objc_enumerationMutation
000183bc: ldr       x8, [sp, #0x78]
000183c0: ldr       x20, [x8, x22, lsl #3]
000183c4: adrp      x8, #0x2d0000
000183c8: ldr       x8, [x8, #0xd70]
000183cc: cmn       x8, #1
000183d0: b.ne      #0x184dc
000183d4: adrp      x8, #0x2d0000
000183d8: ldr       x26, [x8, #0xd68]
000183dc: mov       x0, x26
000183e0: bl        #0x85d28 ; ->_objc_retain
000183e4: str       x26, [sp, #0x170]
000183e8: mov       x0, x20
000183ec: bl        #0x87120 ; ->objc_msgSend$center
000183f0: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
000183f4: mov       x29, x29
000183f8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000183fc: mov       x27, x0
00018400: str       x0, [sp, #0x188]
00018404: adrp      x8, #0x2d0000
00018408: ldr       x8, [x8, #0xd90]
0001840c: cmn       x8, #1
00018410: b.ne      #0x184f4
00018414: adrp      x8, #0x2d0000
00018418: ldr       x28, [x8, #0xd88]
0001841c: mov       x0, x28
00018420: bl        #0x85d28 ; ->_objc_retain
00018424: str       x28, [sp, #0x178]
00018428: mov       x0, x20
0001842c: bl        #0x87120 ; ->objc_msgSend$center
00018430: mov       v0.16b, v1.16b
00018434: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
00018438: mov       x29, x29
0001843c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00018440: mov       x21, x0
00018444: str       x0, [sp, #0x190]
00018448: adrp      x8, #0xa8000
0001844c: add       x8, x8, #0xa78 ; @" radius"
00018450: str       x8, [sp, #0x180]
00018454: mov       x0, x20
00018458: bl        #0x880a0 ; ->objc_msgSend$radius
0001845c: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
00018460: mov       x29, x29
00018464: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00018468: mov       x20, x0
0001846c: str       x0, [sp, #0x198]
00018470: add       x2, sp, #0x188
00018474: add       x3, sp, #0x170
00018478: mov       w4, #3
0001847c: bl        #0x865c0 ; ->[_OBJC_CLASS_$_NSDictionary dictionaryWithObjects:forKeys:count:]
00018480: mov       x29, x29
00018484: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00018488: mov       x23, x0
0001848c: ldr       x0, [sp, #0x48]
00018490: mov       x2, x23
00018494: bl        #0x86e60 ; ->objc_msgSend$addObject:
00018498: mov       x0, x23
0001849c: bl        #0x85d1c ; ->_objc_release
000184a0: mov       x0, x20
000184a4: bl        #0x85d1c ; ->_objc_release
000184a8: mov       x0, x21
000184ac: bl        #0x85d1c ; ->_objc_release
000184b0: mov       x0, x28
000184b4: bl        #0x85d1c ; ->_objc_release
000184b8: mov       x0, x27
000184bc: bl        #0x85d1c ; ->_objc_release
000184c0: mov       x0, x26
000184c4: bl        #0x85d1c ; ->_objc_release
000184c8: add       x22, x22, #1
000184cc: cmp       x19, x22
000184d0: ldp       x26, x28, [sp, #0x58]
000184d4: b.ne      #0x183a4
000184d8: b         #0x1850c
000184dc: adrp      x0, #0x2d0000
000184e0: add       x0, x0, #0xd70
000184e4: adrp      x1, #0xa0000
000184e8: add       x1, x1, #0xeb0 ; GOT->__NSConcreteGlobalBlock
000184ec: bl        #0x85b78 ; ->_dispatch_once
000184f0: b         #0x183d4
000184f4: adrp      x0, #0x2d0000
000184f8: add       x0, x0, #0xd90
000184fc: adrp      x1, #0xa0000
00018500: add       x1, x1, #0xef0 ; GOT->__NSConcreteGlobalBlock
00018504: bl        #0x85b78 ; ->_dispatch_once
00018508: b         #0x18414
0001850c: add       x2, sp, #0x70
00018510: add       x3, sp, #0x1a0
00018514: mov       x0, x24
00018518: mov       w4, #0x10
0001851c: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00018520: mov       x19, x0
00018524: cbnz      x0, #0x183a0
00018528: mov       x0, x24
0001852c: bl        #0x85d1c ; ->_objc_release
00018530: adrp      x8, #0x2d0000
00018534: ldr       x8, [x8, #0xdb0]
00018538: cmn       x8, #1
0001853c: b.ne      #0x18acc
00018540: adrp      x21, #0x2d0000
00018544: adrp      x8, #0x2d0000
00018548: ldr       x19, [x8, #0xda8]
0001854c: mov       x0, x19
00018550: bl        #0x85d28 ; ->_objc_retain
00018554: ldr       x0, [sp, #0x68]
00018558: ldr       x2, [sp, #0x48]
0001855c: mov       x24, x19
00018560: mov       x3, x19
00018564: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00018568: adrp      x22, #0x2d0000
0001856c: b         #0x186d0
00018570: ldr       x0, [x24, #0x508]
00018574: cbnz      x0, #0x18580
00018578: bl        #0x27a98
0001857c: ldr       x0, [x24, #0x508]
00018580: ldr       x19, [x25, #0xf38]
00018584: bl        #0x873c0 ; ->objc_msgSend$count
00018588: cmp       x19, x0
0001858c: b.hs      #0x185cc
00018590: ldr       x0, [x24, #0x508]
00018594: ldr       x2, [x25, #0xf38]
00018598: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
0001859c: mov       x29, x29
000185a0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000185a4: mov       x19, x0
000185a8: adrp      x2, #0xa9000
000185ac: add       x2, x2, #0xd98 ; @" config"
000185b0: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
000185b4: mov       x29, x29
000185b8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000185bc: str       x0, [sp, #0x48]
000185c0: mov       x0, x19
000185c4: bl        #0x85d1c ; ->_objc_release
000185c8: b         #0x185d0
000185cc: str       xzr, [sp, #0x48]
000185d0: adrp      x8, #0x2d0000
000185d4: ldr       x8, [x8, #0xde0]
000185d8: cmn       x8, #1
000185dc: b.ne      #0x18afc
000185e0: adrp      x8, #0x2d0000
000185e4: ldr       x24, [x8, #0xdd8]
000185e8: mov       x0, x24
000185ec: bl        #0x85d28 ; ->_objc_retain
000185f0: ldr       x0, [sp, #0x48]
000185f4: mov       x2, x24
000185f8: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
000185fc: mov       x29, x29
00018600: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00018604: mov       x19, x0
00018608: bl        #0x85d1c ; ->_objc_release
0001860c: mov       x0, x24
00018610: bl        #0x85d1c ; ->_objc_release
00018614: cbz       x19, #0x18698
00018618: adrp      x8, #0x2d0000
0001861c: ldr       x8, [x8, #0xe10]
00018620: cmn       x8, #1
00018624: b.ne      #0x18b44
00018628: adrp      x8, #0x2d0000
0001862c: ldr       x19, [x8, #0xe08]
00018630: mov       x0, x19
00018634: bl        #0x85d28 ; ->_objc_retain
00018638: ldr       x0, [sp, #0x48]
0001863c: mov       x24, x19
00018640: mov       x2, x19
00018644: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00018648: mov       x29, x29
0001864c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00018650: mov       x19, x0
00018654: adrp      x8, #0x2d0000
00018658: ldr       x8, [x8, #0xe40]
0001865c: cmn       x8, #1
00018660: b.ne      #0x18b5c
00018664: adrp      x8, #0x2d0000
00018668: ldr       x20, [x8, #0xe38]
0001866c: mov       x0, x20
00018670: bl        #0x85d28 ; ->_objc_retain
00018674: ldr       x0, [sp, #0x68]
00018678: mov       x2, x19
0001867c: mov       x3, x20
00018680: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00018684: mov       x0, x20
00018688: bl        #0x85d1c ; ->_objc_release
0001868c: mov       x0, x19
00018690: bl        #0x85d1c ; ->_objc_release
00018694: b         #0x186d0
00018698: adrp      x8, #0x2d0000
0001869c: ldr       x8, [x8, #0xe70]
000186a0: cmn       x8, #1
000186a4: b.ne      #0x18b8c
000186a8: adrp      x8, #0x2d0000
000186ac: ldr       x19, [x8, #0xe68]
000186b0: mov       x0, x19
000186b4: bl        #0x85d28 ; ->_objc_retain
000186b8: adrp      x2, #0xac000
000186bc: ldr       x2, [x2, #0xcf0] ; GOT->___NSArray0__struct
000186c0: ldr       x0, [sp, #0x68]
000186c4: mov       x24, x19
000186c8: mov       x3, x19
000186cc: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
000186d0: mov       x0, x24
000186d4: bl        #0x85d1c ; ->_objc_release
000186d8: ldr       x0, [sp, #0x48]
000186dc: bl        #0x85d1c ; ->_objc_release
000186e0: ldr       x0, [sp, #0x68]
000186e4: bl        #0x1474c
000186e8: bl        #0x1c308
000186ec: mov       x29, x29
000186f0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000186f4: ldr       x8, [x21, #0x510]
000186f8: str       x0, [x21, #0x510]
000186fc: mov       x0, x8
00018700: bl        #0x85d1c ; ->_objc_release
00018704: bl        #0x1c800
00018708: mov       x29, x29
0001870c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00018710: ldr       x8, [x22, #0x518]
00018714: str       x0, [x22, #0x518]
00018718: mov       x0, x8
0001871c: bl        #0x85d1c ; ->_objc_release
00018720: adrp      x8, #0x2d0000
00018724: ldr       x0, [x8, #0x520]
00018728: str       xzr, [x8, #0x520]
0001872c: bl        #0x85d1c ; ->_objc_release
00018730: bl        #0x13bc4
00018734: mov       x29, x29
00018738: bl        #0x85dac ; ->_objc_unsafeClaimAutoreleasedReturnValue
0001873c: adrp      x21, #0x2d0000
00018740: ldr       x8, [x21, #0x578]
00018744: cbz       x8, #0x187ec
00018748: adrp      x8, #0x2d0000
0001874c: ldr       x8, [x8, #0xea0]
00018750: cmn       x8, #1
00018754: b.ne      #0x18ab4
00018758: adrp      x8, #0x2d0000
0001875c: ldr       x19, [x8, #0xe98]
00018760: mov       x0, x19
00018764: bl        #0x85d28 ; ->_objc_retain
00018768: ldr       x0, [sp, #0x68]
0001876c: mov       x2, x19
00018770: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00018774: mov       x29, x29
00018778: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001877c: mov       x24, x0
00018780: bl        #0x85d28 ; ->_objc_retain
00018784: fmov      d8, xzr
00018788: cbz       x0, #0x187c8
0001878c: bl        #0x86760 ; ->[_OBJC_CLASS_$_NSNull null]
00018790: mov       x29, x29
00018794: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00018798: mov       x20, x0
0001879c: bl        #0x85d1c ; ->_objc_release
000187a0: cmp       x24, x20
000187a4: b.eq      #0x187c8
000187a8: adrp      x8, #0xb1000
000187ac: ldr       x2, [x8, #0x710]
000187b0: mov       x0, x24
000187b4: bl        #0x88340 ; ->objc_msgSend$respondsToSelector:
000187b8: cbz       w0, #0x187c8
000187bc: mov       x0, x24
000187c0: bl        #0x876c0 ; ->objc_msgSend$floatValue
000187c4: fcvt      d8, s0
000187c8: mov       x0, x24
000187cc: bl        #0x85d1c ; ->_objc_release
000187d0: ldr       x0, [x21, #0x578]
000187d4: mov       v0.16b, v8.16b
000187d8: bl        #0x884a0 ; ->objc_msgSend$setAlpha:
000187dc: mov       x0, x24
000187e0: bl        #0x85d1c ; ->_objc_release
000187e4: mov       x0, x19
000187e8: bl        #0x85d1c ; ->_objc_release
000187ec: adrp      x8, #0x2d0000
000187f0: ldr       x0, [x8, #0x5a0]
000187f4: mov       w2, #1
000187f8: bl        #0x887c0 ; ->objc_msgSend$setHidden:
000187fc: adrp      x8, #0x2d0000
00018800: ldr       x0, [x8, #0x5a0]
00018804: str       xzr, [x8, #0x5a0]
00018808: bl        #0x85d1c ; ->_objc_release
0001880c: ldr       x0, [x21, #0x578]
00018810: cbz       x0, #0x18828
00018814: bl        #0x87ba0 ; ->objc_msgSend$isHidden
00018818: cbz       w0, #0x18828
0001881c: ldr       x0, [x21, #0x578]
00018820: mov       w2, #0
00018824: bl        #0x887c0 ; ->objc_msgSend$setHidden:
00018828: ldr       x0, [sp, #0x50]
0001882c: bl        #0x85d1c ; ->_objc_release
00018830: ldr       x0, [sp, #8]
00018834: bl        #0x85d1c ; ->_objc_release
00018838: ldr       x0, [sp, #0x10]
0001883c: bl        #0x85d1c ; ->_objc_release
00018840: ldr       x0, [sp, #0x18]
00018844: bl        #0x85d1c ; ->_objc_release
00018848: ldr       x0, [sp, #0x20]
0001884c: bl        #0x85d1c ; ->_objc_release
00018850: ldr       x0, [sp, #0x28]
00018854: bl        #0x85d1c ; ->_objc_release
00018858: mov       x0, x26
0001885c: bl        #0x85d1c ; ->_objc_release
00018860: ldr       x0, [sp, #0x68]
00018864: bl        #0x85d1c ; ->_objc_release
00018868: ldr       x0, [sp, #0x38]
0001886c: bl        #0x85d1c ; ->_objc_release
00018870: mov       x0, x28
00018874: bl        #0x85d1c ; ->_objc_release
00018878: ldr       x0, [sp, #0x30]
0001887c: bl        #0x85d1c ; ->_objc_release
00018880: ldur      x8, [x29, #-0x70]
00018884: adrp      x9, #0xac000
00018888: ldr       x9, [x9, #0xa58] ; "n"
0001888c: ldr       x9, [x9]
00018890: cmp       x9, x8
00018894: b.ne      #0x18ba4
00018898: add       sp, sp, #0x450
0001889c: ldp       x29, x30, [sp, #0x60]
000188a0: ldp       x20, x19, [sp, #0x50]
000188a4: ldp       x22, x21, [sp, #0x40]
000188a8: ldp       x24, x23, [sp, #0x30]
000188ac: ldp       x26, x25, [sp, #0x20]
000188b0: ldp       x28, x27, [sp, #0x10]
000188b4: ldp       d9, d8, [sp], #0x70
000188b8: ret       
000188bc: adrp      x0, #0x2d0000
000188c0: add       x0, x0, #0x880
000188c4: adrp      x1, #0xa0000
000188c8: add       x1, x1, #0x7f0 ; GOT->__NSConcreteGlobalBlock
000188cc: bl        #0x85b78 ; ->_dispatch_once
000188d0: b         #0x17834
000188d4: adrp      x0, #0x2d0000
000188d8: add       x0, x0, #0x8b0
000188dc: adrp      x1, #0xa0000
000188e0: add       x1, x1, #0x830 ; GOT->__NSConcreteGlobalBlock
000188e4: bl        #0x85b78 ; ->_dispatch_once
000188e8: b         #0x17858
000188ec: adrp      x0, #0x2d0000
000188f0: add       x0, x0, #0x8e0
000188f4: adrp      x1, #0xa0000
000188f8: add       x1, x1, #0x870 ; GOT->__NSConcreteGlobalBlock
000188fc: bl        #0x85b78 ; ->_dispatch_once
00018900: b         #0x1787c
00018904: adrp      x0, #0x2d0000
00018908: add       x0, x0, #0x910
0001890c: adrp      x1, #0xa0000
00018910: add       x1, x1, #0x8b0 ; GOT->__NSConcreteGlobalBlock
00018914: bl        #0x85b78 ; ->_dispatch_once
00018918: b         #0x178a0
0001891c: adrp      x0, #0x2d0000
00018920: add       x0, x0, #0x948
00018924: adrp      x1, #0xa0000
00018928: add       x1, x1, #0x8f0 ; GOT->__NSConcreteGlobalBlock
0001892c: bl        #0x85b78 ; ->_dispatch_once
00018930: b         #0x178c4
00018934: adrp      x0, #0x2d0000
00018938: add       x0, x0, #0x978
0001893c: adrp      x1, #0xa0000
00018940: add       x1, x1, #0x930 ; GOT->__NSConcreteGlobalBlock
00018944: bl        #0x85b78 ; ->_dispatch_once
00018948: b         #0x178e8
0001894c: adrp      x0, #0x2d0000
00018950: add       x0, x0, #0x9a8
00018954: adrp      x1, #0xa0000
00018958: add       x1, x1, #0x970 ; GOT->__NSConcreteGlobalBlock
0001895c: bl        #0x85b78 ; ->_dispatch_once
00018960: b         #0x17910
00018964: adrp      x0, #0x2d0000
00018968: add       x0, x0, #0x9d8
0001896c: adrp      x1, #0xa0000
00018970: add       x1, x1, #0x9b0 ; GOT->__NSConcreteGlobalBlock
00018974: bl        #0x85b78 ; ->_dispatch_once
00018978: b         #0x17934
0001897c: adrp      x0, #0x2d0000
00018980: add       x0, x0, #0xa08
00018984: adrp      x1, #0xa0000
00018988: add       x1, x1, #0x9f0 ; GOT->__NSConcreteGlobalBlock
0001898c: bl        #0x85b78 ; ->_dispatch_once
00018990: b         #0x17958
00018994: adrp      x0, #0x2d0000
00018998: add       x0, x0, #0xa38
0001899c: adrp      x1, #0xa0000
000189a0: add       x1, x1, #0xa30 ; GOT->__NSConcreteGlobalBlock
000189a4: bl        #0x85b78 ; ->_dispatch_once
000189a8: b         #0x1797c
000189ac: adrp      x0, #0x2d0000
000189b0: add       x0, x0, #0xa68
000189b4: adrp      x1, #0xa0000
000189b8: add       x1, x1, #0xa70 ; GOT->__NSConcreteGlobalBlock
000189bc: bl        #0x85b78 ; ->_dispatch_once
000189c0: b         #0x179a0
000189c4: adrp      x0, #0x2d0000
000189c8: add       x0, x0, #0xa98
000189cc: adrp      x1, #0xa0000
000189d0: add       x1, x1, #0xab0 ; GOT->__NSConcreteGlobalBlock
000189d4: bl        #0x85b78 ; ->_dispatch_once
000189d8: b         #0x179c4
000189dc: adrp      x0, #0x2d0000
000189e0: add       x0, x0, #0xac8
000189e4: adrp      x1, #0xa0000
000189e8: add       x1, x1, #0xaf0 ; GOT->__NSConcreteGlobalBlock
000189ec: bl        #0x85b78 ; ->_dispatch_once
000189f0: b         #0x179e8
000189f4: adrp      x0, #0x2d0000
000189f8: add       x0, x0, #0xaf8
000189fc: adrp      x1, #0xa0000
00018a00: add       x1, x1, #0xb30 ; GOT->__NSConcreteGlobalBlock
00018a04: bl        #0x85b78 ; ->_dispatch_once
00018a08: b         #0x17a0c
00018a0c: adrp      x0, #0x2d0000
00018a10: add       x0, x0, #0xb28
00018a14: adrp      x1, #0xa0000
00018a18: add       x1, x1, #0xb70 ; GOT->__NSConcreteGlobalBlock
00018a1c: bl        #0x85b78 ; ->_dispatch_once
00018a20: b         #0x17bcc
00018a24: adrp      x0, #0x2d0000
00018a28: add       x0, x0, #0xb58
00018a2c: adrp      x1, #0xa0000
00018a30: add       x1, x1, #0xbb0 ; GOT->__NSConcreteGlobalBlock
00018a34: bl        #0x85b78 ; ->_dispatch_once
00018a38: b         #0x17c44
00018a3c: adrp      x0, #0x2d0000
00018a40: add       x0, x0, #0xb88
00018a44: adrp      x1, #0xa0000
00018a48: add       x1, x1, #0xbf0 ; GOT->__NSConcreteGlobalBlock
00018a4c: bl        #0x85b78 ; ->_dispatch_once
00018a50: b         #0x17cbc
00018a54: adrp      x0, #0x2d0000
00018a58: add       x0, x0, #0xbb0
00018a5c: adrp      x1, #0xa0000
00018a60: add       x1, x1, #0xc30 ; GOT->__NSConcreteGlobalBlock
00018a64: bl        #0x85b78 ; ->_dispatch_once
00018a68: b         #0x17d34
00018a6c: adrp      x0, #0x2d0000
00018a70: add       x0, x0, #0xbe0
00018a74: adrp      x1, #0xa0000
00018a78: add       x1, x1, #0xc70 ; GOT->__NSConcreteGlobalBlock
00018a7c: bl        #0x85b78 ; ->_dispatch_once
00018a80: b         #0x17dac
00018a84: adrp      x0, #0x2d0000
00018a88: add       x0, x0, #0xc10
00018a8c: adrp      x1, #0xa0000
00018a90: add       x1, x1, #0xcb0 ; GOT->__NSConcreteGlobalBlock
00018a94: bl        #0x85b78 ; ->_dispatch_once
00018a98: b         #0x17e2c
00018a9c: adrp      x0, #0x2d0000
00018aa0: add       x0, x0, #0xc80
00018aa4: adrp      x1, #0xa0000
00018aa8: add       x1, x1, #0xd70 ; GOT->__NSConcreteGlobalBlock
00018aac: bl        #0x85b78 ; ->_dispatch_once
00018ab0: b         #0x181a4
00018ab4: adrp      x0, #0x2d0000
00018ab8: add       x0, x0, #0xea0
00018abc: adrp      x1, #0xa1000
00018ac0: add       x1, x1, #0x70 ; GOT->__NSConcreteGlobalBlock
00018ac4: bl        #0x85b78 ; ->_dispatch_once
00018ac8: b         #0x18758
00018acc: adrp      x0, #0x2d0000
00018ad0: add       x0, x0, #0xdb0
00018ad4: adrp      x1, #0xa0000
00018ad8: add       x1, x1, #0xf30 ; GOT->__NSConcreteGlobalBlock
00018adc: bl        #0x85b78 ; ->_dispatch_once
00018ae0: b         #0x18540
00018ae4: adrp      x0, #0x2d0000
00018ae8: add       x0, x0, #0xcb0
00018aec: adrp      x1, #0xa0000
00018af0: add       x1, x1, #0xdb0 ; GOT->__NSConcreteGlobalBlock
00018af4: bl        #0x85b78 ; ->_dispatch_once
00018af8: b         #0x18248
00018afc: adrp      x0, #0x2d0000
00018b00: add       x0, x0, #0xde0
00018b04: adrp      x1, #0xa0000
00018b08: add       x1, x1, #0xf70 ; GOT->__NSConcreteGlobalBlock
00018b0c: bl        #0x85b78 ; ->_dispatch_once
00018b10: b         #0x185e0
00018b14: adrp      x0, #0x2d0000
00018b18: add       x0, x0, #0xce0
00018b1c: adrp      x1, #0xa0000
00018b20: add       x1, x1, #0xdf0 ; GOT->__NSConcreteGlobalBlock
00018b24: bl        #0x85b78 ; ->_dispatch_once
00018b28: b         #0x18290
00018b2c: adrp      x0, #0x2d0000
00018b30: add       x0, x0, #0xd10
00018b34: adrp      x1, #0xa0000
00018b38: add       x1, x1, #0xe30 ; GOT->__NSConcreteGlobalBlock
00018b3c: bl        #0x85b78 ; ->_dispatch_once
00018b40: b         #0x182cc
00018b44: adrp      x0, #0x2d0000
00018b48: add       x0, x0, #0xe10
00018b4c: adrp      x1, #0xa0000
00018b50: add       x1, x1, #0xfb0 ; GOT->__NSConcreteGlobalBlock
00018b54: bl        #0x85b78 ; ->_dispatch_once
00018b58: b         #0x18628
00018b5c: adrp      x0, #0x2d0000
00018b60: add       x0, x0, #0xe40
00018b64: adrp      x1, #0xa0000
00018b68: add       x1, x1, #0xff0 ; GOT->__NSConcreteGlobalBlock
00018b6c: bl        #0x85b78 ; ->_dispatch_once
00018b70: b         #0x18664
00018b74: adrp      x0, #0x2d0000
00018b78: add       x0, x0, #0xd40
00018b7c: adrp      x1, #0xa0000
00018b80: add       x1, x1, #0xe70 ; GOT->__NSConcreteGlobalBlock
00018b84: bl        #0x85b78 ; ->_dispatch_once
00018b88: b         #0x18310
00018b8c: adrp      x0, #0x2d0000
00018b90: add       x0, x0, #0xe70
00018b94: adrp      x1, #0xa1000
00018b98: add       x1, x1, #0x30 ; GOT->__NSConcreteGlobalBlock
00018b9c: bl        #0x85b78 ; ->_dispatch_once
00018ba0: b         #0x186a8
00018ba4: bl        #0x85aac ; ->___stack_chk_fail
00018ba8: b         #0x18bfc
00018bac: b         #0x18c14
00018bb0: b         #0x18bb4
00018bb4: mov       x22, x0
00018bb8: mov       x0, x19
00018bbc: bl        #0x85d1c ; ->_objc_release
00018bc0: b         #0x18f8c
00018bc4: mov       x22, x0
00018bc8: mov       x0, x20
00018bcc: bl        #0x85d1c ; ->_objc_release
00018bd0: mov       x0, x19
00018bd4: bl        #0x85d1c ; ->_objc_release
00018bd8: b         #0x18c00
00018bdc: b         #0x18bfc
00018be0: mov       x22, x0
00018be4: mov       x0, x20
00018be8: bl        #0x85d1c ; ->_objc_release
00018bec: mov       x0, x19
00018bf0: bl        #0x85d1c ; ->_objc_release
00018bf4: b         #0x18c18
00018bf8: b         #0x18c14
00018bfc: mov       x22, x0
00018c00: mov       x0, x24
00018c04: bl        #0x85d1c ; ->_objc_release
00018c08: ldr       x0, [sp, #0x48]
00018c0c: b         #0x18cf4
00018c10: str       x20, [sp, #0x48]
00018c14: mov       x22, x0
00018c18: ldr       x0, [sp, #0x48]
00018c1c: bl        #0x85d1c ; ->_objc_release
00018c20: ldr       x0, [sp, #0x40]
00018c24: b         #0x18cf4
00018c28: mov       x22, x0
00018c2c: mov       x0, x19
00018c30: b         #0x18f90
00018c34: b         #0x18e98
00018c38: mov       x22, x0
00018c3c: b         #0x18ce8
00018c40: mov       x22, x0
00018c44: b         #0x18cf0
00018c48: b         #0x18ea0
00018c4c: b         #0x18e98
00018c50: b         #0x18e28
00018c54: b         #0x18ea0
00018c58: b         #0x18e28
00018c5c: mov       x22, x0
00018c60: mov       x0, x20
00018c64: b         #0x18f90
00018c68: mov       x22, x0
00018c6c: b         #0x18f94
00018c70: mov       x22, x0
00018c74: mov       x0, x20
00018c78: bl        #0x85d1c ; ->_objc_release
00018c7c: mov       x0, x19
00018c80: b         #0x18f98
00018c84: mov       x22, x0
00018c88: mov       x0, x20
00018c8c: bl        #0x85d1c ; ->_objc_release
00018c90: mov       x0, x19
00018c94: b         #0x18fa0
00018c98: mov       x22, x0
00018c9c: mov       x0, x20
00018ca0: bl        #0x85d1c ; ->_objc_release
00018ca4: mov       x0, x19
00018ca8: b         #0x18fa8
00018cac: mov       x22, x0
00018cb0: mov       x0, x20
00018cb4: bl        #0x85d1c ; ->_objc_release
00018cb8: mov       x0, x19
00018cbc: b         #0x18fb0
00018cc0: mov       x22, x0
00018cc4: mov       x0, x20
00018cc8: bl        #0x85d1c ; ->_objc_release
00018ccc: mov       x0, x19
00018cd0: b         #0x18fb8
00018cd4: b         #0x18e28
00018cd8: b         #0x18e28
00018cdc: mov       x22, x0
00018ce0: mov       x0, x24
00018ce4: bl        #0x85d1c ; ->_objc_release
00018ce8: mov       x0, x24
00018cec: bl        #0x85d1c ; ->_objc_release
00018cf0: mov       x0, x19
00018cf4: bl        #0x85d1c ; ->_objc_release
00018cf8: ldp       x26, x28, [sp, #0x58]
00018cfc: b         #0x18f8c
00018d00: b         #0x18fec
00018d04: mov       x22, x0
00018d08: b         #0x18f9c
00018d0c: mov       x22, x0
00018d10: b         #0x18fa4
00018d14: mov       x22, x0
00018d18: b         #0x18fac
00018d1c: mov       x22, x0
00018d20: b         #0x18fb4
00018d24: mov       x22, x0
00018d28: b         #0x18fbc
00018d2c: mov       x22, x0
00018d30: b         #0x18fc4
00018d34: mov       x22, x0
00018d38: ldr       x28, [sp, #0x60]
00018d3c: b         #0x18fcc
00018d40: str       x0, [sp, #0x40]
00018d44: mov       x0, x21
00018d48: bl        #0x85d1c ; ->_objc_release
00018d4c: mov       x0, x20
00018d50: bl        #0x85d1c ; ->_objc_release
00018d54: mov       x0, x25
00018d58: bl        #0x85d1c ; ->_objc_release
00018d5c: mov       x0, x24
00018d60: bl        #0x85d1c ; ->_objc_release
00018d64: mov       x0, x23
00018d68: bl        #0x85d1c ; ->_objc_release
00018d6c: mov       x0, x22
00018d70: ldr       x22, [sp, #0x40]
00018d74: bl        #0x85d1c ; ->_objc_release
00018d78: mov       x0, x19
00018d7c: bl        #0x85d1c ; ->_objc_release
00018d80: mov       x0, x28
00018d84: bl        #0x85d1c ; ->_objc_release
00018d88: mov       x0, x27
00018d8c: bl        #0x85d1c ; ->_objc_release
00018d90: mov       x0, x26
00018d94: bl        #0x85d1c ; ->_objc_release
00018d98: ldr       x0, [sp, #0x48]
00018d9c: bl        #0x85d1c ; ->_objc_release
00018da0: ldr       x0, [sp, #0x50]
00018da4: bl        #0x85d1c ; ->_objc_release
00018da8: ldr       x0, [sp, #0x58]
00018dac: bl        #0x85d1c ; ->_objc_release
00018db0: ldr       x0, [sp, #0x68]
00018db4: bl        #0x85d1c ; ->_objc_release
00018db8: ldr       x0, [sp, #0x60]
00018dbc: b         #0x18fd8
00018dc0: mov       x22, x0
00018dc4: b         #0x18f9c
00018dc8: mov       x22, x0
00018dcc: b         #0x18fa4
00018dd0: mov       x22, x0
00018dd4: b         #0x18fac
00018dd8: mov       x22, x0
00018ddc: b         #0x18fb4
00018de0: mov       x22, x0
00018de4: b         #0x18fbc
00018de8: mov       x22, x0
00018dec: b         #0x18fd4
00018df0: mov       x22, x0
00018df4: b         #0x18f94
00018df8: mov       x22, x0
00018dfc: b         #0x18fd4
00018e00: mov       x22, x0
00018e04: mov       x0, x21
00018e08: bl        #0x85d1c ; ->_objc_release
00018e0c: mov       x0, x20
00018e10: b         #0x18fd8
00018e14: mov       x22, x0
00018e18: mov       x0, x20
00018e1c: b         #0x18fd8
00018e20: mov       x22, x0
00018e24: b         #0x18fdc
00018e28: mov       x22, x0
00018e2c: b         #0x18f8c
00018e30: b         #0x18e98
00018e34: b         #0x18ea0
00018e38: b         #0x18e7c
00018e3c: b         #0x18fec
00018e40: mov       x22, x0
00018e44: b         #0x18fc4
00018e48: mov       x22, x0
00018e4c: mov       x0, x26
00018e50: bl        #0x85d1c ; ->_objc_release
00018e54: b         #0x18e5c
00018e58: mov       x22, x0
00018e5c: tbz       w20, #0, #0x18e68
00018e60: mov       x0, x24
00018e64: b         #0x18e6c
00018e68: mov       x0, x23
00018e6c: bl        #0x85d1c ; ->_objc_release
00018e70: b         #0x18e80
00018e74: mov       x22, x0
00018e78: b         #0x18fc4
00018e7c: mov       x22, x0
00018e80: mov       x0, x19
00018e84: bl        #0x85d1c ; ->_objc_release
00018e88: ldr       x28, [sp, #0x60]
00018e8c: b         #0x18fc4
00018e90: mov       x22, x0
00018e94: b         #0x18fd4
00018e98: mov       x22, x0
00018e9c: b         #0x18f30
00018ea0: mov       x22, x0
00018ea4: b         #0x18f78
00018ea8: mov       x22, x0
00018eac: mov       x0, x21
00018eb0: bl        #0x85d1c ; ->_objc_release
00018eb4: b         #0x18ff0
00018eb8: mov       x22, x0
00018ebc: b         #0x18ecc
00018ec0: mov       x22, x0
00018ec4: mov       x0, x23
00018ec8: bl        #0x85d1c ; ->_objc_release
00018ecc: mov       x0, x20
00018ed0: bl        #0x85d1c ; ->_objc_release
00018ed4: b         #0x18efc
00018ed8: mov       x22, x0
00018edc: b         #0x18eec
00018ee0: mov       x22, x0
00018ee4: mov       x0, x23
00018ee8: bl        #0x85d1c ; ->_objc_release
00018eec: mov       x0, x20
00018ef0: bl        #0x85d1c ; ->_objc_release
00018ef4: b         #0x18f44
00018ef8: mov       x22, x0
00018efc: mov       x0, x21
00018f00: bl        #0x85d1c ; ->_objc_release
00018f04: b         #0x18f14
00018f08: mov       x22, x0
00018f0c: b         #0x18f28
00018f10: mov       x22, x0
00018f14: mov       x0, x28
00018f18: bl        #0x85d1c ; ->_objc_release
00018f1c: mov       x0, x27
00018f20: bl        #0x85d1c ; ->_objc_release
00018f24: ldr       x28, [sp, #0x60]
00018f28: mov       x0, x26
00018f2c: bl        #0x85d1c ; ->_objc_release
00018f30: mov       x0, x24
00018f34: bl        #0x85d1c ; ->_objc_release
00018f38: ldr       x0, [sp, #0x48]
00018f3c: b         #0x18f84
00018f40: mov       x22, x0
00018f44: mov       x0, x21
00018f48: bl        #0x85d1c ; ->_objc_release
00018f4c: b         #0x18f5c
00018f50: mov       x22, x0
00018f54: b         #0x18f70
00018f58: mov       x22, x0
00018f5c: mov       x0, x28
00018f60: bl        #0x85d1c ; ->_objc_release
00018f64: mov       x0, x27
00018f68: bl        #0x85d1c ; ->_objc_release
00018f6c: ldr       x28, [sp, #0x60]
00018f70: mov       x0, x26
00018f74: bl        #0x85d1c ; ->_objc_release
00018f78: ldr       x0, [sp, #0x48]
00018f7c: bl        #0x85d1c ; ->_objc_release
00018f80: ldr       x0, [sp, #0x40]
00018f84: bl        #0x85d1c ; ->_objc_release
00018f88: ldr       x26, [sp, #0x58]
00018f8c: ldr       x0, [sp, #0x50]
00018f90: bl        #0x85d1c ; ->_objc_release
00018f94: ldr       x0, [sp, #8]
00018f98: bl        #0x85d1c ; ->_objc_release
00018f9c: ldr       x0, [sp, #0x10]
00018fa0: bl        #0x85d1c ; ->_objc_release
00018fa4: ldr       x0, [sp, #0x18]
00018fa8: bl        #0x85d1c ; ->_objc_release
00018fac: ldr       x0, [sp, #0x20]
00018fb0: bl        #0x85d1c ; ->_objc_release
00018fb4: ldr       x0, [sp, #0x28]
00018fb8: bl        #0x85d1c ; ->_objc_release
00018fbc: mov       x0, x26
00018fc0: bl        #0x85d1c ; ->_objc_release
00018fc4: ldr       x0, [sp, #0x68]
00018fc8: bl        #0x85d1c ; ->_objc_release
00018fcc: ldr       x0, [sp, #0x38]
00018fd0: bl        #0x85d1c ; ->_objc_release
00018fd4: mov       x0, x28
00018fd8: bl        #0x85d1c ; ->_objc_release
00018fdc: ldr       x0, [sp, #0x30]
00018fe0: bl        #0x85d1c ; ->_objc_release
00018fe4: mov       x0, x22
00018fe8: bl        #0x85a94 ; ->__Unwind_Resume
00018fec: mov       x22, x0
00018ff0: ldr       x0, [sp, #0x50]
00018ff4: bl        #0x85d1c ; ->_objc_release
00018ff8: b         #0x18f8c

; ===== FUNCTION 0x1ced0 size=0x30 +[ConfigHandler closeConfig] =====
0001ced0: stp       x20, x19, [sp, #-0x20]!
0001ced4: stp       x29, x30, [sp, #0x10]
0001ced8: add       x29, sp, #0x10
0001cedc: adrp      x19, #0x2d0000
0001cee0: ldr       x0, [x19, #0x5a0]
0001cee4: mov       w2, #1
0001cee8: bl        #0x887c0 ; ->objc_msgSend$setHidden:
0001ceec: ldr       x0, [x19, #0x5a0]
0001cef0: str       xzr, [x19, #0x5a0]
0001cef4: ldp       x29, x30, [sp, #0x10]
0001cef8: ldp       x20, x19, [sp], #0x20
0001cefc: b         #0x85d1c ; ->_objc_release

; ===== FUNCTION 0x1cf00 size=0x128 +[ConfigHandler onAlphaSliderChanged:] =====
0001cf00: sub       sp, sp, #0x40
0001cf04: stp       x22, x21, [sp, #0x10]
0001cf08: stp       x20, x19, [sp, #0x20]
0001cf0c: stp       x29, x30, [sp, #0x30]
0001cf10: add       x29, sp, #0x30
0001cf14: mov       x19, x2
0001cf18: mov       x0, x2
0001cf1c: bl        #0x85d28 ; ->_objc_retain
0001cf20: adrp      x20, #0x2d0000
0001cf24: ldr       x8, [x20, #0x578]
0001cf28: cbz       x8, #0x1cf40
0001cf2c: mov       x0, x19
0001cf30: bl        #0x89380 ; ->objc_msgSend$value
0001cf34: fcvt      d0, s0
0001cf38: ldr       x0, [x20, #0x578]
0001cf3c: bl        #0x884a0 ; ->objc_msgSend$setAlpha:
0001cf40: mov       x0, x19
0001cf44: bl        #0x89160 ; ->objc_msgSend$superview
0001cf48: mov       x29, x29
0001cf4c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001cf50: mov       x20, x0
0001cf54: mov       w2, #0x1f5
0001cf58: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
0001cf5c: mov       x29, x29
0001cf60: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001cf64: mov       x21, x0
0001cf68: cbz       x0, #0x1cfb4
0001cf6c: mov       x0, x19
0001cf70: bl        #0x89380 ; ->objc_msgSend$value
0001cf74: mov       w8, #0x42c80000
0001cf78: fmov      s1, w8
0001cf7c: fmul      s0, s0, s1
0001cf80: fcvt      d0, s0
0001cf84: str       d0, [sp]
0001cf88: adrp      x2, #0xa8000
0001cf8c: add       x2, x2, #0xa98 ; @" %.0f%%"
0001cf90: bl        #0x86b20 ; ->[_OBJC_CLASS_$_NSString stringWithFormat:]
0001cf94: mov       x29, x29
0001cf98: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001cf9c: mov       x22, x0
0001cfa0: mov       x0, x21
0001cfa4: mov       x2, x22
0001cfa8: bl        #0x88cc0 ; ->objc_msgSend$setText:
0001cfac: mov       x0, x22
0001cfb0: bl        #0x85d1c ; ->_objc_release
0001cfb4: mov       x0, x21
0001cfb8: bl        #0x85d1c ; ->_objc_release
0001cfbc: mov       x0, x20
0001cfc0: bl        #0x85d1c ; ->_objc_release
0001cfc4: mov       x0, x19
0001cfc8: ldp       x29, x30, [sp, #0x30]
0001cfcc: ldp       x20, x19, [sp, #0x20]
0001cfd0: ldp       x22, x21, [sp, #0x10]
0001cfd4: add       sp, sp, #0x40
0001cfd8: b         #0x85d1c ; ->_objc_release
0001cfdc: mov       x1, x22
0001cfe0: mov       x22, x0
0001cfe4: mov       x0, x1
0001cfe8: bl        #0x85d1c ; ->_objc_release
0001cfec: b         #0x1d000
0001cff0: mov       x22, x0
0001cff4: b         #0x1d008
0001cff8: b         #0x1d014
0001cffc: mov       x22, x0
0001d000: mov       x0, x21
0001d004: bl        #0x85d1c ; ->_objc_release
0001d008: mov       x0, x20
0001d00c: bl        #0x85d1c ; ->_objc_release
0001d010: b         #0x1d018
0001d014: mov       x22, x0
0001d018: mov       x0, x19
0001d01c: bl        #0x85d1c ; ->_objc_release
0001d020: mov       x0, x22
0001d024: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x1d028 size=0x42c +[ConfigHandler openCircleMap] =====
0001d028: stp       d9, d8, [sp, #-0x60]!
0001d02c: stp       x26, x25, [sp, #0x10]
0001d030: stp       x24, x23, [sp, #0x20]
0001d034: stp       x22, x21, [sp, #0x30]
0001d038: stp       x20, x19, [sp, #0x40]
0001d03c: stp       x29, x30, [sp, #0x50]
0001d040: add       x29, sp, #0x50
0001d044: mov       x21, x0
0001d048: bl        #0x87200 ; ->objc_msgSend$collectConfigFromUI
0001d04c: mov       x29, x29
0001d050: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d054: mov       x19, x0
0001d058: adrp      x24, #0x2d0000
0001d05c: adrp      x25, #0x2d0000
0001d060: cbz       x0, #0x1d148
0001d064: mov       x0, x19
0001d068: bl        #0x873c0 ; ->objc_msgSend$count
0001d06c: cbz       x0, #0x1d148
0001d070: ldr       x0, [x24, #0x508]
0001d074: cbnz      x0, #0x1d080
0001d078: bl        #0x27a98
0001d07c: ldr       x0, [x24, #0x508]
0001d080: ldr       x20, [x25, #0xf38]
0001d084: bl        #0x873c0 ; ->objc_msgSend$count
0001d088: cmp       x20, x0
0001d08c: b.hs      #0x1d0cc
0001d090: ldr       x0, [x24, #0x508]
0001d094: ldr       x2, [x25, #0xf38]
0001d098: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
0001d09c: mov       x29, x29
0001d0a0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d0a4: mov       x23, x0
0001d0a8: adrp      x2, #0xa9000
0001d0ac: add       x2, x2, #0xd98 ; @" config"
0001d0b0: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001d0b4: mov       x29, x29
0001d0b8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d0bc: mov       x20, x0
0001d0c0: mov       x0, x23
0001d0c4: bl        #0x85d1c ; ->_objc_release
0001d0c8: b         #0x1d0d0
0001d0cc: mov       x20, #0
0001d0d0: mov       x0, x20
0001d0d4: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
0001d0d8: mov       x22, x0
0001d0dc: cbz       x0, #0x1d0f0
0001d0e0: mov       x0, x22
0001d0e4: bl        #0x85d28 ; ->_objc_retain
0001d0e8: mov       x23, x22
0001d0ec: b         #0x1d100
0001d0f0: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
0001d0f4: mov       x29, x29
0001d0f8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d0fc: mov       x23, x0
0001d100: mov       x0, x22
0001d104: bl        #0x85d1c ; ->_objc_release
0001d108: mov       x0, x20
0001d10c: bl        #0x85d1c ; ->_objc_release
0001d110: mov       x0, x23
0001d114: mov       x2, x19
0001d118: bl        #0x86e20 ; ->objc_msgSend$addEntriesFromDictionary:
0001d11c: mov       x0, x23
0001d120: bl        #0x1474c
0001d124: adrp      x8, #0x2d0000
0001d128: ldr       x0, [x8, #0x520]
0001d12c: str       xzr, [x8, #0x520]
0001d130: bl        #0x85d1c ; ->_objc_release
0001d134: bl        #0x13bc4
0001d138: mov       x29, x29
0001d13c: bl        #0x85dac ; ->_objc_unsafeClaimAutoreleasedReturnValue
0001d140: mov       x0, x23
0001d144: bl        #0x85d1c ; ->_objc_release
0001d148: ldr       x0, [x24, #0x508]
0001d14c: cbnz      x0, #0x1d158
0001d150: bl        #0x27a98
0001d154: ldr       x0, [x24, #0x508]
0001d158: ldr       x20, [x25, #0xf38]
0001d15c: bl        #0x873c0 ; ->objc_msgSend$count
0001d160: cmp       x20, x0
0001d164: b.hs      #0x1d1a4
0001d168: ldr       x0, [x24, #0x508]
0001d16c: ldr       x2, [x25, #0xf38]
0001d170: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
0001d174: mov       x29, x29
0001d178: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d17c: mov       x23, x0
0001d180: adrp      x2, #0xa9000
0001d184: add       x2, x2, #0xd98 ; @" config"
0001d188: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001d18c: mov       x29, x29
0001d190: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d194: mov       x20, x0
0001d198: mov       x0, x23
0001d19c: bl        #0x85d1c ; ->_objc_release
0001d1a0: b         #0x1d1a8
0001d1a4: mov       x20, #0
0001d1a8: adrp      x8, #0x2d0000
0001d1ac: ldr       x8, [x8, #0xed0]
0001d1b0: cmn       x8, #1
0001d1b4: b.ne      #0x1d368
0001d1b8: adrp      x8, #0x2d0000
0001d1bc: ldr       x23, [x8, #0xec8]
0001d1c0: mov       x0, x23
0001d1c4: bl        #0x85d28 ; ->_objc_retain
0001d1c8: mov       x0, x20
0001d1cc: mov       x2, x23
0001d1d0: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001d1d4: mov       x29, x29
0001d1d8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d1dc: mov       x22, x0
0001d1e0: bl        #0x85d28 ; ->_objc_retain
0001d1e4: cbz       x0, #0x1d258
0001d1e8: bl        #0x86760 ; ->[_OBJC_CLASS_$_NSNull null]
0001d1ec: mov       x29, x29
0001d1f0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d1f4: mov       x24, x0
0001d1f8: bl        #0x85d1c ; ->_objc_release
0001d1fc: cmp       x22, x24
0001d200: b.eq      #0x1d258
0001d204: adrp      x8, #0xb1000
0001d208: ldr       x2, [x8, #0x710]
0001d20c: mov       x0, x22
0001d210: bl        #0x88340 ; ->objc_msgSend$respondsToSelector:
0001d214: cbz       w0, #0x1d258
0001d218: mov       x0, x22
0001d21c: bl        #0x876c0 ; ->objc_msgSend$floatValue
0001d220: mov       v8.16b, v0.16b
0001d224: mov       x0, x22
0001d228: bl        #0x85d1c ; ->_objc_release
0001d22c: mov       x0, x22
0001d230: bl        #0x85d1c ; ->_objc_release
0001d234: mov       x0, x23
0001d238: bl        #0x85d1c ; ->_objc_release
0001d23c: fcmp      s8, #0.0
0001d240: b.le      #0x1d270
0001d244: adrp      x2, #0xa8000
0001d248: add       x2, x2, #0xab8 ; GOT->___CFConstantStringClassReference
0001d24c: mov       x0, x21
0001d250: bl        #0x88f20 ; ->objc_msgSend$showHint:
0001d254: b         #0x1d340
0001d258: mov       x0, x22
0001d25c: bl        #0x85d1c ; ->_objc_release
0001d260: mov       x0, x22
0001d264: bl        #0x85d1c ; ->_objc_release
0001d268: mov       x0, x23
0001d26c: bl        #0x85d1c ; ->_objc_release
0001d270: adrp      x21, #0x2d0000
0001d274: ldr       x0, [x21, #0x578]
0001d278: bl        #0x87ba0 ; ->objc_msgSend$isHidden
0001d27c: eor       w8, w0, #1
0001d280: adrp      x9, #0x2d0000
0001d284: strb      w8, [x9, #0xf00]
0001d288: ldr       x0, [x21, #0x578]
0001d28c: cbz       x0, #0x1d298
0001d290: mov       w2, #1
0001d294: bl        #0x887c0 ; ->objc_msgSend$setHidden:
0001d298: adrp      x21, #0x2d0000
0001d29c: ldr       x0, [x21, #0x5a0]
0001d2a0: cbz       x0, #0x1d2b8
0001d2a4: mov       w2, #1
0001d2a8: bl        #0x887c0 ; ->objc_msgSend$setHidden:
0001d2ac: ldr       x0, [x21, #0x5a0]
0001d2b0: str       xzr, [x21, #0x5a0]
0001d2b4: bl        #0x85d1c ; ->_objc_release
0001d2b8: adrp      x8, #0xb2000
0001d2bc: ldr       x0, [x8, #0x6b0]
0001d2c0: bl        #0x85c74 ; ->_objc_alloc_init
0001d2c4: mov       x21, x0
0001d2c8: mov       x2, #0
0001d2cc: bl        #0x885e0 ; ->objc_msgSend$setCircleType:
0001d2d0: adrp      x8, #0xb2000
0001d2d4: ldr       x0, [x8, #0x6b8] ; GOT->_OBJC_CLASS_$_UINavigationController
0001d2d8: bl        #0x85c68 ; ->_objc_alloc
0001d2dc: mov       x2, x21
0001d2e0: bl        #0x87a40 ; ->objc_msgSend$initWithRootViewController:
0001d2e4: mov       x23, x0
0001d2e8: mov       x2, #0
0001d2ec: bl        #0x88980 ; ->objc_msgSend$setModalPresentationStyle:
0001d2f0: bl        #0x12ca0
0001d2f4: mov       x29, x29
0001d2f8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d2fc: mov       x24, x0
0001d300: bl        #0x883a0 ; ->objc_msgSend$rootViewController
0001d304: mov       x29, x29
0001d308: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d30c: mov       x22, x0
0001d310: mov       x2, x23
0001d314: mov       w3, #1
0001d318: mov       x4, #0
0001d31c: bl        #0x88060 ; ->objc_msgSend$presentViewController:animated:completion:
0001d320: mov       x0, x22
0001d324: bl        #0x85d1c ; ->_objc_release
0001d328: mov       x0, x24
0001d32c: bl        #0x85d1c ; ->_objc_release
0001d330: mov       x0, x23
0001d334: bl        #0x85d1c ; ->_objc_release
0001d338: mov       x0, x21
0001d33c: bl        #0x85d1c ; ->_objc_release
0001d340: mov       x0, x20
0001d344: bl        #0x85d1c ; ->_objc_release
0001d348: mov       x0, x19
0001d34c: ldp       x29, x30, [sp, #0x50]
0001d350: ldp       x20, x19, [sp, #0x40]
0001d354: ldp       x22, x21, [sp, #0x30]
0001d358: ldp       x24, x23, [sp, #0x20]
0001d35c: ldp       x26, x25, [sp, #0x10]
0001d360: ldp       d9, d8, [sp], #0x60
0001d364: b         #0x85d1c ; ->_objc_release
0001d368: adrp      x0, #0x2d0000
0001d36c: add       x0, x0, #0xed0
0001d370: adrp      x1, #0xa1000
0001d374: add       x1, x1, #0xb0 ; GOT->__NSConcreteGlobalBlock
0001d378: bl        #0x85b78 ; ->_dispatch_once
0001d37c: b         #0x1d1b8
0001d380: mov       x22, x0
0001d384: b         #0x1d42c
0001d388: b         #0x1d3e4
0001d38c: mov       x22, x0
0001d390: b         #0x1d42c
0001d394: b         #0x1d3e4
0001d398: mov       x22, x0
0001d39c: b         #0x1d434
0001d3a0: mov       x22, x0
0001d3a4: b         #0x1d434
0001d3a8: mov       x1, x22
0001d3ac: mov       x22, x0
0001d3b0: mov       x0, x1
0001d3b4: bl        #0x85d1c ; ->_objc_release
0001d3b8: b         #0x1d3c0
0001d3bc: mov       x22, x0
0001d3c0: mov       x0, x24
0001d3c4: bl        #0x85d1c ; ->_objc_release
0001d3c8: b         #0x1d414
0001d3cc: b         #0x1d420
0001d3d0: mov       x22, x0
0001d3d4: b         #0x1d42c
0001d3d8: mov       x22, x0
0001d3dc: mov       x0, x23
0001d3e0: b         #0x1d428
0001d3e4: mov       x22, x0
0001d3e8: mov       x0, x23
0001d3ec: b         #0x1d430
0001d3f0: mov       x21, x22
0001d3f4: mov       x22, x0
0001d3f8: mov       x0, x21
0001d3fc: bl        #0x85d1c ; ->_objc_release
0001d400: mov       x0, x21
0001d404: bl        #0x85d1c ; ->_objc_release
0001d408: mov       x0, x23
0001d40c: b         #0x1d428
0001d410: mov       x22, x0
0001d414: mov       x0, x23
0001d418: bl        #0x85d1c ; ->_objc_release
0001d41c: b         #0x1d424
0001d420: mov       x22, x0
0001d424: mov       x0, x21
0001d428: bl        #0x85d1c ; ->_objc_release
0001d42c: mov       x0, x20
0001d430: bl        #0x85d1c ; ->_objc_release
0001d434: mov       x0, x19
0001d438: bl        #0x85d1c ; ->_objc_release
0001d43c: mov       x0, x22
0001d440: bl        #0x85a94 ; ->__Unwind_Resume
0001d444: mov       x22, x0
0001d448: b         #0x1d434
0001d44c: mov       x22, x0
0001d450: b         #0x1d42c

; ===== FUNCTION 0x1d504 size=0x42c +[ConfigHandler openFetchCircleMap] =====
0001d504: stp       d9, d8, [sp, #-0x60]!
0001d508: stp       x26, x25, [sp, #0x10]
0001d50c: stp       x24, x23, [sp, #0x20]
0001d510: stp       x22, x21, [sp, #0x30]
0001d514: stp       x20, x19, [sp, #0x40]
0001d518: stp       x29, x30, [sp, #0x50]
0001d51c: add       x29, sp, #0x50
0001d520: mov       x21, x0
0001d524: bl        #0x87200 ; ->objc_msgSend$collectConfigFromUI
0001d528: mov       x29, x29
0001d52c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d530: mov       x19, x0
0001d534: adrp      x24, #0x2d0000
0001d538: adrp      x25, #0x2d0000
0001d53c: cbz       x0, #0x1d624
0001d540: mov       x0, x19
0001d544: bl        #0x873c0 ; ->objc_msgSend$count
0001d548: cbz       x0, #0x1d624
0001d54c: ldr       x0, [x24, #0x508]
0001d550: cbnz      x0, #0x1d55c
0001d554: bl        #0x27a98
0001d558: ldr       x0, [x24, #0x508]
0001d55c: ldr       x20, [x25, #0xf38]
0001d560: bl        #0x873c0 ; ->objc_msgSend$count
0001d564: cmp       x20, x0
0001d568: b.hs      #0x1d5a8
0001d56c: ldr       x0, [x24, #0x508]
0001d570: ldr       x2, [x25, #0xf38]
0001d574: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
0001d578: mov       x29, x29
0001d57c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d580: mov       x23, x0
0001d584: adrp      x2, #0xa9000
0001d588: add       x2, x2, #0xd98 ; @" config"
0001d58c: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001d590: mov       x29, x29
0001d594: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d598: mov       x20, x0
0001d59c: mov       x0, x23
0001d5a0: bl        #0x85d1c ; ->_objc_release
0001d5a4: b         #0x1d5ac
0001d5a8: mov       x20, #0
0001d5ac: mov       x0, x20
0001d5b0: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
0001d5b4: mov       x22, x0
0001d5b8: cbz       x0, #0x1d5cc
0001d5bc: mov       x0, x22
0001d5c0: bl        #0x85d28 ; ->_objc_retain
0001d5c4: mov       x23, x22
0001d5c8: b         #0x1d5dc
0001d5cc: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
0001d5d0: mov       x29, x29
0001d5d4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d5d8: mov       x23, x0
0001d5dc: mov       x0, x22
0001d5e0: bl        #0x85d1c ; ->_objc_release
0001d5e4: mov       x0, x20
0001d5e8: bl        #0x85d1c ; ->_objc_release
0001d5ec: mov       x0, x23
0001d5f0: mov       x2, x19
0001d5f4: bl        #0x86e20 ; ->objc_msgSend$addEntriesFromDictionary:
0001d5f8: mov       x0, x23
0001d5fc: bl        #0x1474c
0001d600: adrp      x8, #0x2d0000
0001d604: ldr       x0, [x8, #0x520]
0001d608: str       xzr, [x8, #0x520]
0001d60c: bl        #0x85d1c ; ->_objc_release
0001d610: bl        #0x13bc4
0001d614: mov       x29, x29
0001d618: bl        #0x85dac ; ->_objc_unsafeClaimAutoreleasedReturnValue
0001d61c: mov       x0, x23
0001d620: bl        #0x85d1c ; ->_objc_release
0001d624: ldr       x0, [x24, #0x508]
0001d628: cbnz      x0, #0x1d634
0001d62c: bl        #0x27a98
0001d630: ldr       x0, [x24, #0x508]
0001d634: ldr       x20, [x25, #0xf38]
0001d638: bl        #0x873c0 ; ->objc_msgSend$count
0001d63c: cmp       x20, x0
0001d640: b.hs      #0x1d680
0001d644: ldr       x0, [x24, #0x508]
0001d648: ldr       x2, [x25, #0xf38]
0001d64c: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
0001d650: mov       x29, x29
0001d654: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d658: mov       x23, x0
0001d65c: adrp      x2, #0xa9000
0001d660: add       x2, x2, #0xd98 ; @" config"
0001d664: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001d668: mov       x29, x29
0001d66c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d670: mov       x20, x0
0001d674: mov       x0, x23
0001d678: bl        #0x85d1c ; ->_objc_release
0001d67c: b         #0x1d684
0001d680: mov       x20, #0
0001d684: adrp      x8, #0x2d0000
0001d688: ldr       x8, [x8, #0xf10]
0001d68c: cmn       x8, #1
0001d690: b.ne      #0x1d844
0001d694: adrp      x8, #0x2d0000
0001d698: ldr       x23, [x8, #0xf08]
0001d69c: mov       x0, x23
0001d6a0: bl        #0x85d28 ; ->_objc_retain
0001d6a4: mov       x0, x20
0001d6a8: mov       x2, x23
0001d6ac: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001d6b0: mov       x29, x29
0001d6b4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d6b8: mov       x22, x0
0001d6bc: bl        #0x85d28 ; ->_objc_retain
0001d6c0: cbz       x0, #0x1d734
0001d6c4: bl        #0x86760 ; ->[_OBJC_CLASS_$_NSNull null]
0001d6c8: mov       x29, x29
0001d6cc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d6d0: mov       x24, x0
0001d6d4: bl        #0x85d1c ; ->_objc_release
0001d6d8: cmp       x22, x24
0001d6dc: b.eq      #0x1d734
0001d6e0: adrp      x8, #0xb1000
0001d6e4: ldr       x2, [x8, #0x710]
0001d6e8: mov       x0, x22
0001d6ec: bl        #0x88340 ; ->objc_msgSend$respondsToSelector:
0001d6f0: cbz       w0, #0x1d734
0001d6f4: mov       x0, x22
0001d6f8: bl        #0x876c0 ; ->objc_msgSend$floatValue
0001d6fc: mov       v8.16b, v0.16b
0001d700: mov       x0, x22
0001d704: bl        #0x85d1c ; ->_objc_release
0001d708: mov       x0, x22
0001d70c: bl        #0x85d1c ; ->_objc_release
0001d710: mov       x0, x23
0001d714: bl        #0x85d1c ; ->_objc_release
0001d718: fcmp      s8, #0.0
0001d71c: b.le      #0x1d74c
0001d720: adrp      x2, #0xa8000
0001d724: add       x2, x2, #0xad8 ; GOT->___CFConstantStringClassReference
0001d728: mov       x0, x21
0001d72c: bl        #0x88f20 ; ->objc_msgSend$showHint:
0001d730: b         #0x1d81c
0001d734: mov       x0, x22
0001d738: bl        #0x85d1c ; ->_objc_release
0001d73c: mov       x0, x22
0001d740: bl        #0x85d1c ; ->_objc_release
0001d744: mov       x0, x23
0001d748: bl        #0x85d1c ; ->_objc_release
0001d74c: adrp      x21, #0x2d0000
0001d750: ldr       x0, [x21, #0x578]
0001d754: bl        #0x87ba0 ; ->objc_msgSend$isHidden
0001d758: eor       w8, w0, #1
0001d75c: adrp      x9, #0x2d0000
0001d760: strb      w8, [x9, #0xf00]
0001d764: ldr       x0, [x21, #0x578]
0001d768: cbz       x0, #0x1d774
0001d76c: mov       w2, #1
0001d770: bl        #0x887c0 ; ->objc_msgSend$setHidden:
0001d774: adrp      x21, #0x2d0000
0001d778: ldr       x0, [x21, #0x5a0]
0001d77c: cbz       x0, #0x1d794
0001d780: mov       w2, #1
0001d784: bl        #0x887c0 ; ->objc_msgSend$setHidden:
0001d788: ldr       x0, [x21, #0x5a0]
0001d78c: str       xzr, [x21, #0x5a0]
0001d790: bl        #0x85d1c ; ->_objc_release
0001d794: adrp      x8, #0xb2000
0001d798: ldr       x0, [x8, #0x6b0]
0001d79c: bl        #0x85c74 ; ->_objc_alloc_init
0001d7a0: mov       x21, x0
0001d7a4: mov       w2, #1
0001d7a8: bl        #0x885e0 ; ->objc_msgSend$setCircleType:
0001d7ac: adrp      x8, #0xb2000
0001d7b0: ldr       x0, [x8, #0x6b8] ; GOT->_OBJC_CLASS_$_UINavigationController
0001d7b4: bl        #0x85c68 ; ->_objc_alloc
0001d7b8: mov       x2, x21
0001d7bc: bl        #0x87a40 ; ->objc_msgSend$initWithRootViewController:
0001d7c0: mov       x23, x0
0001d7c4: mov       x2, #0
0001d7c8: bl        #0x88980 ; ->objc_msgSend$setModalPresentationStyle:
0001d7cc: bl        #0x12ca0
0001d7d0: mov       x29, x29
0001d7d4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d7d8: mov       x24, x0
0001d7dc: bl        #0x883a0 ; ->objc_msgSend$rootViewController
0001d7e0: mov       x29, x29
0001d7e4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001d7e8: mov       x22, x0
0001d7ec: mov       x2, x23
0001d7f0: mov       w3, #1
0001d7f4: mov       x4, #0
0001d7f8: bl        #0x88060 ; ->objc_msgSend$presentViewController:animated:completion:
0001d7fc: mov       x0, x22
0001d800: bl        #0x85d1c ; ->_objc_release
0001d804: mov       x0, x24
0001d808: bl        #0x85d1c ; ->_objc_release
0001d80c: mov       x0, x23
0001d810: bl        #0x85d1c ; ->_objc_release
0001d814: mov       x0, x21
0001d818: bl        #0x85d1c ; ->_objc_release
0001d81c: mov       x0, x20
0001d820: bl        #0x85d1c ; ->_objc_release
0001d824: mov       x0, x19
0001d828: ldp       x29, x30, [sp, #0x50]
0001d82c: ldp       x20, x19, [sp, #0x40]
0001d830: ldp       x22, x21, [sp, #0x30]
0001d834: ldp       x24, x23, [sp, #0x20]
0001d838: ldp       x26, x25, [sp, #0x10]
0001d83c: ldp       d9, d8, [sp], #0x60
0001d840: b         #0x85d1c ; ->_objc_release
0001d844: adrp      x0, #0x2d0000
0001d848: add       x0, x0, #0xf10
0001d84c: adrp      x1, #0xa1000
0001d850: add       x1, x1, #0xf0 ; GOT->__NSConcreteGlobalBlock
0001d854: bl        #0x85b78 ; ->_dispatch_once
0001d858: b         #0x1d694
0001d85c: mov       x22, x0
0001d860: b         #0x1d908
0001d864: b         #0x1d8c0
0001d868: mov       x22, x0
0001d86c: b         #0x1d908
0001d870: b         #0x1d8c0
0001d874: mov       x22, x0
0001d878: b         #0x1d910
0001d87c: mov       x22, x0
0001d880: b         #0x1d910
0001d884: mov       x1, x22
0001d888: mov       x22, x0
0001d88c: mov       x0, x1
0001d890: bl        #0x85d1c ; ->_objc_release
0001d894: b         #0x1d89c
0001d898: mov       x22, x0
0001d89c: mov       x0, x24
0001d8a0: bl        #0x85d1c ; ->_objc_release
0001d8a4: b         #0x1d8f0
0001d8a8: b         #0x1d8fc
0001d8ac: mov       x22, x0
0001d8b0: b         #0x1d908
0001d8b4: mov       x22, x0
0001d8b8: mov       x0, x23
0001d8bc: b         #0x1d904
0001d8c0: mov       x22, x0
0001d8c4: mov       x0, x23
0001d8c8: b         #0x1d90c
0001d8cc: mov       x21, x22
0001d8d0: mov       x22, x0
0001d8d4: mov       x0, x21
0001d8d8: bl        #0x85d1c ; ->_objc_release
0001d8dc: mov       x0, x21
0001d8e0: bl        #0x85d1c ; ->_objc_release
0001d8e4: mov       x0, x23
0001d8e8: b         #0x1d904
0001d8ec: mov       x22, x0
0001d8f0: mov       x0, x23
0001d8f4: bl        #0x85d1c ; ->_objc_release
0001d8f8: b         #0x1d900
0001d8fc: mov       x22, x0
0001d900: mov       x0, x21
0001d904: bl        #0x85d1c ; ->_objc_release
0001d908: mov       x0, x20
0001d90c: bl        #0x85d1c ; ->_objc_release
0001d910: mov       x0, x19
0001d914: bl        #0x85d1c ; ->_objc_release
0001d918: mov       x0, x22
0001d91c: bl        #0x85a94 ; ->__Unwind_Resume
0001d920: mov       x22, x0
0001d924: b         #0x1d910
0001d928: mov       x22, x0
0001d92c: b         #0x1d908

; ===== FUNCTION 0x1d9cc size=0x284 +[ConfigHandler showSchemeList:] =====
0001d9cc: stp       x24, x23, [sp, #-0x40]!
0001d9d0: stp       x22, x21, [sp, #0x10]
0001d9d4: stp       x20, x19, [sp, #0x20]
0001d9d8: stp       x29, x30, [sp, #0x30]
0001d9dc: add       x29, sp, #0x30
0001d9e0: mov       x21, x0
0001d9e4: adrp      x8, #0x2d0000
0001d9e8: ldr       x19, [x8, #0x5a0]
0001d9ec: mov       x0, x19
0001d9f0: bl        #0x85d28 ; ->_objc_retain
0001d9f4: cbz       x19, #0x1dbbc
0001d9f8: adrp      x8, #0xb2000
0001d9fc: ldr       x0, [x8, #0x628] ; GOT->_OBJC_CLASS_$_UIView
0001da00: bl        #0x85c68 ; ->_objc_alloc
0001da04: mov       x20, x0
0001da08: mov       x0, x19
0001da0c: bl        #0x87080 ; ->objc_msgSend$bounds
0001da10: mov       x0, x20
0001da14: bl        #0x879c0 ; ->objc_msgSend$initWithFrame:
0001da18: mov       x20, x0
0001da1c: bl        #0x86040 ; ->[_OBJC_CLASS_$_UIColor blackColor]
0001da20: mov       x29, x29
0001da24: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001da28: mov       x22, x0
0001da2c: mov       x8, #0x3333333333333333
0001da30: movk      x8, #0x3fd3, lsl #48
0001da34: fmov      d0, x8
0001da38: bl        #0x87220 ; ->objc_msgSend$colorWithAlphaComponent:
0001da3c: mov       x29, x29
0001da40: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001da44: mov       x23, x0
0001da48: mov       x0, x20
0001da4c: mov       x2, x23
0001da50: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0001da54: mov       x0, x23
0001da58: bl        #0x85d1c ; ->_objc_release
0001da5c: mov       x0, x22
0001da60: bl        #0x85d1c ; ->_objc_release
0001da64: mov       x0, x20
0001da68: mov       w2, #0x3e7
0001da6c: bl        #0x88ca0 ; ->objc_msgSend$setTag:
0001da70: mov       x0, x19
0001da74: mov       x2, x20
0001da78: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
0001da7c: adrp      x8, #0xb2000
0001da80: ldr       x0, [x8, #0x6c0] ; GOT->_OBJC_CLASS_$_UITableView
0001da84: bl        #0x85c68 ; ->_objc_alloc
0001da88: mov       x22, x0
0001da8c: mov       x0, x19
0001da90: bl        #0x87080 ; ->objc_msgSend$bounds
0001da94: mov       x8, #-0x3fbc000000000000
0001da98: fmov      d0, x8
0001da9c: fadd      d2, d2, d0
0001daa0: mov       x8, #0x4059000000000000
0001daa4: fmov      d1, x8
0001daa8: mov       x8, #0xc00000000000
0001daac: movk      x8, #0x4072, lsl #48
0001dab0: fmov      d3, x8
0001dab4: fmov      d0, #20.00000000
0001dab8: mov       x0, x22
0001dabc: mov       x2, #0
0001dac0: bl        #0x879e0 ; ->objc_msgSend$initWithFrame:style:
0001dac4: mov       x22, x0
0001dac8: bl        #0x86cc0 ; ->[_OBJC_CLASS_$_UIColor whiteColor]
0001dacc: mov       x29, x29
0001dad0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001dad4: mov       x23, x0
0001dad8: mov       x0, x22
0001dadc: mov       x2, x23
0001dae0: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0001dae4: mov       x0, x23
0001dae8: bl        #0x85d1c ; ->_objc_release
0001daec: mov       x0, x22
0001daf0: bl        #0x87cc0 ; ->objc_msgSend$layer
0001daf4: mov       x29, x29
0001daf8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001dafc: mov       x23, x0
0001db00: fmov      d0, #12.00000000
0001db04: bl        #0x88680 ; ->objc_msgSend$setCornerRadius:
0001db08: mov       x0, x23
0001db0c: bl        #0x85d1c ; ->_objc_release
0001db10: bl        #0x869e0
0001db14: mov       x29, x29
0001db18: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001db1c: mov       x23, x0
0001db20: mov       x0, x22
0001db24: mov       x2, x23
0001db28: bl        #0x886a0 ; ->objc_msgSend$setDataSource:
0001db2c: mov       x0, x23
0001db30: bl        #0x85d1c ; ->_objc_release
0001db34: bl        #0x869e0
0001db38: mov       x29, x29
0001db3c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001db40: mov       x23, x0
0001db44: mov       x0, x22
0001db48: mov       x2, x23
0001db4c: bl        #0x886e0 ; ->objc_msgSend$setDelegate:
0001db50: mov       x0, x23
0001db54: bl        #0x85d1c ; ->_objc_release
0001db58: mov       x0, x22
0001db5c: mov       w2, #0x3e6
0001db60: bl        #0x88ca0 ; ->objc_msgSend$setTag:
0001db64: mov       x0, x20
0001db68: mov       x2, x22
0001db6c: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
0001db70: adrp      x8, #0xb2000
0001db74: ldr       x0, [x8, #0x568] ; GOT->_OBJC_CLASS_$_UITapGestureRecognizer
0001db78: bl        #0x85c68 ; ->_objc_alloc
0001db7c: adrp      x8, #0xb1000
0001db80: ldr       x3, [x8, #0xf78]
0001db84: mov       x2, x21
0001db88: bl        #0x87a80 ; ->objc_msgSend$initWithTarget:action:
0001db8c: mov       x21, x0
0001db90: mov       x0, x20
0001db94: mov       x2, x21
0001db98: bl        #0x86e40 ; ->objc_msgSend$addGestureRecognizer:
0001db9c: mov       x0, x22
0001dba0: bl        #0x88160 ; ->objc_msgSend$reloadData
0001dba4: mov       x0, x21
0001dba8: bl        #0x85d1c ; ->_objc_release
0001dbac: mov       x0, x22
0001dbb0: bl        #0x85d1c ; ->_objc_release
0001dbb4: mov       x0, x20
0001dbb8: bl        #0x85d1c ; ->_objc_release
0001dbbc: mov       x0, x19
0001dbc0: ldp       x29, x30, [sp, #0x30]
0001dbc4: ldp       x20, x19, [sp, #0x20]
0001dbc8: ldp       x22, x21, [sp, #0x10]
0001dbcc: ldp       x24, x23, [sp], #0x40
0001dbd0: b         #0x85d1c ; ->_objc_release
0001dbd4: b         #0x1dbec
0001dbd8: b         #0x1dbec
0001dbdc: b         #0x1dbec
0001dbe0: b         #0x1dbec
0001dbe4: mov       x21, x0
0001dbe8: b         #0x1dc38
0001dbec: mov       x21, x0
0001dbf0: mov       x0, x23
0001dbf4: b         #0x1dc08
0001dbf8: b         #0x1dc2c
0001dbfc: mov       x1, x21
0001dc00: mov       x21, x0
0001dc04: mov       x0, x1
0001dc08: bl        #0x85d1c ; ->_objc_release
0001dc0c: b         #0x1dc30
0001dc10: b         #0x1dc2c
0001dc14: mov       x21, x0
0001dc18: b         #0x1dc38
0001dc1c: mov       x21, x0
0001dc20: b         #0x1dc38
0001dc24: mov       x21, x0
0001dc28: b         #0x1dc40
0001dc2c: mov       x21, x0
0001dc30: mov       x0, x22
0001dc34: bl        #0x85d1c ; ->_objc_release
0001dc38: mov       x0, x20
0001dc3c: bl        #0x85d1c ; ->_objc_release
0001dc40: mov       x0, x19
0001dc44: bl        #0x85d1c ; ->_objc_release
0001dc48: mov       x0, x21
0001dc4c: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x1dc50 size=0x50 +[ConfigHandler dismissSchemeList] =====
0001dc50: stp       x20, x19, [sp, #-0x20]!
0001dc54: stp       x29, x30, [sp, #0x10]
0001dc58: add       x29, sp, #0x10
0001dc5c: adrp      x8, #0x2d0000
0001dc60: ldr       x0, [x8, #0x5a0]
0001dc64: mov       w2, #0x3e7
0001dc68: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
0001dc6c: mov       x29, x29
0001dc70: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001dc74: mov       x19, x0
0001dc78: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
0001dc7c: mov       x0, x19
0001dc80: ldp       x29, x30, [sp, #0x10]
0001dc84: ldp       x20, x19, [sp], #0x20
0001dc88: b         #0x85d1c ; ->_objc_release
0001dc8c: mov       x20, x0
0001dc90: mov       x0, x19
0001dc94: bl        #0x85d1c ; ->_objc_release
0001dc98: mov       x0, x20
0001dc9c: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x1dca0 size=0xc -[ConfigHandler tableView:numberOfRowsInSection:] =====
0001dca0: adrp      x8, #0x2d0000
0001dca4: ldr       x0, [x8, #0x508]
0001dca8: b         #0x873c0 ; ->objc_msgSend$count

; ===== FUNCTION 0x1dcac size=0x64c -[ConfigHandler tableView:cellForRowAtIndexPath:] =====
0001dcac: sub       sp, sp, #0x150
0001dcb0: stp       x28, x27, [sp, #0xf0]
0001dcb4: stp       x26, x25, [sp, #0x100]
0001dcb8: stp       x24, x23, [sp, #0x110]
0001dcbc: stp       x22, x21, [sp, #0x120]
0001dcc0: stp       x20, x19, [sp, #0x130]
0001dcc4: stp       x29, x30, [sp, #0x140]
0001dcc8: add       x29, sp, #0x140
0001dccc: mov       x20, x3
0001dcd0: mov       x19, x2
0001dcd4: str       x0, [sp, #0x10]
0001dcd8: adrp      x8, #0xac000
0001dcdc: ldr       x8, [x8, #0xa58] ; "n"
0001dce0: ldr       x8, [x8]
0001dce4: stur      x8, [x29, #-0x60]
0001dce8: mov       x0, x2
0001dcec: bl        #0x85d28 ; ->_objc_retain
0001dcf0: mov       x0, x20
0001dcf4: bl        #0x85d28 ; ->_objc_retain
0001dcf8: adrp      x2, #0xa8000
0001dcfc: add       x2, x2, #0xaf8 ; @" SchemeCell"
0001dd00: mov       x0, x19
0001dd04: bl        #0x87540 ; ->objc_msgSend$dequeueReusableCellWithIdentifier:
0001dd08: mov       x29, x29
0001dd0c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001dd10: mov       x21, x0
0001dd14: cbnz      x0, #0x1dda8
0001dd18: adrp      x8, #0xb2000
0001dd1c: ldr       x0, [x8, #0x6c8] ; GOT->_OBJC_CLASS_$_UITableViewCell
0001dd20: mov       x24, #0
0001dd24: bl        #0x85c68 ; ->_objc_alloc
0001dd28: mov       x24, #0
0001dd2c: adrp      x3, #0xa8000
0001dd30: add       x3, x3, #0xaf8 ; @" SchemeCell"
0001dd34: mov       x2, #0
0001dd38: bl        #0x87a60 ; ->objc_msgSend$initWithStyle:reuseIdentifier:
0001dd3c: mov       x21, x0
0001dd40: mov       x24, x0
0001dd44: bl        #0x86cc0 ; ->[_OBJC_CLASS_$_UIColor whiteColor]
0001dd48: mov       x29, x29
0001dd4c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001dd50: mov       x22, x0
0001dd54: mov       x0, x21
0001dd58: mov       x2, x22
0001dd5c: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0001dd60: mov       x0, x22
0001dd64: bl        #0x85d1c ; ->_objc_release
0001dd68: mov       x24, x21
0001dd6c: bl        #0x86040 ; ->[_OBJC_CLASS_$_UIColor blackColor]
0001dd70: mov       x29, x29
0001dd74: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001dd78: mov       x22, x0
0001dd7c: mov       x0, x21
0001dd80: bl        #0x89220 ; ->objc_msgSend$textLabel
0001dd84: mov       x29, x29
0001dd88: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001dd8c: mov       x24, x0
0001dd90: mov       x2, x22
0001dd94: bl        #0x88d00 ; ->objc_msgSend$setTextColor:
0001dd98: mov       x0, x24
0001dd9c: bl        #0x85d1c ; ->_objc_release
0001dda0: mov       x0, x22
0001dda4: bl        #0x85d1c ; ->_objc_release
0001dda8: adrp      x27, #0x2d0000
0001ddac: ldr       x22, [x27, #0x508]
0001ddb0: mov       x0, x20
0001ddb4: bl        #0x883c0 ; ->objc_msgSend$row
0001ddb8: mov       x2, x0
0001ddbc: mov       x0, x22
0001ddc0: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
0001ddc4: mov       x29, x29
0001ddc8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001ddcc: str       x0, [sp, #0x18]
0001ddd0: mov       x0, x20
0001ddd4: bl        #0x883c0 ; ->objc_msgSend$row
0001ddd8: mov       x25, x0
0001dddc: adrp      x2, #0xa8000
0001dde0: add       x2, x2, #0xb38 ; @" name"
0001dde4: ldr       x0, [sp, #0x18]
0001dde8: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001ddec: mov       x29, x29
0001ddf0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001ddf4: mov       x24, x0
0001ddf8: add       x8, x25, #1
0001ddfc: stp       x8, x0, [sp]
0001de00: adrp      x2, #0xa8000
0001de04: add       x2, x2, #0xb18 ; @" %ld. %@"
0001de08: bl        #0x86b20 ; ->[_OBJC_CLASS_$_NSString stringWithFormat:]
0001de0c: mov       x29, x29
0001de10: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001de14: mov       x25, x0
0001de18: mov       x0, x21
0001de1c: bl        #0x89220 ; ->objc_msgSend$textLabel
0001de20: mov       x29, x29
0001de24: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001de28: mov       x26, x0
0001de2c: mov       x2, x25
0001de30: bl        #0x88cc0 ; ->objc_msgSend$setText:
0001de34: mov       x0, x26
0001de38: bl        #0x85d1c ; ->_objc_release
0001de3c: mov       x0, x25
0001de40: bl        #0x85d1c ; ->_objc_release
0001de44: mov       x0, x24
0001de48: bl        #0x85d1c ; ->_objc_release
0001de4c: mov       x0, x20
0001de50: bl        #0x883c0 ; ->objc_msgSend$row
0001de54: adrp      x28, #0x2d0000
0001de58: ldr       x8, [x28, #0xf38]
0001de5c: cmp       x0, x8
0001de60: mov       w8, #3
0001de64: csel      x2, x8, xzr, eq
0001de68: mov       x0, x21
0001de6c: bl        #0x88460 ; ->objc_msgSend$setAccessoryType:
0001de70: movi      v0.16b, #0
0001de74: stp       q0, q0, [sp, #0x40]
0001de78: stp       q0, q0, [sp, #0x20]
0001de7c: mov       x0, x21
0001de80: bl        #0x87300 ; ->objc_msgSend$contentView
0001de84: mov       x29, x29
0001de88: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001de8c: mov       x25, x0
0001de90: bl        #0x89140 ; ->objc_msgSend$subviews
0001de94: mov       x29, x29
0001de98: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001de9c: mov       x24, x0
0001dea0: mov       x0, x25
0001dea4: bl        #0x85d1c ; ->_objc_release
0001dea8: add       x2, sp, #0x20
0001deac: add       x3, sp, #0x60
0001deb0: mov       x0, x24
0001deb4: mov       w4, #0x10
0001deb8: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
0001debc: mov       x25, x0
0001dec0: cbz       x0, #0x1df3c
0001dec4: ldr       x8, [sp, #0x30]
0001dec8: ldr       x23, [x8]
0001decc: mov       x22, #0
0001ded0: b         #0x1dee0
0001ded4: add       x22, x22, #1
0001ded8: cmp       x25, x22
0001dedc: b.eq      #0x1df20
0001dee0: ldr       x8, [sp, #0x30]
0001dee4: ldr       x8, [x8]
0001dee8: cmp       x8, x23
0001deec: b.eq      #0x1def8
0001def0: mov       x0, x24
0001def4: bl        #0x85cc8 ; ->_objc_enumerationMutation
0001def8: ldr       x8, [sp, #0x28]
0001defc: ldr       x26, [x8, x22, lsl #3]
0001df00: bl        #0x862e0 ; ->[_OBJC_CLASS_$_UIButton class]
0001df04: mov       x2, x0
0001df08: mov       x0, x26
0001df0c: bl        #0x87bc0 ; ->objc_msgSend$isKindOfClass:
0001df10: cbz       w0, #0x1ded4
0001df14: mov       x0, x26
0001df18: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
0001df1c: b         #0x1ded4
0001df20: add       x2, sp, #0x20
0001df24: add       x3, sp, #0x60
0001df28: mov       x0, x24
0001df2c: mov       w4, #0x10
0001df30: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
0001df34: mov       x25, x0
0001df38: cbnz      x0, #0x1decc
0001df3c: mov       x0, x24
0001df40: bl        #0x85d1c ; ->_objc_release
0001df44: ldr       x0, [x27, #0x508]
0001df48: bl        #0x873c0 ; ->objc_msgSend$count
0001df4c: cmp       x0, #2
0001df50: b.lo      #0x1e1a0
0001df54: mov       x0, x20
0001df58: bl        #0x883c0 ; ->objc_msgSend$row
0001df5c: ldr       x8, [x28, #0xf38]
0001df60: cmp       x0, x8
0001df64: b.eq      #0x1e1a0
0001df68: mov       w2, #1
0001df6c: bl        #0x86080 ; ->[_OBJC_CLASS_$_UIButton buttonWithType:]
0001df70: mov       x29, x29
0001df74: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001df78: mov       x24, x0
0001df7c: mov       x0, x19
0001df80: bl        #0x87080 ; ->objc_msgSend$bounds
0001df84: mov       x8, #-0x3fb7000000000000
0001df88: fmov      d0, x8
0001df8c: fadd      d0, d2, d0
0001df90: fmov      d1, #-15.00000000
0001df94: fadd      d0, d0, d1
0001df98: mov       x8, #0x4049000000000000
0001df9c: fmov      d2, x8
0001dfa0: fmov      d1, #5.00000000
0001dfa4: fmov      d3, #30.00000000
0001dfa8: mov       x0, x24
0001dfac: bl        #0x88760 ; ->objc_msgSend$setFrame:
0001dfb0: adrp      x2, #0xa8000
0001dfb4: add       x2, x2, #0xb58 ; GOT->___CFConstantStringClassReference
0001dfb8: mov       x0, x24
0001dfbc: mov       x3, #0
0001dfc0: bl        #0x88de0 ; ->objc_msgSend$setTitle:forState:
0001dfc4: bl        #0x86c40 ; ->[_OBJC_CLASS_$_UIColor systemRedColor]
0001dfc8: mov       x29, x29
0001dfcc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001dfd0: mov       x25, x0
0001dfd4: mov       x0, x24
0001dfd8: mov       x2, x25
0001dfdc: mov       x3, #0
0001dfe0: bl        #0x88e00 ; ->objc_msgSend$setTitleColor:forState:
0001dfe4: mov       x0, x25
0001dfe8: bl        #0x85d1c ; ->_objc_release
0001dfec: fmov      d0, #14.00000000
0001dff0: bl        #0x86ba0 ; ->[_OBJC_CLASS_$_UIFont systemFontOfSize:]
0001dff4: mov       x29, x29
0001dff8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001dffc: mov       x25, x0
0001e000: mov       x0, x24
0001e004: bl        #0x89280 ; ->objc_msgSend$titleLabel
0001e008: mov       x29, x29
0001e00c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e010: mov       x26, x0
0001e014: mov       x2, x25
0001e018: bl        #0x88740 ; ->objc_msgSend$setFont:
0001e01c: mov       x0, x26
0001e020: bl        #0x85d1c ; ->_objc_release
0001e024: mov       x0, x25
0001e028: bl        #0x85d1c ; ->_objc_release
0001e02c: mov       x0, x20
0001e030: bl        #0x883c0 ; ->objc_msgSend$row
0001e034: mov       x2, x0
0001e038: mov       x0, x24
0001e03c: bl        #0x88ca0 ; ->objc_msgSend$setTag:
0001e040: adrp      x8, #0xb1000
0001e044: ldr       x3, [x8, #0x268]
0001e048: mov       x0, x24
0001e04c: ldr       x2, [sp, #0x10]
0001e050: mov       w4, #0x40
0001e054: bl        #0x86ee0 ; ->objc_msgSend$addTarget:action:forControlEvents:
0001e058: mov       x0, x21
0001e05c: bl        #0x87300 ; ->objc_msgSend$contentView
0001e060: mov       x29, x29
0001e064: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e068: mov       x25, x0
0001e06c: mov       x2, x24
0001e070: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
0001e074: mov       x0, x25
0001e078: bl        #0x85d1c ; ->_objc_release
0001e07c: mov       w2, #1
0001e080: bl        #0x86080 ; ->[_OBJC_CLASS_$_UIButton buttonWithType:]
0001e084: mov       x29, x29
0001e088: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e08c: mov       x25, x0
0001e090: mov       x0, x19
0001e094: bl        #0x87080 ; ->objc_msgSend$bounds
0001e098: mov       x8, #-0x3fa7000000000000
0001e09c: fmov      d0, x8
0001e0a0: fadd      d0, d2, d0
0001e0a4: fmov      d1, #-25.00000000
0001e0a8: fadd      d0, d0, d1
0001e0ac: mov       x8, #0x4049000000000000
0001e0b0: fmov      d2, x8
0001e0b4: fmov      d1, #5.00000000
0001e0b8: fmov      d3, #30.00000000
0001e0bc: mov       x0, x25
0001e0c0: bl        #0x88760 ; ->objc_msgSend$setFrame:
0001e0c4: adrp      x2, #0xa8000
0001e0c8: add       x2, x2, #0xb78 ; GOT->___CFConstantStringClassReference
0001e0cc: mov       x0, x25
0001e0d0: mov       x3, #0
0001e0d4: bl        #0x88de0 ; ->objc_msgSend$setTitle:forState:
0001e0d8: bl        #0x86b80 ; ->[_OBJC_CLASS_$_UIColor systemBlueColor]
0001e0dc: mov       x29, x29
0001e0e0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e0e4: mov       x26, x0
0001e0e8: mov       x0, x25
0001e0ec: mov       x2, x26
0001e0f0: mov       x3, #0
0001e0f4: bl        #0x88e00 ; ->objc_msgSend$setTitleColor:forState:
0001e0f8: mov       x0, x26
0001e0fc: bl        #0x85d1c ; ->_objc_release
0001e100: fmov      d0, #14.00000000
0001e104: bl        #0x86060 ; ->[_OBJC_CLASS_$_UIFont boldSystemFontOfSize:]
0001e108: mov       x29, x29
0001e10c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e110: mov       x26, x0
0001e114: mov       x0, x25
0001e118: bl        #0x89280 ; ->objc_msgSend$titleLabel
0001e11c: mov       x29, x29
0001e120: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e124: mov       x27, x0
0001e128: mov       x2, x26
0001e12c: bl        #0x88740 ; ->objc_msgSend$setFont:
0001e130: mov       x0, x27
0001e134: bl        #0x85d1c ; ->_objc_release
0001e138: mov       x0, x26
0001e13c: bl        #0x85d1c ; ->_objc_release
0001e140: mov       x0, x20
0001e144: bl        #0x883c0 ; ->objc_msgSend$row
0001e148: mov       x2, x0
0001e14c: mov       x0, x25
0001e150: bl        #0x88ca0 ; ->objc_msgSend$setTag:
0001e154: adrp      x8, #0xb1000
0001e158: ldr       x3, [x8, #0x270] ; "~R	"
0001e15c: mov       x0, x25
0001e160: ldr       x2, [sp, #0x10]
0001e164: mov       w4, #0x40
0001e168: bl        #0x86ee0 ; ->objc_msgSend$addTarget:action:forControlEvents:
0001e16c: mov       x0, x21
0001e170: bl        #0x87300 ; ->objc_msgSend$contentView
0001e174: mov       x29, x29
0001e178: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e17c: mov       x26, x0
0001e180: mov       x2, x25
0001e184: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
0001e188: mov       x0, x26
0001e18c: bl        #0x85d1c ; ->_objc_release
0001e190: mov       x0, x25
0001e194: bl        #0x85d1c ; ->_objc_release
0001e198: mov       x0, x24
0001e19c: bl        #0x85d1c ; ->_objc_release
0001e1a0: ldr       x0, [sp, #0x18]
0001e1a4: bl        #0x85d1c ; ->_objc_release
0001e1a8: mov       x0, x20
0001e1ac: bl        #0x85d1c ; ->_objc_release
0001e1b0: mov       x0, x19
0001e1b4: bl        #0x85d1c ; ->_objc_release
0001e1b8: ldur      x8, [x29, #-0x60]
0001e1bc: adrp      x9, #0xac000
0001e1c0: ldr       x9, [x9, #0xa58] ; "n"
0001e1c4: ldr       x9, [x9]
0001e1c8: cmp       x9, x8
0001e1cc: b.ne      #0x1e1f4
0001e1d0: mov       x0, x21
0001e1d4: ldp       x29, x30, [sp, #0x140]
0001e1d8: ldp       x20, x19, [sp, #0x130]
0001e1dc: ldp       x22, x21, [sp, #0x120]
0001e1e0: ldp       x24, x23, [sp, #0x110]
0001e1e4: ldp       x26, x25, [sp, #0x100]
0001e1e8: ldp       x28, x27, [sp, #0xf0]
0001e1ec: add       sp, sp, #0x150
0001e1f0: b         #0x85ca4 ; ->_objc_autoreleaseReturnValue
0001e1f4: bl        #0x85aac ; ->___stack_chk_fail
0001e1f8: b         #0x1e26c
0001e1fc: mov       x23, x0
0001e200: mov       x0, x27
0001e204: bl        #0x85d1c ; ->_objc_release
0001e208: b         #0x1e270
0001e20c: b         #0x1e26c
0001e210: b         #0x1e26c
0001e214: b         #0x1e2c4
0001e218: b         #0x1e29c
0001e21c: b         #0x1e26c
0001e220: b         #0x1e29c
0001e224: b         #0x1e29c
0001e228: b         #0x1e2b8
0001e22c: mov       x23, x0
0001e230: mov       x0, x24
0001e234: bl        #0x85d1c ; ->_objc_release
0001e238: mov       x0, x22
0001e23c: b         #0x1e2d4
0001e240: b         #0x1e244
0001e244: mov       x23, x0
0001e248: mov       x0, x22
0001e24c: b         #0x1e2d4
0001e250: b         #0x1e29c
0001e254: b         #0x1e2c4
0001e258: b         #0x1e2c4
0001e25c: mov       x23, x0
0001e260: mov       x0, x25
0001e264: b         #0x1e2cc
0001e268: b         #0x1e2b8
0001e26c: mov       x23, x0
0001e270: mov       x0, x26
0001e274: bl        #0x85d1c ; ->_objc_release
0001e278: b         #0x1e2a0
0001e27c: b         #0x1e29c
0001e280: b         #0x1e2c4
0001e284: mov       x23, x0
0001e288: b         #0x1e2e0
0001e28c: b         #0x1e2b8
0001e290: mov       x23, x0
0001e294: mov       x21, x24
0001e298: b         #0x1e2d8
0001e29c: mov       x23, x0
0001e2a0: mov       x0, x25
0001e2a4: bl        #0x85d1c ; ->_objc_release
0001e2a8: b         #0x1e2c8
0001e2ac: b         #0x1e2c4
0001e2b0: mov       x23, x0
0001e2b4: b         #0x1e2d8
0001e2b8: mov       x23, x0
0001e2bc: b         #0x1e2d0
0001e2c0: b         #0x1e2c4
0001e2c4: mov       x23, x0
0001e2c8: mov       x0, x24
0001e2cc: bl        #0x85d1c ; ->_objc_release
0001e2d0: ldr       x0, [sp, #0x18]
0001e2d4: bl        #0x85d1c ; ->_objc_release
0001e2d8: mov       x0, x21
0001e2dc: bl        #0x85d1c ; ->_objc_release
0001e2e0: mov       x0, x20
0001e2e4: bl        #0x85d1c ; ->_objc_release
0001e2e8: mov       x0, x19
0001e2ec: bl        #0x85d1c ; ->_objc_release
0001e2f0: mov       x0, x23
0001e2f4: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x1e2f8 size=0x10 -[ConfigHandler tableView:didSelectRowAtIndexPath:] =====
0001e2f8: mov       x0, x2
0001e2fc: mov       x2, x3
0001e300: mov       w3, #1
0001e304: b         #0x87580 ; ->objc_msgSend$deselectRowAtIndexPath:animated:

; ===== FUNCTION 0x1e308 size=0x3e8 -[ConfigHandler switchToScheme:] =====
0001e308: stp       d9, d8, [sp, #-0x60]!
0001e30c: stp       x26, x25, [sp, #0x10]
0001e310: stp       x24, x23, [sp, #0x20]
0001e314: stp       x22, x21, [sp, #0x30]
0001e318: stp       x20, x19, [sp, #0x40]
0001e31c: stp       x29, x30, [sp, #0x50]
0001e320: add       x29, sp, #0x50
0001e324: mov       x19, x2
0001e328: mov       x0, x2
0001e32c: bl        #0x85d28 ; ->_objc_retain
0001e330: mov       x0, x19
0001e334: bl        #0x891e0 ; ->objc_msgSend$tag
0001e338: adrp      x20, #0x2d0000
0001e33c: ldr       x8, [x20, #0xf38]
0001e340: cmp       x0, x8
0001e344: b.eq      #0x1e634
0001e348: str       x0, [x20, #0xf38]
0001e34c: bl        #0x1e6f0
0001e350: bl        #0x1c308
0001e354: mov       x29, x29
0001e358: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e35c: adrp      x9, #0x2d0000
0001e360: ldr       x8, [x9, #0x510]
0001e364: str       x0, [x9, #0x510]
0001e368: mov       x0, x8
0001e36c: bl        #0x85d1c ; ->_objc_release
0001e370: bl        #0x1c800
0001e374: mov       x29, x29
0001e378: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e37c: adrp      x24, #0x2d0000
0001e380: ldr       x8, [x24, #0x518]
0001e384: str       x0, [x24, #0x518]
0001e388: mov       x0, x8
0001e38c: bl        #0x85d1c ; ->_objc_release
0001e390: adrp      x8, #0x2d0000
0001e394: ldr       x0, [x8, #0x520]
0001e398: str       xzr, [x8, #0x520]
0001e39c: bl        #0x85d1c ; ->_objc_release
0001e3a0: adrp      x21, #0x2d0000
0001e3a4: ldr       x0, [x21, #0x508]
0001e3a8: cbnz      x0, #0x1e3b4
0001e3ac: bl        #0x27a98
0001e3b0: ldr       x0, [x21, #0x508]
0001e3b4: ldr       x22, [x20, #0xf38]
0001e3b8: bl        #0x873c0 ; ->objc_msgSend$count
0001e3bc: cmp       x22, x0
0001e3c0: b.hs      #0x1e400
0001e3c4: ldr       x0, [x21, #0x508]
0001e3c8: ldr       x2, [x20, #0xf38]
0001e3cc: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
0001e3d0: mov       x29, x29
0001e3d4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e3d8: mov       x21, x0
0001e3dc: adrp      x2, #0xa9000
0001e3e0: add       x2, x2, #0xd98 ; @" config"
0001e3e4: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001e3e8: mov       x29, x29
0001e3ec: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e3f0: mov       x20, x0
0001e3f4: mov       x0, x21
0001e3f8: bl        #0x85d1c ; ->_objc_release
0001e3fc: b         #0x1e404
0001e400: mov       x20, #0
0001e404: adrp      x8, #0x2d0000
0001e408: ldr       x8, [x8, #0xf48]
0001e40c: cmn       x8, #1
0001e410: b.ne      #0x1e654
0001e414: adrp      x8, #0x2d0000
0001e418: ldr       x21, [x8, #0xf40]
0001e41c: mov       x0, x21
0001e420: bl        #0x85d28 ; ->_objc_retain
0001e424: mov       x0, x20
0001e428: mov       x2, x21
0001e42c: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001e430: mov       x29, x29
0001e434: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e438: adrp      x8, #0xa7000
0001e43c: add       x8, x8, #0x478 ; @" mid"
0001e440: cmp       x0, #0
0001e444: csel      x1, x8, x0, eq
0001e448: adrp      x8, #0xb9000
0001e44c: add       x8, x8, #0x608 ; "xt
"
0001e450: mov       x22, x0
0001e454: mov       x0, x8
0001e458: bl        #0x85d7c ; ->_objc_storeStrong
0001e45c: mov       x0, x22
0001e460: bl        #0x85d1c ; ->_objc_release
0001e464: mov       x0, x21
0001e468: bl        #0x85d1c ; ->_objc_release
0001e46c: mov       x0, x20
0001e470: bl        #0x85d1c ; ->_objc_release
0001e474: adrp      x25, #0x2d0000
0001e478: ldrb      w8, [x25, #0x688]
0001e47c: cmp       w8, #1
0001e480: b.ne      #0x1e5f4
0001e484: bl        #0x13bc4
0001e488: mov       x29, x29
0001e48c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e490: mov       x20, x0
0001e494: adrp      x8, #0x2d0000
0001e498: ldr       x8, [x8, #0xf78]
0001e49c: cmn       x8, #1
0001e4a0: b.ne      #0x1e66c
0001e4a4: adrp      x8, #0x2d0000
0001e4a8: ldr       x21, [x8, #0xf70]
0001e4ac: mov       x0, x21
0001e4b0: bl        #0x85d28 ; ->_objc_retain
0001e4b4: mov       x0, x20
0001e4b8: mov       x2, x21
0001e4bc: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001e4c0: mov       x29, x29
0001e4c4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e4c8: mov       x22, x0
0001e4cc: bl        #0x85d28 ; ->_objc_retain
0001e4d0: cbz       x0, #0x1e534
0001e4d4: bl        #0x86760 ; ->[_OBJC_CLASS_$_NSNull null]
0001e4d8: mov       x29, x29
0001e4dc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e4e0: mov       x23, x0
0001e4e4: bl        #0x85d1c ; ->_objc_release
0001e4e8: cmp       x22, x23
0001e4ec: b.eq      #0x1e534
0001e4f0: adrp      x8, #0xb1000
0001e4f4: ldr       x2, [x8, #0x710]
0001e4f8: mov       x0, x22
0001e4fc: bl        #0x88340 ; ->objc_msgSend$respondsToSelector:
0001e500: cbz       w0, #0x1e534
0001e504: mov       x0, x22
0001e508: bl        #0x876c0 ; ->objc_msgSend$floatValue
0001e50c: mov       v8.16b, v0.16b
0001e510: mov       x0, x22
0001e514: bl        #0x85d1c ; ->_objc_release
0001e518: mov       x0, x22
0001e51c: bl        #0x85d1c ; ->_objc_release
0001e520: mov       x0, x21
0001e524: bl        #0x85d1c ; ->_objc_release
0001e528: fcmp      s8, #0.0
0001e52c: b.ls      #0x1e54c
0001e530: b         #0x1e5ec
0001e534: mov       x0, x22
0001e538: bl        #0x85d1c ; ->_objc_release
0001e53c: mov       x0, x22
0001e540: bl        #0x85d1c ; ->_objc_release
0001e544: mov       x0, x21
0001e548: bl        #0x85d1c ; ->_objc_release
0001e54c: ldr       x0, [x24, #0x518]
0001e550: bl        #0x873c0 ; ->objc_msgSend$count
0001e554: cbnz      x0, #0x1e5ec
0001e558: strb      wzr, [x25, #0x688]
0001e55c: adrp      x8, #0x2d0000
0001e560: ldrb      w9, [x8, #0x6a8]
0001e564: cmp       w9, #1
0001e568: b.ne      #0x1e580
0001e56c: strb      wzr, [x8, #0x6a8]
0001e570: adrp      x8, #0x2d1000
0001e574: ldr       w9, [x8, #0x8f4]
0001e578: add       w9, w9, #1
0001e57c: str       w9, [x8, #0x8f4]
0001e580: adrp      x21, #0x2d0000
0001e584: ldr       x0, [x21, #0x590]
0001e588: cbz       x0, #0x1e5a8
0001e58c: mov       w2, #0
0001e590: bl        #0x88b80 ; ->objc_msgSend$setSelected:
0001e594: ldr       x0, [x21, #0x590]
0001e598: adrp      x2, #0xa8000
0001e59c: add       x2, x2, #0x678 ; GOT->___CFConstantStringClassReference
0001e5a0: mov       x3, #0
0001e5a4: bl        #0x88de0 ; ->objc_msgSend$setTitle:forState:
0001e5a8: adrp      x22, #0x2d0000
0001e5ac: ldr       x0, [x22, #0x598]
0001e5b0: cbz       x0, #0x1e5e0
0001e5b4: mov       w2, #0
0001e5b8: bl        #0x88b80 ; ->objc_msgSend$setSelected:
0001e5bc: bl        #0x86be0 ; ->[_OBJC_CLASS_$_UIColor systemGreenColor]
0001e5c0: mov       x29, x29
0001e5c4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001e5c8: mov       x21, x0
0001e5cc: ldr       x0, [x22, #0x598]
0001e5d0: mov       x2, x21
0001e5d4: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0001e5d8: mov       x0, x21
0001e5dc: bl        #0x85d1c ; ->_objc_release
0001e5e0: adrp      x2, #0xa8000
0001e5e4: add       x2, x2, #0xb98 ; GOT->___CFConstantStringClassReference
0001e5e8: bl        #0x86a60
0001e5ec: mov       x0, x20
0001e5f0: bl        #0x85d1c ; ->_objc_release
0001e5f4: bl        #0x865e0
0001e5f8: adrp      x8, #0x2d0000
0001e5fc: ldr       x20, [x8, #0x5a0]
0001e600: str       xzr, [x8, #0x5a0]
0001e604: mov       x0, x20
0001e608: bl        #0x85d28 ; ->_objc_retain
0001e60c: bl        #0x85d1c ; ->_objc_release
0001e610: mov       x0, x20
0001e614: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
0001e618: mov       x0, x20
0001e61c: bl        #0x85d1c ; ->_objc_release
0001e620: adrp      x0, #0xac000
0001e624: ldr       x0, [x0, #0xa60] ; "o"
0001e628: adrp      x1, #0xa2000
0001e62c: add       x1, x1, #0x130 ; GOT->__NSConcreteGlobalBlock
0001e630: bl        #0x85b60 ; ->_dispatch_async
0001e634: mov       x0, x19
0001e638: ldp       x29, x30, [sp, #0x50]
0001e63c: ldp       x20, x19, [sp, #0x40]
0001e640: ldp       x22, x21, [sp, #0x30]
0001e644: ldp       x24, x23, [sp, #0x20]
0001e648: ldp       x26, x25, [sp, #0x10]
0001e64c: ldp       d9, d8, [sp], #0x60
0001e650: b         #0x85d1c ; ->_objc_release
0001e654: adrp      x0, #0x2d0000
0001e658: add       x0, x0, #0xf48
0001e65c: adrp      x1, #0xa1000
0001e660: add       x1, x1, #0x130 ; GOT->__NSConcreteGlobalBlock
0001e664: bl        #0x85b78 ; ->_dispatch_once
0001e668: b         #0x1e414
0001e66c: adrp      x0, #0x2d0000
0001e670: add       x0, x0, #0xf78
0001e674: adrp      x1, #0xa1000
0001e678: add       x1, x1, #0x170 ; GOT->__NSConcreteGlobalBlock
0001e67c: bl        #0x85b78 ; ->_dispatch_once
0001e680: b         #0x1e4a4
0001e684: b         #0x1e6bc
0001e688: b         #0x1e6bc
0001e68c: b         #0x1e6dc
0001e690: mov       x22, x0
0001e694: mov       x0, x21
0001e698: b         #0x1e6d4
0001e69c: mov       x23, x22
0001e6a0: mov       x22, x0
0001e6a4: mov       x0, x23
0001e6a8: bl        #0x85d1c ; ->_objc_release
0001e6ac: mov       x0, x23
0001e6b0: bl        #0x85d1c ; ->_objc_release
0001e6b4: b         #0x1e6c0
0001e6b8: b         #0x1e6cc
0001e6bc: mov       x22, x0
0001e6c0: mov       x0, x21
0001e6c4: bl        #0x85d1c ; ->_objc_release
0001e6c8: b         #0x1e6d0
0001e6cc: mov       x22, x0
0001e6d0: mov       x0, x20
0001e6d4: bl        #0x85d1c ; ->_objc_release
0001e6d8: b         #0x1e6e0
0001e6dc: mov       x22, x0
0001e6e0: mov       x0, x19
0001e6e4: bl        #0x85d1c ; ->_objc_release
0001e6e8: mov       x0, x22
0001e6ec: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x1ebcc size=0x278 -[ConfigHandler deleteSchemeFromList:] =====
0001ebcc: stp       x24, x23, [sp, #-0x40]!
0001ebd0: stp       x22, x21, [sp, #0x10]
0001ebd4: stp       x20, x19, [sp, #0x20]
0001ebd8: stp       x29, x30, [sp, #0x30]
0001ebdc: add       x29, sp, #0x30
0001ebe0: mov       x19, x2
0001ebe4: mov       x0, x2
0001ebe8: bl        #0x85d28 ; ->_objc_retain
0001ebec: mov       x0, x19
0001ebf0: bl        #0x891e0 ; ->objc_msgSend$tag
0001ebf4: mov       x20, x0
0001ebf8: adrp      x21, #0x2d0000
0001ebfc: ldr       x0, [x21, #0x508]
0001ec00: cbz       x0, #0x1ed9c
0001ec04: bl        #0x873c0 ; ->objc_msgSend$count
0001ec08: cmp       x20, #0
0001ec0c: cset      w8, mi
0001ec10: cmp       x0, #2
0001ec14: cset      w9, lo
0001ec18: csel      w10, wzr, w8, hs
0001ec1c: tbnz      w10, #0, #0x1ed9c
0001ec20: eor       w8, w8, w9
0001ec24: tbnz      w8, #0, #0x1ed9c
0001ec28: ldr       x0, [x21, #0x508]
0001ec2c: bl        #0x873c0 ; ->objc_msgSend$count
0001ec30: cmp       x20, x0
0001ec34: b.hs      #0x1ed9c
0001ec38: ldr       x0, [x21, #0x508]
0001ec3c: mov       x2, x20
0001ec40: bl        #0x88240 ; ->objc_msgSend$removeObjectAtIndex:
0001ec44: adrp      x20, #0x2d0000
0001ec48: ldr       x22, [x20, #0xf38]
0001ec4c: ldr       x0, [x21, #0x508]
0001ec50: bl        #0x873c0 ; ->objc_msgSend$count
0001ec54: cmp       x22, x0
0001ec58: b.lo      #0x1ec6c
0001ec5c: ldr       x0, [x21, #0x508]
0001ec60: bl        #0x873c0 ; ->objc_msgSend$count
0001ec64: sub       x8, x0, #1
0001ec68: str       x8, [x20, #0xf38]
0001ec6c: bl        #0x1e6f0
0001ec70: bl        #0x1c308
0001ec74: mov       x29, x29
0001ec78: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001ec7c: adrp      x9, #0x2d0000
0001ec80: ldr       x8, [x9, #0x510]
0001ec84: str       x0, [x9, #0x510]
0001ec88: mov       x0, x8
0001ec8c: bl        #0x85d1c ; ->_objc_release
0001ec90: bl        #0x1c800
0001ec94: mov       x29, x29
0001ec98: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001ec9c: adrp      x9, #0x2d0000
0001eca0: ldr       x8, [x9, #0x518]
0001eca4: str       x0, [x9, #0x518]
0001eca8: mov       x0, x8
0001ecac: bl        #0x85d1c ; ->_objc_release
0001ecb0: adrp      x8, #0x2d0000
0001ecb4: ldr       x0, [x8, #0x520]
0001ecb8: str       xzr, [x8, #0x520]
0001ecbc: bl        #0x85d1c ; ->_objc_release
0001ecc0: ldr       x0, [x21, #0x508]
0001ecc4: cbnz      x0, #0x1ecd0
0001ecc8: bl        #0x27a98
0001eccc: ldr       x0, [x21, #0x508]
0001ecd0: ldr       x22, [x20, #0xf38]
0001ecd4: bl        #0x873c0 ; ->objc_msgSend$count
0001ecd8: cmp       x22, x0
0001ecdc: b.hs      #0x1ed20
0001ece0: ldr       x0, [x21, #0x508]
0001ece4: ldr       x2, [x20, #0xf38]
0001ece8: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
0001ecec: mov       x29, x29
0001ecf0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001ecf4: mov       x20, x0
0001ecf8: adrp      x2, #0xa9000
0001ecfc: add       x2, x2, #0xd98 ; @" config"
0001ed00: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001ed04: mov       x29, x29
0001ed08: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001ed0c: mov       x21, x0
0001ed10: mov       x0, x20
0001ed14: bl        #0x85d1c ; ->_objc_release
0001ed18: mov       x20, x21
0001ed1c: b         #0x1ed24
0001ed20: mov       x20, #0
0001ed24: adrp      x8, #0x2d2000
0001ed28: ldr       x8, [x8, #0x1f8]
0001ed2c: cmn       x8, #1
0001ed30: b.ne      #0x1edf4
0001ed34: adrp      x8, #0x2d2000
0001ed38: ldr       x21, [x8, #0x1f0]
0001ed3c: mov       x0, x21
0001ed40: bl        #0x85d28 ; ->_objc_retain
0001ed44: mov       x0, x20
0001ed48: mov       x2, x21
0001ed4c: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001ed50: mov       x29, x29
0001ed54: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001ed58: adrp      x8, #0xa7000
0001ed5c: add       x8, x8, #0x478 ; @" mid"
0001ed60: cmp       x0, #0
0001ed64: csel      x22, x8, x0, eq
0001ed68: mov       x23, x0
0001ed6c: mov       x0, x22
0001ed70: bl        #0x85d28 ; ->_objc_retain
0001ed74: adrp      x8, #0xb9000
0001ed78: ldr       x0, [x8, #0x608] ; "xt
"
0001ed7c: str       x22, [x8, #0x608] ; "xt
"
0001ed80: bl        #0x85d1c ; ->_objc_release
0001ed84: mov       x0, x23
0001ed88: bl        #0x85d1c ; ->_objc_release
0001ed8c: mov       x0, x21
0001ed90: bl        #0x85d1c ; ->_objc_release
0001ed94: mov       x0, x20
0001ed98: bl        #0x85d1c ; ->_objc_release
0001ed9c: bl        #0x865e0
0001eda0: adrp      x8, #0x2d0000
0001eda4: ldr       x20, [x8, #0x5a0]
0001eda8: str       xzr, [x8, #0x5a0]
0001edac: mov       x0, x20
0001edb0: bl        #0x85d28 ; ->_objc_retain
0001edb4: bl        #0x85d1c ; ->_objc_release
0001edb8: mov       x0, x20
0001edbc: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
0001edc0: mov       x0, x20
0001edc4: bl        #0x85d1c ; ->_objc_release
0001edc8: adrp      x0, #0xac000
0001edcc: ldr       x0, [x0, #0xa60] ; "o"
0001edd0: adrp      x1, #0xa2000
0001edd4: add       x1, x1, #0x130 ; GOT->__NSConcreteGlobalBlock
0001edd8: bl        #0x85b60 ; ->_dispatch_async
0001eddc: mov       x0, x19
0001ede0: ldp       x29, x30, [sp, #0x30]
0001ede4: ldp       x20, x19, [sp, #0x20]
0001ede8: ldp       x22, x21, [sp, #0x10]
0001edec: ldp       x24, x23, [sp], #0x40
0001edf0: b         #0x85d1c ; ->_objc_release
0001edf4: adrp      x0, #0x2d2000
0001edf8: add       x0, x0, #0x1f8
0001edfc: adrp      x1, #0xa2000
0001ee00: add       x1, x1, #0xcd0 ; GOT->__NSConcreteGlobalBlock
0001ee04: bl        #0x85b78 ; ->_dispatch_once
0001ee08: b         #0x1ed34
0001ee0c: b         #0x1ee20
0001ee10: mov       x22, x0
0001ee14: mov       x0, x21
0001ee18: bl        #0x85d1c ; ->_objc_release
0001ee1c: b         #0x1ee24
0001ee20: mov       x22, x0
0001ee24: mov       x0, x20
0001ee28: bl        #0x85d1c ; ->_objc_release
0001ee2c: b         #0x1ee34
0001ee30: mov       x22, x0
0001ee34: mov       x0, x19
0001ee38: bl        #0x85d1c ; ->_objc_release
0001ee3c: mov       x0, x22
0001ee40: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x1ee44 size=0x6ec +[ConfigHandler saveAsNewScheme:] =====
0001ee44: stp       d9, d8, [sp, #-0x70]!
0001ee48: stp       x28, x27, [sp, #0x10]
0001ee4c: stp       x26, x25, [sp, #0x20]
0001ee50: stp       x24, x23, [sp, #0x30]
0001ee54: stp       x22, x21, [sp, #0x40]
0001ee58: stp       x20, x19, [sp, #0x50]
0001ee5c: stp       x29, x30, [sp, #0x60]
0001ee60: add       x29, sp, #0x60
0001ee64: mov       x22, x0
0001ee68: adrp      x8, #0x2d0000
0001ee6c: ldr       x0, [x8, #0x508]
0001ee70: bl        #0x873c0 ; ->objc_msgSend$count
0001ee74: cmp       x0, #5
0001ee78: b.lo      #0x1eea8
0001ee7c: adrp      x2, #0xa8000
0001ee80: add       x2, x2, #0xbb8 ; GOT->___CFConstantStringClassReference
0001ee84: mov       x0, x22
0001ee88: ldp       x29, x30, [sp, #0x60]
0001ee8c: ldp       x20, x19, [sp, #0x50]
0001ee90: ldp       x22, x21, [sp, #0x40]
0001ee94: ldp       x24, x23, [sp, #0x30]
0001ee98: ldp       x26, x25, [sp, #0x20]
0001ee9c: ldp       x28, x27, [sp, #0x10]
0001eea0: ldp       d9, d8, [sp], #0x70
0001eea4: b         #0x88f20 ; ->objc_msgSend$showHint:
0001eea8: adrp      x8, #0x2d0000
0001eeac: ldr       x19, [x8, #0x5a0]
0001eeb0: mov       x0, x19
0001eeb4: bl        #0x85d28 ; ->_objc_retain
0001eeb8: cbz       x19, #0x1f3e8
0001eebc: adrp      x24, #0xb2000
0001eec0: ldr       x0, [x24, #0x628] ; GOT->_OBJC_CLASS_$_UIView
0001eec4: bl        #0x85c68 ; ->_objc_alloc
0001eec8: mov       x20, x0
0001eecc: mov       x0, x19
0001eed0: bl        #0x87080 ; ->objc_msgSend$bounds
0001eed4: mov       x0, x20
0001eed8: bl        #0x879c0 ; ->objc_msgSend$initWithFrame:
0001eedc: mov       x20, x0
0001eee0: bl        #0x86040 ; ->[_OBJC_CLASS_$_UIColor blackColor]
0001eee4: mov       x29, x29
0001eee8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001eeec: mov       x21, x0
0001eef0: adrp      x8, #0x92000
0001eef4: ldr       d0, [x8, #0xa70]
0001eef8: bl        #0x87220 ; ->objc_msgSend$colorWithAlphaComponent:
0001eefc: mov       x29, x29
0001ef00: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001ef04: mov       x23, x0
0001ef08: mov       x0, x20
0001ef0c: mov       x2, x23
0001ef10: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0001ef14: mov       x0, x23
0001ef18: bl        #0x85d1c ; ->_objc_release
0001ef1c: mov       x0, x21
0001ef20: bl        #0x85d1c ; ->_objc_release
0001ef24: mov       x0, x20
0001ef28: mov       w2, #0x378
0001ef2c: bl        #0x88ca0 ; ->objc_msgSend$setTag:
0001ef30: mov       x0, x19
0001ef34: mov       x2, x20
0001ef38: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
0001ef3c: mov       x0, x19
0001ef40: bl        #0x87080 ; ->objc_msgSend$bounds
0001ef44: mov       v8.16b, v2.16b
0001ef48: ldr       x0, [x24, #0x628] ; GOT->_OBJC_CLASS_$_UIView
0001ef4c: bl        #0x85c68 ; ->_objc_alloc
0001ef50: mov       x21, x0
0001ef54: mov       x0, x19
0001ef58: bl        #0x87080 ; ->objc_msgSend$bounds
0001ef5c: mov       x8, #-0x3fbc000000000000
0001ef60: fmov      d0, x8
0001ef64: fadd      d8, d8, d0
0001ef68: mov       x8, #-0x3f9c000000000000
0001ef6c: fmov      d0, x8
0001ef70: fadd      d0, d3, d0
0001ef74: fmov      d1, #0.50000000
0001ef78: fmul      d1, d0, d1
0001ef7c: mov       x8, #0x4064000000000000
0001ef80: fmov      d3, x8
0001ef84: fmov      d0, #20.00000000
0001ef88: mov       x0, x21
0001ef8c: mov       v2.16b, v8.16b
0001ef90: bl        #0x879c0 ; ->objc_msgSend$initWithFrame:
0001ef94: mov       x21, x0
0001ef98: bl        #0x86cc0 ; ->[_OBJC_CLASS_$_UIColor whiteColor]
0001ef9c: mov       x29, x29
0001efa0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001efa4: mov       x23, x0
0001efa8: mov       x0, x21
0001efac: mov       x2, x23
0001efb0: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0001efb4: mov       x0, x23
0001efb8: bl        #0x85d1c ; ->_objc_release
0001efbc: mov       x0, x21
0001efc0: bl        #0x87cc0 ; ->objc_msgSend$layer
0001efc4: mov       x29, x29
0001efc8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001efcc: mov       x23, x0
0001efd0: fmov      d0, #16.00000000
0001efd4: bl        #0x88680 ; ->objc_msgSend$setCornerRadius:
0001efd8: mov       x0, x23
0001efdc: bl        #0x85d1c ; ->_objc_release
0001efe0: mov       x0, x20
0001efe4: mov       x2, x21
0001efe8: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
0001efec: adrp      x8, #0xb2000
0001eff0: ldr       x0, [x8, #0x560] ; GOT->_OBJC_CLASS_$_UILabel
0001eff4: bl        #0x85c68 ; ->_objc_alloc
0001eff8: fmov      d0, xzr
0001effc: fmov      d1, #15.00000000
0001f000: fmov      d3, #30.00000000
0001f004: mov       v2.16b, v8.16b
0001f008: bl        #0x879c0 ; ->objc_msgSend$initWithFrame:
0001f00c: mov       x23, x0
0001f010: adrp      x2, #0xa8000
0001f014: add       x2, x2, #0xbd8 ; GOT->___CFConstantStringClassReference
0001f018: bl        #0x88cc0 ; ->objc_msgSend$setText:
0001f01c: bl        #0x86040 ; ->[_OBJC_CLASS_$_UIColor blackColor]
0001f020: mov       x29, x29
0001f024: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f028: mov       x24, x0
0001f02c: mov       x0, x23
0001f030: mov       x2, x24
0001f034: bl        #0x88d00 ; ->objc_msgSend$setTextColor:
0001f038: mov       x0, x24
0001f03c: bl        #0x85d1c ; ->_objc_release
0001f040: fmov      d0, #16.00000000
0001f044: bl        #0x86060 ; ->[_OBJC_CLASS_$_UIFont boldSystemFontOfSize:]
0001f048: mov       x29, x29
0001f04c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f050: mov       x24, x0
0001f054: mov       x0, x23
0001f058: mov       x2, x24
0001f05c: bl        #0x88740 ; ->objc_msgSend$setFont:
0001f060: mov       x0, x24
0001f064: bl        #0x85d1c ; ->_objc_release
0001f068: mov       x0, x23
0001f06c: mov       w2, #1
0001f070: bl        #0x88ce0 ; ->objc_msgSend$setTextAlignment:
0001f074: mov       x0, x21
0001f078: mov       x2, x23
0001f07c: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
0001f080: adrp      x8, #0xb2000
0001f084: ldr       x0, [x8, #0x650] ; GOT->_OBJC_CLASS_$_UITextField
0001f088: bl        #0x85c68 ; ->_objc_alloc
0001f08c: fmov      d0, #-30.00000000
0001f090: fadd      d2, d8, d0
0001f094: mov       x8, #0x800000000000
0001f098: movk      x8, #0x404b, lsl #48
0001f09c: fmov      d1, x8
0001f0a0: mov       x8, #0x4042000000000000
0001f0a4: fmov      d3, x8
0001f0a8: fmov      d0, #15.00000000
0001f0ac: bl        #0x879c0 ; ->objc_msgSend$initWithFrame:
0001f0b0: mov       x24, x0
0001f0b4: mov       x8, #0x6666666666666666
0001f0b8: movk      x8, #0x3fee, lsl #48
0001f0bc: fmov      d0, x8
0001f0c0: fmov      d1, #1.00000000
0001f0c4: bl        #0x86420 ; ->[_OBJC_CLASS_$_UIColor colorWithWhite:alpha:]
0001f0c8: mov       x29, x29
0001f0cc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f0d0: mov       x25, x0
0001f0d4: mov       x0, x24
0001f0d8: mov       x2, x25
0001f0dc: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0001f0e0: mov       x0, x25
0001f0e4: bl        #0x85d1c ; ->_objc_release
0001f0e8: bl        #0x86040 ; ->[_OBJC_CLASS_$_UIColor blackColor]
0001f0ec: mov       x29, x29
0001f0f0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f0f4: mov       x25, x0
0001f0f8: mov       x0, x24
0001f0fc: mov       x2, x25
0001f100: bl        #0x88d00 ; ->objc_msgSend$setTextColor:
0001f104: mov       x0, x25
0001f108: bl        #0x85d1c ; ->_objc_release
0001f10c: fmov      d0, #14.00000000
0001f110: bl        #0x86ba0 ; ->[_OBJC_CLASS_$_UIFont systemFontOfSize:]
0001f114: mov       x29, x29
0001f118: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f11c: mov       x25, x0
0001f120: mov       x0, x24
0001f124: mov       x2, x25
0001f128: bl        #0x88740 ; ->objc_msgSend$setFont:
0001f12c: mov       x0, x25
0001f130: bl        #0x85d1c ; ->_objc_release
0001f134: adrp      x2, #0xa8000
0001f138: add       x2, x2, #0xbf8 ; GOT->___CFConstantStringClassReference
0001f13c: mov       x0, x24
0001f140: bl        #0x88ac0 ; ->objc_msgSend$setPlaceholder:
0001f144: mov       x0, x24
0001f148: bl        #0x87cc0 ; ->objc_msgSend$layer
0001f14c: mov       x29, x29
0001f150: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f154: mov       x25, x0
0001f158: fmov      d0, #8.00000000
0001f15c: bl        #0x88680 ; ->objc_msgSend$setCornerRadius:
0001f160: mov       x0, x25
0001f164: bl        #0x85d1c ; ->_objc_release
0001f168: mov       x0, x24
0001f16c: mov       w2, #0x379
0001f170: bl        #0x88ca0 ; ->objc_msgSend$setTag:
0001f174: mov       x0, x21
0001f178: mov       x2, x24
0001f17c: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
0001f180: mov       x0, x24
0001f184: bl        #0x87040 ; ->objc_msgSend$becomeFirstResponder
0001f188: mov       w2, #1
0001f18c: bl        #0x86080 ; ->[_OBJC_CLASS_$_UIButton buttonWithType:]
0001f190: mov       x29, x29
0001f194: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f198: mov       x25, x0
0001f19c: mov       x8, #0x800000000000
0001f1a0: movk      x8, #0xc046, lsl #48
0001f1a4: fmov      d0, x8
0001f1a8: fadd      d0, d8, d0
0001f1ac: fmov      d1, #0.50000000
0001f1b0: fmul      d8, d0, d1
0001f1b4: mov       x8, #0x400000000000
0001f1b8: movk      x8, #0x405a, lsl #48
0001f1bc: fmov      d1, x8
0001f1c0: mov       x8, #0x4042000000000000
0001f1c4: fmov      d3, x8
0001f1c8: fmov      d0, #15.00000000
0001f1cc: mov       v2.16b, v8.16b
0001f1d0: bl        #0x88760 ; ->objc_msgSend$setFrame:
0001f1d4: adrp      x2, #0xa8000
0001f1d8: add       x2, x2, #0xc18 ; GOT->___CFConstantStringClassReference
0001f1dc: mov       x0, x25
0001f1e0: mov       x3, #0
0001f1e4: bl        #0x88de0 ; ->objc_msgSend$setTitle:forState:
0001f1e8: bl        #0x86bc0 ; ->[_OBJC_CLASS_$_UIColor systemGrayColor]
0001f1ec: mov       x29, x29
0001f1f0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f1f4: mov       x26, x0
0001f1f8: mov       x0, x25
0001f1fc: mov       x2, x26
0001f200: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0001f204: mov       x0, x26
0001f208: bl        #0x85d1c ; ->_objc_release
0001f20c: bl        #0x86cc0 ; ->[_OBJC_CLASS_$_UIColor whiteColor]
0001f210: mov       x29, x29
0001f214: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f218: mov       x26, x0
0001f21c: mov       x0, x25
0001f220: mov       x2, x26
0001f224: mov       x3, #0
0001f228: bl        #0x88e00 ; ->objc_msgSend$setTitleColor:forState:
0001f22c: mov       x0, x26
0001f230: bl        #0x85d1c ; ->_objc_release
0001f234: mov       x0, x25
0001f238: bl        #0x87cc0 ; ->objc_msgSend$layer
0001f23c: mov       x29, x29
0001f240: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f244: mov       x26, x0
0001f248: fmov      d0, #8.00000000
0001f24c: bl        #0x88680 ; ->objc_msgSend$setCornerRadius:
0001f250: mov       x0, x26
0001f254: bl        #0x85d1c ; ->_objc_release
0001f258: adrp      x8, #0xb1000
0001f25c: ldr       x27, [x8, #0x6e0]
0001f260: mov       x0, x25
0001f264: mov       x2, x22
0001f268: mov       x3, x27
0001f26c: mov       w4, #0x40
0001f270: bl        #0x86ee0 ; ->objc_msgSend$addTarget:action:forControlEvents:
0001f274: mov       x0, x21
0001f278: mov       x2, x25
0001f27c: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
0001f280: mov       w2, #1
0001f284: bl        #0x86080 ; ->[_OBJC_CLASS_$_UIButton buttonWithType:]
0001f288: mov       x29, x29
0001f28c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f290: mov       x26, x0
0001f294: fmov      d0, #15.00000000
0001f298: fadd      d1, d8, d0
0001f29c: fadd      d0, d1, d0
0001f2a0: mov       x8, #0x400000000000
0001f2a4: movk      x8, #0x405a, lsl #48
0001f2a8: fmov      d1, x8
0001f2ac: mov       x8, #0x4042000000000000
0001f2b0: fmov      d3, x8
0001f2b4: mov       v2.16b, v8.16b
0001f2b8: bl        #0x88760 ; ->objc_msgSend$setFrame:
0001f2bc: adrp      x2, #0xa8000
0001f2c0: add       x2, x2, #0xc38 ; GOT->___CFConstantStringClassReference
0001f2c4: mov       x0, x26
0001f2c8: mov       x3, #0
0001f2cc: bl        #0x88de0 ; ->objc_msgSend$setTitle:forState:
0001f2d0: bl        #0x86be0 ; ->[_OBJC_CLASS_$_UIColor systemGreenColor]
0001f2d4: mov       x29, x29
0001f2d8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f2dc: mov       x28, x0
0001f2e0: mov       x0, x26
0001f2e4: mov       x2, x28
0001f2e8: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0001f2ec: mov       x0, x28
0001f2f0: bl        #0x85d1c ; ->_objc_release
0001f2f4: bl        #0x86cc0 ; ->[_OBJC_CLASS_$_UIColor whiteColor]
0001f2f8: mov       x29, x29
0001f2fc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f300: mov       x28, x0
0001f304: mov       x0, x26
0001f308: mov       x2, x28
0001f30c: mov       x3, #0
0001f310: bl        #0x88e00 ; ->objc_msgSend$setTitleColor:forState:
0001f314: mov       x0, x28
0001f318: bl        #0x85d1c ; ->_objc_release
0001f31c: mov       x0, x26
0001f320: bl        #0x87cc0 ; ->objc_msgSend$layer
0001f324: mov       x29, x29
0001f328: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f32c: mov       x28, x0
0001f330: fmov      d0, #8.00000000
0001f334: bl        #0x88680 ; ->objc_msgSend$setCornerRadius:
0001f338: mov       x0, x28
0001f33c: bl        #0x85d1c ; ->_objc_release
0001f340: adrp      x8, #0xb1000
0001f344: ldr       x3, [x8, #0x278] ; "@^	"
0001f348: mov       x0, x26
0001f34c: mov       x2, x22
0001f350: mov       w4, #0x40
0001f354: bl        #0x86ee0 ; ->objc_msgSend$addTarget:action:forControlEvents:
0001f358: mov       x0, x21
0001f35c: mov       x2, x26
0001f360: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
0001f364: adrp      x1, #0x93000
0001f368: add       x1, x1, #0x2b5 ; "field"
0001f36c: mov       x0, x26
0001f370: mov       x2, x24
0001f374: mov       w3, #0x301
0001f378: bl        #0x85d64 ; ->_objc_setAssociatedObject
0001f37c: adrp      x8, #0xb2000
0001f380: ldr       x0, [x8, #0x568] ; GOT->_OBJC_CLASS_$_UITapGestureRecognizer
0001f384: bl        #0x85c68 ; ->_objc_alloc
0001f388: mov       x2, x22
0001f38c: mov       x3, x27
0001f390: bl        #0x87a80 ; ->objc_msgSend$initWithTarget:action:
0001f394: mov       x27, x0
0001f398: mov       x0, x20
0001f39c: mov       x2, x27
0001f3a0: bl        #0x86e40 ; ->objc_msgSend$addGestureRecognizer:
0001f3a4: mov       x0, x21
0001f3a8: mov       w2, #1
0001f3ac: bl        #0x88e60 ; ->objc_msgSend$setUserInteractionEnabled:
0001f3b0: mov       x0, x27
0001f3b4: bl        #0x85d1c ; ->_objc_release
0001f3b8: mov       x0, x26
0001f3bc: bl        #0x85d1c ; ->_objc_release
0001f3c0: mov       x0, x25
0001f3c4: bl        #0x85d1c ; ->_objc_release
0001f3c8: mov       x0, x24
0001f3cc: bl        #0x85d1c ; ->_objc_release
0001f3d0: mov       x0, x23
0001f3d4: bl        #0x85d1c ; ->_objc_release
0001f3d8: mov       x0, x21
0001f3dc: bl        #0x85d1c ; ->_objc_release
0001f3e0: mov       x0, x20
0001f3e4: bl        #0x85d1c ; ->_objc_release
0001f3e8: mov       x0, x19
0001f3ec: ldp       x29, x30, [sp, #0x60]
0001f3f0: ldp       x20, x19, [sp, #0x50]
0001f3f4: ldp       x22, x21, [sp, #0x40]
0001f3f8: ldp       x24, x23, [sp, #0x30]
0001f3fc: ldp       x26, x25, [sp, #0x20]
0001f400: ldp       x28, x27, [sp, #0x10]
0001f404: ldp       d9, d8, [sp], #0x70
0001f408: b         #0x85d1c ; ->_objc_release
0001f40c: b         #0x1f414
0001f410: b         #0x1f414
0001f414: mov       x22, x0
0001f418: mov       x0, x28
0001f41c: b         #0x1f498
0001f420: mov       x22, x0
0001f424: b         #0x1f4f0
0001f428: b         #0x1f4e4
0001f42c: b         #0x1f4e4
0001f430: b         #0x1f4e4
0001f434: b         #0x1f4fc
0001f438: mov       x22, x0
0001f43c: b         #0x1f4f0
0001f440: mov       x22, x0
0001f444: b         #0x1f4f0
0001f448: mov       x22, x0
0001f44c: b         #0x1f4f0
0001f450: mov       x22, x0
0001f454: b         #0x1f4f0
0001f458: b         #0x1f4fc
0001f45c: b         #0x1f4fc
0001f460: mov       x22, x0
0001f464: b         #0x1f508
0001f468: mov       x22, x0
0001f46c: b         #0x1f508
0001f470: mov       x22, x0
0001f474: b         #0x1f518
0001f478: mov       x22, x0
0001f47c: b         #0x1f518
0001f480: mov       x22, x0
0001f484: b         #0x1f508
0001f488: mov       x22, x0
0001f48c: b         #0x1f510
0001f490: mov       x22, x0
0001f494: mov       x0, x27
0001f498: bl        #0x85d1c ; ->_objc_release
0001f49c: b         #0x1f4e8
0001f4a0: b         #0x1f4e4
0001f4a4: mov       x22, x0
0001f4a8: b         #0x1f508
0001f4ac: mov       x22, x0
0001f4b0: b         #0x1f510
0001f4b4: mov       x22, x0
0001f4b8: b         #0x1f518
0001f4bc: mov       x22, x0
0001f4c0: b         #0x1f510
0001f4c4: mov       x22, x0
0001f4c8: b         #0x1f518
0001f4cc: mov       x22, x0
0001f4d0: b         #0x1f520
0001f4d4: mov       x22, x0
0001f4d8: b         #0x1f508
0001f4dc: mov       x22, x0
0001f4e0: b         #0x1f4f0
0001f4e4: mov       x22, x0
0001f4e8: mov       x0, x26
0001f4ec: bl        #0x85d1c ; ->_objc_release
0001f4f0: mov       x0, x25
0001f4f4: bl        #0x85d1c ; ->_objc_release
0001f4f8: b         #0x1f500
0001f4fc: mov       x22, x0
0001f500: mov       x0, x24
0001f504: bl        #0x85d1c ; ->_objc_release
0001f508: mov       x0, x23
0001f50c: bl        #0x85d1c ; ->_objc_release
0001f510: mov       x0, x21
0001f514: bl        #0x85d1c ; ->_objc_release
0001f518: mov       x0, x20
0001f51c: bl        #0x85d1c ; ->_objc_release
0001f520: mov       x0, x19
0001f524: bl        #0x85d1c ; ->_objc_release
0001f528: mov       x0, x22
0001f52c: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x1f530 size=0x50 +[ConfigHandler dismissNamePopup] =====
0001f530: stp       x20, x19, [sp, #-0x20]!
0001f534: stp       x29, x30, [sp, #0x10]
0001f538: add       x29, sp, #0x10
0001f53c: adrp      x8, #0x2d0000
0001f540: ldr       x0, [x8, #0x5a0]
0001f544: mov       w2, #0x378
0001f548: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
0001f54c: mov       x29, x29
0001f550: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f554: mov       x19, x0
0001f558: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
0001f55c: mov       x0, x19
0001f560: ldp       x29, x30, [sp, #0x10]
0001f564: ldp       x20, x19, [sp], #0x20
0001f568: b         #0x85d1c ; ->_objc_release
0001f56c: mov       x20, x0
0001f570: mov       x0, x19
0001f574: bl        #0x85d1c ; ->_objc_release
0001f578: mov       x0, x20
0001f57c: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x1f580 size=0x145c +[ConfigHandler doSaveNewScheme:] =====
0001f580: stp       d9, d8, [sp, #-0x70]!
0001f584: stp       x28, x27, [sp, #0x10]
0001f588: stp       x26, x25, [sp, #0x20]
0001f58c: stp       x24, x23, [sp, #0x30]
0001f590: stp       x22, x21, [sp, #0x40]
0001f594: stp       x20, x19, [sp, #0x50]
0001f598: stp       x29, x30, [sp, #0x60]
0001f59c: add       x29, sp, #0x60
0001f5a0: sub       sp, sp, #0x260
0001f5a4: mov       x19, x2
0001f5a8: mov       x23, x0
0001f5ac: adrp      x8, #0xac000
0001f5b0: ldr       x8, [x8, #0xa58] ; "n"
0001f5b4: ldr       x8, [x8]
0001f5b8: stur      x8, [x29, #-0x70]
0001f5bc: mov       x0, x2
0001f5c0: bl        #0x85d28 ; ->_objc_retain
0001f5c4: adrp      x1, #0x93000
0001f5c8: add       x1, x1, #0x2b5 ; "field"
0001f5cc: str       x19, [sp, #0x18]
0001f5d0: mov       x0, x19
0001f5d4: bl        #0x85ce0 ; ->_objc_getAssociatedObject
0001f5d8: mov       x29, x29
0001f5dc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f5e0: mov       x25, x0
0001f5e4: bl        #0x89200 ; ->objc_msgSend$text
0001f5e8: mov       x29, x29
0001f5ec: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f5f0: mov       x19, x0
0001f5f4: bl        #0x87ce0 ; ->objc_msgSend$length
0001f5f8: adrp      x21, #0xa8000
0001f5fc: add       x21, x21, #0xc58 ; GOT->___CFConstantStringClassReference
0001f600: cbz       x0, #0x1f624
0001f604: mov       x0, x25
0001f608: bl        #0x89200 ; ->objc_msgSend$text
0001f60c: mov       x29, x29
0001f610: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f614: bl        #0x85d28 ; ->_objc_retain
0001f618: str       x0, [sp, #0x20]
0001f61c: bl        #0x85d1c ; ->_objc_release
0001f620: b         #0x1f628
0001f624: str       x21, [sp, #0x20]
0001f628: mov       x0, x19
0001f62c: bl        #0x85d1c ; ->_objc_release
0001f630: mov       x0, x23
0001f634: bl        #0x87200 ; ->objc_msgSend$collectConfigFromUI
0001f638: mov       x29, x29
0001f63c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f640: mov       x24, x0
0001f644: ldr       x0, [sp, #0x20]
0001f648: bl        #0x85d28 ; ->_objc_retain
0001f64c: mov       x0, x24
0001f650: bl        #0x85d28 ; ->_objc_retain
0001f654: adrp      x27, #0x2d0000
0001f658: ldr       x0, [x27, #0x508]
0001f65c: cbnz      x0, #0x1f668
0001f660: bl        #0x27a98
0001f664: ldr       x0, [x27, #0x508]
0001f668: bl        #0x873c0 ; ->objc_msgSend$count
0001f66c: cmp       x0, #4
0001f670: b.hi      #0x20388
0001f674: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
0001f678: mov       x29, x29
0001f67c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f680: str       x0, [sp, #0x28]
0001f684: ldr       x0, [x27, #0x508]
0001f688: cbnz      x0, #0x1f694
0001f68c: bl        #0x27a98
0001f690: ldr       x0, [x27, #0x508]
0001f694: adrp      x28, #0x2d0000
0001f698: ldr       x19, [x28, #0xf38]
0001f69c: bl        #0x873c0 ; ->objc_msgSend$count
0001f6a0: cmp       x19, x0
0001f6a4: b.hs      #0x1f6e8
0001f6a8: ldr       x0, [x27, #0x508]
0001f6ac: ldr       x2, [x28, #0xf38]
0001f6b0: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
0001f6b4: mov       x29, x29
0001f6b8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f6bc: mov       x19, x0
0001f6c0: adrp      x2, #0xa9000
0001f6c4: add       x2, x2, #0xd98 ; @" config"
0001f6c8: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001f6cc: mov       x29, x29
0001f6d0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f6d4: str       x0, [sp, #0x10]
0001f6d8: mov       x0, x19
0001f6dc: bl        #0x85d1c ; ->_objc_release
0001f6e0: cbnz      x24, #0x1f6f0
0001f6e4: b         #0x1f708
0001f6e8: str       xzr, [sp, #0x10]
0001f6ec: cbz       x24, #0x1f708
0001f6f0: mov       x0, x24
0001f6f4: bl        #0x873c0 ; ->objc_msgSend$count
0001f6f8: cbz       x0, #0x1f708
0001f6fc: ldr       x0, [sp, #0x28]
0001f700: mov       x2, x24
0001f704: bl        #0x86e20 ; ->objc_msgSend$addEntriesFromDictionary:
0001f708: adrp      x8, #0x2d0000
0001f70c: ldr       x0, [x8, #0x510]
0001f710: bl        #0x873c0 ; ->objc_msgSend$count
0001f714: stp       x25, x24, [sp, #0x40]
0001f718: str       x23, [sp, #8]
0001f71c: cbz       x0, #0x1f950
0001f720: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
0001f724: mov       x29, x29
0001f728: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f72c: mov       x26, x0
0001f730: movi      v0.16b, #0
0001f734: stp       q0, q0, [sp, #0xb0]
0001f738: stp       q0, q0, [sp, #0x90]
0001f73c: adrp      x8, #0x2d0000
0001f740: ldr       x0, [x8, #0x510]
0001f744: bl        #0x85d28 ; ->_objc_retain
0001f748: add       x2, sp, #0x90
0001f74c: sub       x3, x29, #0xf0
0001f750: str       x0, [sp, #0x38]
0001f754: mov       w4, #0x10
0001f758: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
0001f75c: mov       x28, x0
0001f760: cbz       x0, #0x1f8f4
0001f764: ldr       x8, [sp, #0xa0]
0001f768: ldr       x23, [x8]
0001f76c: mov       x27, #0
0001f770: ldr       x8, [sp, #0xa0]
0001f774: ldr       x8, [x8]
0001f778: cmp       x8, x23
0001f77c: b.eq      #0x1f788
0001f780: ldr       x0, [sp, #0x38]
0001f784: bl        #0x85cc8 ; ->_objc_enumerationMutation
0001f788: ldr       x8, [sp, #0x98]
0001f78c: ldr       x22, [x8, x27, lsl #3]
0001f790: adrp      x8, #0x2d2000
0001f794: ldr       x8, [x8, #0x228]
0001f798: cmn       x8, #1
0001f79c: b.ne      #0x1f8a8
0001f7a0: adrp      x8, #0x2d2000
0001f7a4: ldr       x24, [x8, #0x220]
0001f7a8: mov       x0, x24
0001f7ac: bl        #0x85d28 ; ->_objc_retain
0001f7b0: str       x24, [sp, #0x1a0]
0001f7b4: mov       x0, x22
0001f7b8: bl        #0x87120 ; ->objc_msgSend$center
0001f7bc: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
0001f7c0: mov       x29, x29
0001f7c4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f7c8: mov       x20, x0
0001f7cc: str       x0, [sp, #0x1b8]
0001f7d0: adrp      x8, #0x2d2000
0001f7d4: ldr       x8, [x8, #0x248]
0001f7d8: cmn       x8, #1
0001f7dc: b.ne      #0x1f8c0
0001f7e0: adrp      x8, #0x2d2000
0001f7e4: ldr       x25, [x8, #0x240]
0001f7e8: mov       x0, x25
0001f7ec: bl        #0x85d28 ; ->_objc_retain
0001f7f0: str       x25, [sp, #0x1a8]
0001f7f4: mov       x0, x22
0001f7f8: bl        #0x87120 ; ->objc_msgSend$center
0001f7fc: mov       v0.16b, v1.16b
0001f800: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
0001f804: mov       x29, x29
0001f808: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f80c: mov       x19, x0
0001f810: str       x0, [sp, #0x1c0]
0001f814: adrp      x8, #0xa8000
0001f818: add       x8, x8, #0xa78 ; @" radius"
0001f81c: str       x8, [sp, #0x1b0]
0001f820: mov       x0, x22
0001f824: bl        #0x880a0 ; ->objc_msgSend$radius
0001f828: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
0001f82c: mov       x29, x29
0001f830: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f834: mov       x22, x0
0001f838: str       x0, [sp, #0x1c8]
0001f83c: add       x2, sp, #0x1b8
0001f840: add       x3, sp, #0x1a0
0001f844: mov       w4, #3
0001f848: bl        #0x865c0 ; ->[_OBJC_CLASS_$_NSDictionary dictionaryWithObjects:forKeys:count:]
0001f84c: mov       x29, x29
0001f850: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f854: mov       x21, x0
0001f858: mov       x0, x26
0001f85c: mov       x2, x21
0001f860: bl        #0x86e60 ; ->objc_msgSend$addObject:
0001f864: mov       x0, x21
0001f868: bl        #0x85d1c ; ->_objc_release
0001f86c: mov       x0, x22
0001f870: bl        #0x85d1c ; ->_objc_release
0001f874: mov       x0, x19
0001f878: bl        #0x85d1c ; ->_objc_release
0001f87c: mov       x0, x25
0001f880: bl        #0x85d1c ; ->_objc_release
0001f884: mov       x0, x20
0001f888: bl        #0x85d1c ; ->_objc_release
0001f88c: mov       x0, x24
0001f890: bl        #0x85d1c ; ->_objc_release
0001f894: add       x27, x27, #1
0001f898: cmp       x28, x27
0001f89c: ldp       x25, x24, [sp, #0x40]
0001f8a0: b.ne      #0x1f770
0001f8a4: b         #0x1f8d8
0001f8a8: adrp      x0, #0x2d2000
0001f8ac: add       x0, x0, #0x228
0001f8b0: adrp      x1, #0xa2000
0001f8b4: add       x1, x1, #0xd10 ; GOT->__NSConcreteGlobalBlock
0001f8b8: bl        #0x85b78 ; ->_dispatch_once
0001f8bc: b         #0x1f7a0
0001f8c0: adrp      x0, #0x2d2000
0001f8c4: add       x0, x0, #0x248
0001f8c8: adrp      x1, #0xa2000
0001f8cc: add       x1, x1, #0xd50 ; GOT->__NSConcreteGlobalBlock
0001f8d0: bl        #0x85b78 ; ->_dispatch_once
0001f8d4: b         #0x1f7e0
0001f8d8: add       x2, sp, #0x90
0001f8dc: sub       x3, x29, #0xf0
0001f8e0: ldr       x0, [sp, #0x38]
0001f8e4: mov       w4, #0x10
0001f8e8: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
0001f8ec: mov       x28, x0
0001f8f0: cbnz      x0, #0x1f76c
0001f8f4: ldr       x0, [sp, #0x38]
0001f8f8: bl        #0x85d1c ; ->_objc_release
0001f8fc: adrp      x8, #0x2d2000
0001f900: ldr       x8, [x8, #0x268]
0001f904: cmn       x8, #1
0001f908: b.ne      #0x20538
0001f90c: ldr       x23, [sp, #8]
0001f910: adrp      x21, #0xa8000
0001f914: add       x21, x21, #0xc58 ; GOT->___CFConstantStringClassReference
0001f918: adrp      x27, #0x2d0000
0001f91c: adrp      x28, #0x2d0000
0001f920: adrp      x8, #0x2d2000
0001f924: ldr       x19, [x8, #0x260]
0001f928: mov       x0, x19
0001f92c: bl        #0x85d28 ; ->_objc_retain
0001f930: ldr       x0, [sp, #0x28]
0001f934: mov       x2, x26
0001f938: mov       x3, x19
0001f93c: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001f940: mov       x0, x19
0001f944: bl        #0x85d1c ; ->_objc_release
0001f948: mov       x0, x26
0001f94c: b         #0x1fa4c
0001f950: adrp      x8, #0x2d2000
0001f954: ldr       x8, [x8, #0x298]
0001f958: cmn       x8, #1
0001f95c: b.ne      #0x20580
0001f960: adrp      x8, #0x2d2000
0001f964: ldr       x19, [x8, #0x290]
0001f968: mov       x0, x19
0001f96c: bl        #0x85d28 ; ->_objc_retain
0001f970: ldr       x0, [sp, #0x10]
0001f974: mov       x2, x19
0001f978: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001f97c: mov       x29, x29
0001f980: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f984: mov       x20, x0
0001f988: bl        #0x85d1c ; ->_objc_release
0001f98c: mov       x0, x19
0001f990: bl        #0x85d1c ; ->_objc_release
0001f994: cbz       x20, #0x1fa14
0001f998: adrp      x8, #0x2d2000
0001f99c: ldr       x8, [x8, #0x2c8]
0001f9a0: cmn       x8, #1
0001f9a4: b.ne      #0x206b8
0001f9a8: adrp      x8, #0x2d2000
0001f9ac: ldr       x19, [x8, #0x2c0]
0001f9b0: mov       x0, x19
0001f9b4: bl        #0x85d28 ; ->_objc_retain
0001f9b8: ldr       x0, [sp, #0x10]
0001f9bc: mov       x2, x19
0001f9c0: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001f9c4: mov       x29, x29
0001f9c8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001f9cc: mov       x20, x0
0001f9d0: adrp      x8, #0x2d2000
0001f9d4: ldr       x8, [x8, #0x2f8]
0001f9d8: cmn       x8, #1
0001f9dc: b.ne      #0x206d0
0001f9e0: adrp      x8, #0x2d2000
0001f9e4: ldr       x22, [x8, #0x2f0]
0001f9e8: mov       x0, x22
0001f9ec: bl        #0x85d28 ; ->_objc_retain
0001f9f0: ldr       x0, [sp, #0x28]
0001f9f4: mov       x2, x20
0001f9f8: mov       x3, x22
0001f9fc: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001fa00: mov       x0, x22
0001fa04: bl        #0x85d1c ; ->_objc_release
0001fa08: mov       x0, x20
0001fa0c: bl        #0x85d1c ; ->_objc_release
0001fa10: b         #0x1fa48
0001fa14: adrp      x8, #0x2d2000
0001fa18: ldr       x8, [x8, #0x328]
0001fa1c: cmn       x8, #1
0001fa20: b.ne      #0x20718
0001fa24: adrp      x8, #0x2d2000
0001fa28: ldr       x19, [x8, #0x320]
0001fa2c: mov       x0, x19
0001fa30: bl        #0x85d28 ; ->_objc_retain
0001fa34: adrp      x2, #0xac000
0001fa38: ldr       x2, [x2, #0xcf0] ; GOT->___NSArray0__struct
0001fa3c: ldr       x0, [sp, #0x28]
0001fa40: mov       x3, x19
0001fa44: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001fa48: mov       x0, x19
0001fa4c: bl        #0x85d1c ; ->_objc_release
0001fa50: adrp      x22, #0x2d0000
0001fa54: ldr       x0, [x22, #0x518]
0001fa58: bl        #0x873c0 ; ->objc_msgSend$count
0001fa5c: cbz       x0, #0x1fc88
0001fa60: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
0001fa64: mov       x29, x29
0001fa68: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001fa6c: str       x0, [sp, #0x38]
0001fa70: movi      v0.16b, #0
0001fa74: stp       q0, q0, [sp, #0x70]
0001fa78: stp       q0, q0, [sp, #0x50]
0001fa7c: ldr       x0, [x22, #0x518]
0001fa80: bl        #0x85d28 ; ->_objc_retain
0001fa84: add       x2, sp, #0x50
0001fa88: add       x3, sp, #0x120
0001fa8c: str       x0, [sp, #0x30]
0001fa90: mov       w4, #0x10
0001fa94: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
0001fa98: mov       x28, x0
0001fa9c: cbz       x0, #0x1fc30
0001faa0: ldr       x8, [sp, #0x60]
0001faa4: ldr       x27, [x8]
0001faa8: adrp      x26, #0xa8000
0001faac: add       x26, x26, #0xa78 ; @" radius"
0001fab0: mov       x23, #0
0001fab4: ldr       x8, [sp, #0x60]
0001fab8: ldr       x8, [x8]
0001fabc: cmp       x8, x27
0001fac0: b.eq      #0x1facc
0001fac4: ldr       x0, [sp, #0x30]
0001fac8: bl        #0x85cc8 ; ->_objc_enumerationMutation
0001facc: ldr       x8, [sp, #0x58]
0001fad0: ldr       x22, [x8, x23, lsl #3]
0001fad4: adrp      x8, #0x2d2000
0001fad8: ldr       x8, [x8, #0x358]
0001fadc: cmn       x8, #1
0001fae0: b.ne      #0x1fbe4
0001fae4: adrp      x8, #0x2d2000
0001fae8: ldr       x24, [x8, #0x350]
0001faec: mov       x0, x24
0001faf0: bl        #0x85d28 ; ->_objc_retain
0001faf4: str       x24, [sp, #0xf0]
0001faf8: mov       x0, x22
0001fafc: bl        #0x87120 ; ->objc_msgSend$center
0001fb00: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
0001fb04: mov       x29, x29
0001fb08: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001fb0c: mov       x20, x0
0001fb10: str       x0, [sp, #0x108]
0001fb14: adrp      x8, #0x2d2000
0001fb18: ldr       x8, [x8, #0x378]
0001fb1c: cmn       x8, #1
0001fb20: b.ne      #0x1fbfc
0001fb24: adrp      x8, #0x2d2000
0001fb28: ldr       x25, [x8, #0x370]
0001fb2c: mov       x0, x25
0001fb30: bl        #0x85d28 ; ->_objc_retain
0001fb34: str       x25, [sp, #0xf8]
0001fb38: mov       x0, x22
0001fb3c: bl        #0x87120 ; ->objc_msgSend$center
0001fb40: mov       v0.16b, v1.16b
0001fb44: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
0001fb48: mov       x29, x29
0001fb4c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001fb50: mov       x19, x0
0001fb54: str       x0, [sp, #0x110]
0001fb58: str       x26, [sp, #0x100]
0001fb5c: mov       x0, x22
0001fb60: bl        #0x880a0 ; ->objc_msgSend$radius
0001fb64: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
0001fb68: mov       x29, x29
0001fb6c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001fb70: mov       x22, x0
0001fb74: str       x0, [sp, #0x118]
0001fb78: add       x2, sp, #0x108
0001fb7c: add       x3, sp, #0xf0
0001fb80: mov       w4, #3
0001fb84: bl        #0x865c0 ; ->[_OBJC_CLASS_$_NSDictionary dictionaryWithObjects:forKeys:count:]
0001fb88: mov       x29, x29
0001fb8c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001fb90: mov       x21, x0
0001fb94: ldr       x0, [sp, #0x38]
0001fb98: mov       x2, x21
0001fb9c: bl        #0x86e60 ; ->objc_msgSend$addObject:
0001fba0: mov       x0, x21
0001fba4: bl        #0x85d1c ; ->_objc_release
0001fba8: mov       x0, x22
0001fbac: bl        #0x85d1c ; ->_objc_release
0001fbb0: mov       x0, x19
0001fbb4: bl        #0x85d1c ; ->_objc_release
0001fbb8: mov       x0, x25
0001fbbc: bl        #0x85d1c ; ->_objc_release
0001fbc0: mov       x0, x20
0001fbc4: bl        #0x85d1c ; ->_objc_release
0001fbc8: mov       x0, x24
0001fbcc: bl        #0x85d1c ; ->_objc_release
0001fbd0: add       x23, x23, #1
0001fbd4: cmp       x28, x23
0001fbd8: ldp       x25, x24, [sp, #0x40]
0001fbdc: b.ne      #0x1fab4
0001fbe0: b         #0x1fc14
0001fbe4: adrp      x0, #0x2d2000
0001fbe8: add       x0, x0, #0x358
0001fbec: adrp      x1, #0xa2000
0001fbf0: add       x1, x1, #0xed0 ; GOT->__NSConcreteGlobalBlock
0001fbf4: bl        #0x85b78 ; ->_dispatch_once
0001fbf8: b         #0x1fae4
0001fbfc: adrp      x0, #0x2d2000
0001fc00: add       x0, x0, #0x378
0001fc04: adrp      x1, #0xa2000
0001fc08: add       x1, x1, #0xf10 ; GOT->__NSConcreteGlobalBlock
0001fc0c: bl        #0x85b78 ; ->_dispatch_once
0001fc10: b         #0x1fb24
0001fc14: add       x2, sp, #0x50
0001fc18: add       x3, sp, #0x120
0001fc1c: ldr       x0, [sp, #0x30]
0001fc20: mov       w4, #0x10
0001fc24: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
0001fc28: mov       x28, x0
0001fc2c: cbnz      x0, #0x1fab0
0001fc30: ldr       x0, [sp, #0x30]
0001fc34: bl        #0x85d1c ; ->_objc_release
0001fc38: adrp      x8, #0x2d2000
0001fc3c: ldr       x8, [x8, #0x398]
0001fc40: cmn       x8, #1
0001fc44: b.ne      #0x20568
0001fc48: adrp      x28, #0x2d0000
0001fc4c: adrp      x8, #0x2d2000
0001fc50: ldr       x19, [x8, #0x390]
0001fc54: mov       x0, x19
0001fc58: bl        #0x85d28 ; ->_objc_retain
0001fc5c: ldr       x0, [sp, #0x28]
0001fc60: ldr       x2, [sp, #0x38]
0001fc64: str       x19, [sp, #0x30]
0001fc68: mov       x3, x19
0001fc6c: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001fc70: ldr       x23, [sp, #8]
0001fc74: adrp      x21, #0xa8000
0001fc78: add       x21, x21, #0xc58 ; GOT->___CFConstantStringClassReference
0001fc7c: adrp      x27, #0x2d0000
0001fc80: adrp      x22, #0x2d0000
0001fc84: b         #0x1fd40
0001fc88: adrp      x8, #0x2d2000
0001fc8c: ldr       x8, [x8, #0x3c8]
0001fc90: cmn       x8, #1
0001fc94: b.ne      #0x20598
0001fc98: adrp      x8, #0x2d2000
0001fc9c: ldr       x19, [x8, #0x3c0]
0001fca0: mov       x0, x19
0001fca4: bl        #0x85d28 ; ->_objc_retain
0001fca8: ldr       x0, [sp, #0x10]
0001fcac: mov       x2, x19
0001fcb0: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001fcb4: mov       x29, x29
0001fcb8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001fcbc: mov       x20, x0
0001fcc0: bl        #0x85d1c ; ->_objc_release
0001fcc4: mov       x0, x19
0001fcc8: bl        #0x85d1c ; ->_objc_release
0001fccc: cbz       x20, #0x2043c
0001fcd0: adrp      x8, #0x2d2000
0001fcd4: ldr       x8, [x8, #0x3f8]
0001fcd8: cmn       x8, #1
0001fcdc: b.ne      #0x206e8
0001fce0: adrp      x8, #0x2d2000
0001fce4: ldr       x19, [x8, #0x3f0]
0001fce8: mov       x0, x19
0001fcec: bl        #0x85d28 ; ->_objc_retain
0001fcf0: ldr       x0, [sp, #0x10]
0001fcf4: str       x19, [sp, #0x38]
0001fcf8: mov       x2, x19
0001fcfc: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001fd00: mov       x29, x29
0001fd04: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001fd08: str       x0, [sp, #0x30]
0001fd0c: adrp      x8, #0x2d2000
0001fd10: ldr       x8, [x8, #0x428]
0001fd14: cmn       x8, #1
0001fd18: b.ne      #0x20700
0001fd1c: adrp      x8, #0x2d2000
0001fd20: ldr       x19, [x8, #0x420]
0001fd24: mov       x0, x19
0001fd28: bl        #0x85d28 ; ->_objc_retain
0001fd2c: ldp       x0, x2, [sp, #0x28]
0001fd30: mov       x3, x19
0001fd34: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001fd38: mov       x0, x19
0001fd3c: bl        #0x85d1c ; ->_objc_release
0001fd40: ldr       x0, [sp, #0x30]
0001fd44: bl        #0x85d1c ; ->_objc_release
0001fd48: ldr       x0, [sp, #0x38]
0001fd4c: bl        #0x85d1c ; ->_objc_release
0001fd50: adrp      x8, #0x2d2000
0001fd54: ldr       x8, [x8, #0x488]
0001fd58: cmn       x8, #1
0001fd5c: b.ne      #0x20478
0001fd60: adrp      x8, #0x2d2000
0001fd64: ldr       x19, [x8, #0x480]
0001fd68: mov       x0, x19
0001fd6c: bl        #0x85d28 ; ->_objc_retain
0001fd70: ldr       x0, [sp, #0x28]
0001fd74: mov       x2, x19
0001fd78: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001fd7c: mov       x29, x29
0001fd80: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001fd84: mov       x20, x0
0001fd88: bl        #0x85d1c ; ->_objc_release
0001fd8c: mov       x0, x19
0001fd90: bl        #0x85d1c ; ->_objc_release
0001fd94: cbnz      x20, #0x1fdd4
0001fd98: adrp      x8, #0x2d2000
0001fd9c: ldr       x8, [x8, #0x4b8]
0001fda0: cmn       x8, #1
0001fda4: b.ne      #0x205b0
0001fda8: adrp      x8, #0x2d2000
0001fdac: ldr       x19, [x8, #0x4b0]
0001fdb0: mov       x0, x19
0001fdb4: bl        #0x85d28 ; ->_objc_retain
0001fdb8: adrp      x2, #0xac000
0001fdbc: add       x2, x2, #0x670 ; GOT->_OBJC_CLASS_$_NSConstantDoubleNumber
0001fdc0: ldr       x0, [sp, #0x28]
0001fdc4: mov       x3, x19
0001fdc8: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001fdcc: mov       x0, x19
0001fdd0: bl        #0x85d1c ; ->_objc_release
0001fdd4: adrp      x8, #0x2d2000
0001fdd8: ldr       x8, [x8, #0x4e8]
0001fddc: cmn       x8, #1
0001fde0: b.ne      #0x20490
0001fde4: adrp      x8, #0x2d2000
0001fde8: ldr       x19, [x8, #0x4e0]
0001fdec: mov       x0, x19
0001fdf0: bl        #0x85d28 ; ->_objc_retain
0001fdf4: ldr       x0, [sp, #0x28]
0001fdf8: mov       x2, x19
0001fdfc: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001fe00: mov       x29, x29
0001fe04: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001fe08: mov       x20, x0
0001fe0c: bl        #0x85d1c ; ->_objc_release
0001fe10: mov       x0, x19
0001fe14: bl        #0x85d1c ; ->_objc_release
0001fe18: cbnz      x20, #0x1fe58
0001fe1c: adrp      x8, #0x2d2000
0001fe20: ldr       x8, [x8, #0x518]
0001fe24: cmn       x8, #1
0001fe28: b.ne      #0x205c8
0001fe2c: adrp      x8, #0x2d2000
0001fe30: ldr       x19, [x8, #0x510]
0001fe34: mov       x0, x19
0001fe38: bl        #0x85d28 ; ->_objc_retain
0001fe3c: adrp      x2, #0xa7000
0001fe40: add       x2, x2, #0x478 ; @" mid"
0001fe44: ldr       x0, [sp, #0x28]
0001fe48: mov       x3, x19
0001fe4c: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001fe50: mov       x0, x19
0001fe54: bl        #0x85d1c ; ->_objc_release
0001fe58: adrp      x8, #0x2d2000
0001fe5c: ldr       x8, [x8, #0x548]
0001fe60: cmn       x8, #1
0001fe64: b.ne      #0x204a8
0001fe68: adrp      x8, #0x2d2000
0001fe6c: ldr       x19, [x8, #0x540]
0001fe70: mov       x0, x19
0001fe74: bl        #0x85d28 ; ->_objc_retain
0001fe78: ldr       x0, [sp, #0x28]
0001fe7c: mov       x2, x19
0001fe80: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001fe84: mov       x29, x29
0001fe88: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001fe8c: mov       x20, x0
0001fe90: bl        #0x85d1c ; ->_objc_release
0001fe94: mov       x0, x19
0001fe98: bl        #0x85d1c ; ->_objc_release
0001fe9c: cbnz      x20, #0x1fedc
0001fea0: adrp      x8, #0x2d2000
0001fea4: ldr       x8, [x8, #0x578]
0001fea8: cmn       x8, #1
0001feac: b.ne      #0x205e0
0001feb0: adrp      x8, #0x2d2000
0001feb4: ldr       x19, [x8, #0x570]
0001feb8: mov       x0, x19
0001febc: bl        #0x85d28 ; ->_objc_retain
0001fec0: adrp      x2, #0xac000
0001fec4: ldr       x2, [x2, #0xd00] ; GOT->___kCFBooleanFalse
0001fec8: ldr       x0, [sp, #0x28]
0001fecc: mov       x3, x19
0001fed0: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001fed4: mov       x0, x19
0001fed8: bl        #0x85d1c ; ->_objc_release
0001fedc: adrp      x8, #0x2d2000
0001fee0: ldr       x8, [x8, #0x5a8]
0001fee4: cmn       x8, #1
0001fee8: b.ne      #0x204c0
0001feec: adrp      x8, #0x2d2000
0001fef0: ldr       x19, [x8, #0x5a0]
0001fef4: mov       x0, x19
0001fef8: bl        #0x85d28 ; ->_objc_retain
0001fefc: ldr       x0, [sp, #0x28]
0001ff00: mov       x2, x19
0001ff04: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001ff08: mov       x29, x29
0001ff0c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001ff10: mov       x20, x0
0001ff14: bl        #0x85d1c ; ->_objc_release
0001ff18: mov       x0, x19
0001ff1c: bl        #0x85d1c ; ->_objc_release
0001ff20: cbnz      x20, #0x20050
0001ff24: adrp      x8, #0x2d2000
0001ff28: ldr       x8, [x8, #0x5d8]
0001ff2c: cmn       x8, #1
0001ff30: b.ne      #0x205f8
0001ff34: adrp      x8, #0x2d2000
0001ff38: ldr       x19, [x8, #0x5d0]
0001ff3c: mov       x0, x19
0001ff40: bl        #0x85d28 ; ->_objc_retain
0001ff44: adrp      x2, #0xac000
0001ff48: ldr       x2, [x2, #0xd00] ; GOT->___kCFBooleanFalse
0001ff4c: ldr       x0, [sp, #0x28]
0001ff50: mov       x3, x19
0001ff54: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001ff58: mov       x0, x19
0001ff5c: bl        #0x85d1c ; ->_objc_release
0001ff60: adrp      x8, #0x2d2000
0001ff64: ldr       x8, [x8, #0x608]
0001ff68: cmn       x8, #1
0001ff6c: b.ne      #0x20610
0001ff70: adrp      x8, #0x2d2000
0001ff74: ldr       x19, [x8, #0x600]
0001ff78: mov       x0, x19
0001ff7c: bl        #0x85d28 ; ->_objc_retain
0001ff80: adrp      x2, #0xac000
0001ff84: ldr       x2, [x2, #0xd00] ; GOT->___kCFBooleanFalse
0001ff88: ldr       x0, [sp, #0x28]
0001ff8c: mov       x3, x19
0001ff90: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001ff94: mov       x0, x19
0001ff98: bl        #0x85d1c ; ->_objc_release
0001ff9c: adrp      x8, #0x2d2000
0001ffa0: ldr       x8, [x8, #0x630]
0001ffa4: cmn       x8, #1
0001ffa8: b.ne      #0x20628
0001ffac: adrp      x8, #0x2d2000
0001ffb0: ldr       x19, [x8, #0x628]
0001ffb4: mov       x0, x19
0001ffb8: bl        #0x85d28 ; ->_objc_retain
0001ffbc: adrp      x2, #0xac000
0001ffc0: ldr       x2, [x2, #0xd00] ; GOT->___kCFBooleanFalse
0001ffc4: ldr       x0, [sp, #0x28]
0001ffc8: mov       x3, x19
0001ffcc: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0001ffd0: mov       x0, x19
0001ffd4: bl        #0x85d1c ; ->_objc_release
0001ffd8: adrp      x8, #0x2d2000
0001ffdc: ldr       x8, [x8, #0x660]
0001ffe0: cmn       x8, #1
0001ffe4: b.ne      #0x20658
0001ffe8: adrp      x8, #0x2d2000
0001ffec: ldr       x19, [x8, #0x658]
0001fff0: mov       x0, x19
0001fff4: bl        #0x85d28 ; ->_objc_retain
0001fff8: adrp      x2, #0xac000
0001fffc: ldr       x2, [x2, #0xd00] ; GOT->___kCFBooleanFalse
00020000: ldr       x0, [sp, #0x28]
00020004: mov       x3, x19
00020008: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
0002000c: mov       x0, x19
00020010: bl        #0x85d1c ; ->_objc_release
00020014: adrp      x8, #0x2d2000
00020018: ldr       x8, [x8, #0x690]
0002001c: cmn       x8, #1
00020020: b.ne      #0x20670
00020024: adrp      x8, #0x2d2000
00020028: ldr       x19, [x8, #0x688]
0002002c: mov       x0, x19
00020030: bl        #0x85d28 ; ->_objc_retain
00020034: adrp      x2, #0xac000
00020038: ldr       x2, [x2, #0xd00] ; GOT->___kCFBooleanFalse
0002003c: ldr       x0, [sp, #0x28]
00020040: mov       x3, x19
00020044: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00020048: mov       x0, x19
0002004c: bl        #0x85d1c ; ->_objc_release
00020050: adrp      x8, #0x2d2000
00020054: ldr       x8, [x8, #0x6c0]
00020058: cmn       x8, #1
0002005c: b.ne      #0x204d8
00020060: adrp      x8, #0x2d2000
00020064: ldr       x19, [x8, #0x6b8]
00020068: mov       x0, x19
0002006c: bl        #0x85d28 ; ->_objc_retain
00020070: ldr       x0, [sp, #0x28]
00020074: mov       x2, x19
00020078: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0002007c: mov       x29, x29
00020080: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020084: mov       x20, x0
00020088: bl        #0x85d1c ; ->_objc_release
0002008c: mov       x0, x19
00020090: bl        #0x85d1c ; ->_objc_release
00020094: cbnz      x20, #0x200d4
00020098: adrp      x8, #0x2d2000
0002009c: ldr       x8, [x8, #0x6f0]
000200a0: cmn       x8, #1
000200a4: b.ne      #0x20640
000200a8: adrp      x8, #0x2d2000
000200ac: ldr       x19, [x8, #0x6e8]
000200b0: mov       x0, x19
000200b4: bl        #0x85d28 ; ->_objc_retain
000200b8: adrp      x2, #0xa7000
000200bc: add       x2, x2, #0x4b8 ; GOT->___CFConstantStringClassReference
000200c0: ldr       x0, [sp, #0x28]
000200c4: mov       x3, x19
000200c8: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
000200cc: mov       x0, x19
000200d0: bl        #0x85d1c ; ->_objc_release
000200d4: adrp      x8, #0x2d2000
000200d8: ldr       x8, [x8, #0x720]
000200dc: cmn       x8, #1
000200e0: b.ne      #0x204f0
000200e4: adrp      x8, #0x2d2000
000200e8: ldr       x19, [x8, #0x718]
000200ec: mov       x0, x19
000200f0: bl        #0x85d28 ; ->_objc_retain
000200f4: ldr       x0, [sp, #0x28]
000200f8: mov       x2, x19
000200fc: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00020100: mov       x29, x29
00020104: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020108: mov       x20, x0
0002010c: bl        #0x85d1c ; ->_objc_release
00020110: mov       x0, x19
00020114: bl        #0x85d1c ; ->_objc_release
00020118: cbnz      x20, #0x20158
0002011c: adrp      x8, #0x2d2000
00020120: ldr       x8, [x8, #0x750]
00020124: cmn       x8, #1
00020128: b.ne      #0x20688
0002012c: adrp      x8, #0x2d2000
00020130: ldr       x19, [x8, #0x748]
00020134: mov       x0, x19
00020138: bl        #0x85d28 ; ->_objc_retain
0002013c: adrp      x2, #0xa7000
00020140: add       x2, x2, #0x4b8 ; GOT->___CFConstantStringClassReference
00020144: ldr       x0, [sp, #0x28]
00020148: mov       x3, x19
0002014c: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00020150: mov       x0, x19
00020154: bl        #0x85d1c ; ->_objc_release
00020158: adrp      x8, #0x2d2000
0002015c: ldr       x8, [x8, #0x780]
00020160: cmn       x8, #1
00020164: b.ne      #0x20508
00020168: adrp      x8, #0x2d2000
0002016c: ldr       x19, [x8, #0x778]
00020170: mov       x0, x19
00020174: bl        #0x85d28 ; ->_objc_retain
00020178: ldr       x0, [sp, #0x28]
0002017c: mov       x2, x19
00020180: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00020184: mov       x29, x29
00020188: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0002018c: mov       x20, x0
00020190: bl        #0x85d1c ; ->_objc_release
00020194: mov       x0, x19
00020198: bl        #0x85d1c ; ->_objc_release
0002019c: cbnz      x20, #0x201dc
000201a0: adrp      x8, #0x2d2000
000201a4: ldr       x8, [x8, #0x7b0]
000201a8: cmn       x8, #1
000201ac: b.ne      #0x206a0
000201b0: adrp      x8, #0x2d2000
000201b4: ldr       x19, [x8, #0x7a8]
000201b8: mov       x0, x19
000201bc: bl        #0x85d28 ; ->_objc_retain
000201c0: adrp      x2, #0xa7000
000201c4: add       x2, x2, #0x4b8 ; GOT->___CFConstantStringClassReference
000201c8: ldr       x0, [sp, #0x28]
000201cc: mov       x3, x19
000201d0: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
000201d4: mov       x0, x19
000201d8: bl        #0x85d1c ; ->_objc_release
000201dc: ldr       x19, [x27, #0x508]
000201e0: adrp      x8, #0xa8000
000201e4: add       x8, x8, #0xb38 ; @" name"
000201e8: adrp      x9, #0xa9000
000201ec: add       x9, x9, #0xd98 ; @" config"
000201f0: ldr       x10, [sp, #0x20]
000201f4: cmp       x10, #0
000201f8: stp       x8, x9, [sp, #0xd0]
000201fc: csel      x9, x21, x10, eq
00020200: ldr       x8, [sp, #0x28]
00020204: stp       x9, x8, [sp, #0xe0]
00020208: add       x2, sp, #0xe0
0002020c: add       x3, sp, #0xd0
00020210: mov       w4, #2
00020214: bl        #0x865c0 ; ->[_OBJC_CLASS_$_NSDictionary dictionaryWithObjects:forKeys:count:]
00020218: mov       x29, x29
0002021c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020220: mov       x20, x0
00020224: mov       x0, x19
00020228: mov       x2, x20
0002022c: bl        #0x86e60 ; ->objc_msgSend$addObject:
00020230: mov       x0, x20
00020234: bl        #0x85d1c ; ->_objc_release
00020238: ldr       x0, [x27, #0x508]
0002023c: bl        #0x873c0 ; ->objc_msgSend$count
00020240: sub       x8, x0, #1
00020244: str       x8, [x28, #0xf38]
00020248: bl        #0x1e6f0
0002024c: bl        #0x1c308
00020250: mov       x29, x29
00020254: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020258: adrp      x9, #0x2d0000
0002025c: ldr       x8, [x9, #0x510]
00020260: str       x0, [x9, #0x510]
00020264: mov       x0, x8
00020268: bl        #0x85d1c ; ->_objc_release
0002026c: bl        #0x1c800
00020270: mov       x29, x29
00020274: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020278: ldr       x8, [x22, #0x518]
0002027c: str       x0, [x22, #0x518]
00020280: mov       x0, x8
00020284: bl        #0x85d1c ; ->_objc_release
00020288: adrp      x8, #0x2d0000
0002028c: ldr       x0, [x8, #0x520]
00020290: str       xzr, [x8, #0x520]
00020294: bl        #0x85d1c ; ->_objc_release
00020298: adrp      x8, #0x2d2000
0002029c: ldr       x8, [x8, #0x7e0]
000202a0: cmn       x8, #1
000202a4: b.ne      #0x20520
000202a8: adrp      x8, #0x2d2000
000202ac: ldr       x19, [x8, #0x7d8]
000202b0: mov       x0, x19
000202b4: bl        #0x85d28 ; ->_objc_retain
000202b8: ldr       x0, [sp, #0x28]
000202bc: mov       x2, x19
000202c0: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
000202c4: mov       x29, x29
000202c8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000202cc: adrp      x8, #0xa7000
000202d0: add       x8, x8, #0x478 ; @" mid"
000202d4: cmp       x0, #0
000202d8: csel      x1, x8, x0, eq
000202dc: adrp      x8, #0xb9000
000202e0: add       x8, x8, #0x608 ; "xt
"
000202e4: mov       x20, x0
000202e8: mov       x0, x8
000202ec: bl        #0x85d7c ; ->_objc_storeStrong
000202f0: mov       x0, x20
000202f4: bl        #0x85d1c ; ->_objc_release
000202f8: mov       x0, x19
000202fc: bl        #0x85d1c ; ->_objc_release
00020300: adrp      x21, #0x2d0000
00020304: ldr       x8, [x21, #0x578]
00020308: cbz       x8, #0x20378
0002030c: adrp      x8, #0x2d2000
00020310: ldr       x8, [x8, #0x810]
00020314: cmn       x8, #1
00020318: b.ne      #0x20550
0002031c: adrp      x8, #0x2d2000
00020320: ldr       x19, [x8, #0x808]
00020324: mov       x0, x19
00020328: bl        #0x85d28 ; ->_objc_retain
0002032c: ldr       x0, [sp, #0x28]
00020330: mov       x2, x19
00020334: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00020338: mov       x29, x29
0002033c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020340: mov       x20, x0
00020344: bl        #0x876c0 ; ->objc_msgSend$floatValue
00020348: fcvt      d8, s0
0002034c: mov       x0, x20
00020350: bl        #0x85d1c ; ->_objc_release
00020354: mov       x0, x19
00020358: bl        #0x85d1c ; ->_objc_release
0002035c: adrp      x8, #0x92000
00020360: ldr       d0, [x8, #0xa68]
00020364: fcmp      d8, d0
00020368: fmov      d0, #1.00000000
0002036c: fcsel     d0, d0, d8, mi
00020370: ldr       x0, [x21, #0x578]
00020374: bl        #0x884a0 ; ->objc_msgSend$setAlpha:
00020378: ldr       x0, [sp, #0x10]
0002037c: bl        #0x85d1c ; ->_objc_release
00020380: ldr       x0, [sp, #0x28]
00020384: bl        #0x85d1c ; ->_objc_release
00020388: mov       x0, x24
0002038c: bl        #0x85d1c ; ->_objc_release
00020390: ldr       x0, [sp, #0x20]
00020394: bl        #0x85d1c ; ->_objc_release
00020398: mov       x0, x23
0002039c: bl        #0x87600 ; ->objc_msgSend$dismissNamePopup
000203a0: adrp      x20, #0x2d0000
000203a4: ldr       x19, [x20, #0x5a0]
000203a8: mov       x0, x19
000203ac: bl        #0x85d28 ; ->_objc_retain
000203b0: ldr       x0, [x20, #0x5a0]
000203b4: str       xzr, [x20, #0x5a0]
000203b8: bl        #0x85d1c ; ->_objc_release
000203bc: mov       x0, x19
000203c0: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
000203c4: adrp      x0, #0xac000
000203c8: ldr       x0, [x0, #0xa60] ; "o"
000203cc: adrp      x1, #0xa2000
000203d0: add       x1, x1, #0x130 ; GOT->__NSConcreteGlobalBlock
000203d4: bl        #0x85b60 ; ->_dispatch_async
000203d8: mov       x0, x19
000203dc: bl        #0x85d1c ; ->_objc_release
000203e0: mov       x0, x24
000203e4: bl        #0x85d1c ; ->_objc_release
000203e8: ldr       x0, [sp, #0x20]
000203ec: bl        #0x85d1c ; ->_objc_release
000203f0: mov       x0, x25
000203f4: bl        #0x85d1c ; ->_objc_release
000203f8: ldr       x0, [sp, #0x18]
000203fc: bl        #0x85d1c ; ->_objc_release
00020400: ldur      x8, [x29, #-0x70]
00020404: adrp      x9, #0xac000
00020408: ldr       x9, [x9, #0xa58] ; "n"
0002040c: ldr       x9, [x9]
00020410: cmp       x9, x8
00020414: b.ne      #0x20748
00020418: add       sp, sp, #0x260
0002041c: ldp       x29, x30, [sp, #0x60]
00020420: ldp       x20, x19, [sp, #0x50]
00020424: ldp       x22, x21, [sp, #0x40]
00020428: ldp       x24, x23, [sp, #0x30]
0002042c: ldp       x26, x25, [sp, #0x20]
00020430: ldp       x28, x27, [sp, #0x10]
00020434: ldp       d9, d8, [sp], #0x70
00020438: ret       
0002043c: adrp      x8, #0x2d2000
00020440: ldr       x8, [x8, #0x458]
00020444: cmn       x8, #1
00020448: b.ne      #0x20730
0002044c: adrp      x8, #0x2d2000
00020450: ldr       x19, [x8, #0x450]
00020454: mov       x0, x19
00020458: bl        #0x85d28 ; ->_objc_retain
0002045c: adrp      x2, #0xac000
00020460: ldr       x2, [x2, #0xcf0] ; GOT->___NSArray0__struct
00020464: ldr       x0, [sp, #0x28]
00020468: str       x19, [sp, #0x38]
0002046c: mov       x3, x19
00020470: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00020474: b         #0x1fd48
00020478: adrp      x0, #0x2d2000
0002047c: add       x0, x0, #0x488
00020480: adrp      x1, #0xa3000
00020484: add       x1, x1, #0x90 ; GOT->__NSConcreteGlobalBlock
00020488: bl        #0x85b78 ; ->_dispatch_once
0002048c: b         #0x1fd60
00020490: adrp      x0, #0x2d2000
00020494: add       x0, x0, #0x4e8
00020498: adrp      x1, #0xa3000
0002049c: add       x1, x1, #0x110 ; GOT->__NSConcreteGlobalBlock
000204a0: bl        #0x85b78 ; ->_dispatch_once
000204a4: b         #0x1fde4
000204a8: adrp      x0, #0x2d2000
000204ac: add       x0, x0, #0x548
000204b0: adrp      x1, #0xa3000
000204b4: add       x1, x1, #0x190 ; GOT->__NSConcreteGlobalBlock
000204b8: bl        #0x85b78 ; ->_dispatch_once
000204bc: b         #0x1fe68
000204c0: adrp      x0, #0x2d2000
000204c4: add       x0, x0, #0x5a8
000204c8: adrp      x1, #0xa3000
000204cc: add       x1, x1, #0x210 ; GOT->__NSConcreteGlobalBlock
000204d0: bl        #0x85b78 ; ->_dispatch_once
000204d4: b         #0x1feec
000204d8: adrp      x0, #0x2d2000
000204dc: add       x0, x0, #0x6c0
000204e0: adrp      x1, #0xa3000
000204e4: add       x1, x1, #0x390 ; GOT->__NSConcreteGlobalBlock
000204e8: bl        #0x85b78 ; ->_dispatch_once
000204ec: b         #0x20060
000204f0: adrp      x0, #0x2d2000
000204f4: add       x0, x0, #0x720
000204f8: adrp      x1, #0xa3000
000204fc: add       x1, x1, #0x410 ; GOT->__NSConcreteGlobalBlock
00020500: bl        #0x85b78 ; ->_dispatch_once
00020504: b         #0x200e4
00020508: adrp      x0, #0x2d2000
0002050c: add       x0, x0, #0x780
00020510: adrp      x1, #0xa3000
00020514: add       x1, x1, #0x490 ; GOT->__NSConcreteGlobalBlock
00020518: bl        #0x85b78 ; ->_dispatch_once
0002051c: b         #0x20168
00020520: adrp      x0, #0x2d2000
00020524: add       x0, x0, #0x7e0
00020528: adrp      x1, #0xa3000
0002052c: add       x1, x1, #0x510 ; GOT->__NSConcreteGlobalBlock
00020530: bl        #0x85b78 ; ->_dispatch_once
00020534: b         #0x202a8
00020538: adrp      x0, #0x2d2000
0002053c: add       x0, x0, #0x268
00020540: adrp      x1, #0xa2000
00020544: add       x1, x1, #0xd90 ; GOT->__NSConcreteGlobalBlock
00020548: bl        #0x85b78 ; ->_dispatch_once
0002054c: b         #0x1f90c
00020550: adrp      x0, #0x2d2000
00020554: add       x0, x0, #0x810
00020558: adrp      x1, #0xa3000
0002055c: add       x1, x1, #0x550 ; GOT->__NSConcreteGlobalBlock
00020560: bl        #0x85b78 ; ->_dispatch_once
00020564: b         #0x2031c
00020568: adrp      x0, #0x2d2000
0002056c: add       x0, x0, #0x398
00020570: adrp      x1, #0xa2000
00020574: add       x1, x1, #0xf50 ; GOT->__NSConcreteGlobalBlock
00020578: bl        #0x85b78 ; ->_dispatch_once
0002057c: b         #0x1fc48
00020580: adrp      x0, #0x2d2000
00020584: add       x0, x0, #0x298
00020588: adrp      x1, #0xa2000
0002058c: add       x1, x1, #0xdd0 ; GOT->__NSConcreteGlobalBlock
00020590: bl        #0x85b78 ; ->_dispatch_once
00020594: b         #0x1f960
00020598: adrp      x0, #0x2d2000
0002059c: add       x0, x0, #0x3c8
000205a0: adrp      x1, #0xa2000
000205a4: add       x1, x1, #0xf90 ; GOT->__NSConcreteGlobalBlock
000205a8: bl        #0x85b78 ; ->_dispatch_once
000205ac: b         #0x1fc98
000205b0: adrp      x0, #0x2d2000
000205b4: add       x0, x0, #0x4b8
000205b8: adrp      x1, #0xa3000
000205bc: add       x1, x1, #0xd0 ; GOT->__NSConcreteGlobalBlock
000205c0: bl        #0x85b78 ; ->_dispatch_once
000205c4: b         #0x1fda8
000205c8: adrp      x0, #0x2d2000
000205cc: add       x0, x0, #0x518
000205d0: adrp      x1, #0xa3000
000205d4: add       x1, x1, #0x150 ; GOT->__NSConcreteGlobalBlock
000205d8: bl        #0x85b78 ; ->_dispatch_once
000205dc: b         #0x1fe2c
000205e0: adrp      x0, #0x2d2000
000205e4: add       x0, x0, #0x578
000205e8: adrp      x1, #0xa3000
000205ec: add       x1, x1, #0x1d0 ; GOT->__NSConcreteGlobalBlock
000205f0: bl        #0x85b78 ; ->_dispatch_once
000205f4: b         #0x1feb0
000205f8: adrp      x0, #0x2d2000
000205fc: add       x0, x0, #0x5d8
00020600: adrp      x1, #0xa3000
00020604: add       x1, x1, #0x250 ; GOT->__NSConcreteGlobalBlock
00020608: bl        #0x85b78 ; ->_dispatch_once
0002060c: b         #0x1ff34
00020610: adrp      x0, #0x2d2000
00020614: add       x0, x0, #0x608
00020618: adrp      x1, #0xa3000
0002061c: add       x1, x1, #0x290 ; GOT->__NSConcreteGlobalBlock
00020620: bl        #0x85b78 ; ->_dispatch_once
00020624: b         #0x1ff70
00020628: adrp      x0, #0x2d2000
0002062c: add       x0, x0, #0x630
00020630: adrp      x1, #0xa3000
00020634: add       x1, x1, #0x2d0 ; GOT->__NSConcreteGlobalBlock
00020638: bl        #0x85b78 ; ->_dispatch_once
0002063c: b         #0x1ffac
00020640: adrp      x0, #0x2d2000
00020644: add       x0, x0, #0x6f0
00020648: adrp      x1, #0xa3000
0002064c: add       x1, x1, #0x3d0 ; GOT->__NSConcreteGlobalBlock
00020650: bl        #0x85b78 ; ->_dispatch_once
00020654: b         #0x200a8
00020658: adrp      x0, #0x2d2000
0002065c: add       x0, x0, #0x660
00020660: adrp      x1, #0xa3000
00020664: add       x1, x1, #0x310 ; GOT->__NSConcreteGlobalBlock
00020668: bl        #0x85b78 ; ->_dispatch_once
0002066c: b         #0x1ffe8
00020670: adrp      x0, #0x2d2000
00020674: add       x0, x0, #0x690
00020678: adrp      x1, #0xa3000
0002067c: add       x1, x1, #0x350 ; GOT->__NSConcreteGlobalBlock
00020680: bl        #0x85b78 ; ->_dispatch_once
00020684: b         #0x20024
00020688: adrp      x0, #0x2d2000
0002068c: add       x0, x0, #0x750
00020690: adrp      x1, #0xa3000
00020694: add       x1, x1, #0x450 ; GOT->__NSConcreteGlobalBlock
00020698: bl        #0x85b78 ; ->_dispatch_once
0002069c: b         #0x2012c
000206a0: adrp      x0, #0x2d2000
000206a4: add       x0, x0, #0x7b0
000206a8: adrp      x1, #0xa3000
000206ac: add       x1, x1, #0x4d0 ; GOT->__NSConcreteGlobalBlock
000206b0: bl        #0x85b78 ; ->_dispatch_once
000206b4: b         #0x201b0
000206b8: adrp      x0, #0x2d2000
000206bc: add       x0, x0, #0x2c8
000206c0: adrp      x1, #0xa2000
000206c4: add       x1, x1, #0xe10 ; GOT->__NSConcreteGlobalBlock
000206c8: bl        #0x85b78 ; ->_dispatch_once
000206cc: b         #0x1f9a8
000206d0: adrp      x0, #0x2d2000
000206d4: add       x0, x0, #0x2f8
000206d8: adrp      x1, #0xa2000
000206dc: add       x1, x1, #0xe50 ; GOT->__NSConcreteGlobalBlock
000206e0: bl        #0x85b78 ; ->_dispatch_once
000206e4: b         #0x1f9e0
000206e8: adrp      x0, #0x2d2000
000206ec: add       x0, x0, #0x3f8
000206f0: adrp      x1, #0xa2000
000206f4: add       x1, x1, #0xfd0 ; GOT->__NSConcreteGlobalBlock
000206f8: bl        #0x85b78 ; ->_dispatch_once
000206fc: b         #0x1fce0
00020700: adrp      x0, #0x2d2000
00020704: add       x0, x0, #0x428
00020708: adrp      x1, #0xa3000
0002070c: add       x1, x1, #0x10 ; GOT->__NSConcreteGlobalBlock
00020710: bl        #0x85b78 ; ->_dispatch_once
00020714: b         #0x1fd1c
00020718: adrp      x0, #0x2d2000
0002071c: add       x0, x0, #0x328
00020720: adrp      x1, #0xa2000
00020724: add       x1, x1, #0xe90 ; GOT->__NSConcreteGlobalBlock
00020728: bl        #0x85b78 ; ->_dispatch_once
0002072c: b         #0x1fa24
00020730: adrp      x0, #0x2d2000
00020734: add       x0, x0, #0x458
00020738: adrp      x1, #0xa3000
0002073c: add       x1, x1, #0x50 ; GOT->__NSConcreteGlobalBlock
00020740: bl        #0x85b78 ; ->_dispatch_once
00020744: b         #0x2044c
00020748: bl        #0x85aac ; ->___stack_chk_fail
0002074c: mov       x28, x0
00020750: b         #0x20940
00020754: b         #0x20840
00020758: mov       x28, x0
0002075c: mov       x0, x19
00020760: bl        #0x85d1c ; ->_objc_release
00020764: ldr       x0, [sp, #0x30]
00020768: bl        #0x85d1c ; ->_objc_release
0002076c: ldr       x0, [sp, #0x38]
00020770: b         #0x207f4
00020774: mov       x28, x0
00020778: ldr       x0, [sp, #0x38]
0002077c: b         #0x207f4
00020780: mov       x28, x0
00020784: mov       x0, x22
00020788: bl        #0x85d1c ; ->_objc_release
0002078c: b         #0x207e0
00020790: b         #0x207ec
00020794: b         #0x20840
00020798: b         #0x20840
0002079c: b         #0x20840
000207a0: b         #0x20840
000207a4: b         #0x20840
000207a8: b         #0x20840
000207ac: b         #0x20840
000207b0: b         #0x20840
000207b4: b         #0x20840
000207b8: b         #0x20840
000207bc: b         #0x20840
000207c0: b         #0x20840
000207c4: b         #0x20840
000207c8: mov       x28, x0
000207cc: mov       x0, x19
000207d0: b         #0x20998
000207d4: b         #0x208ac
000207d8: b         #0x2089c
000207dc: mov       x28, x0
000207e0: mov       x0, x20
000207e4: bl        #0x85d1c ; ->_objc_release
000207e8: b         #0x207f0
000207ec: mov       x28, x0
000207f0: mov       x0, x19
000207f4: bl        #0x85d1c ; ->_objc_release
000207f8: ldp       x25, x24, [sp, #0x40]
000207fc: b         #0x20994
00020800: str       x19, [sp, #0x38]
00020804: b         #0x208b4
00020808: b         #0x208ac
0002080c: b         #0x2089c
00020810: b         #0x208b4
00020814: b         #0x2089c
00020818: b         #0x20840
0002081c: mov       x28, x0
00020820: mov       x0, x20
00020824: b         #0x20990
00020828: b         #0x20840
0002082c: b         #0x20840
00020830: b         #0x20840
00020834: b         #0x20840
00020838: b         #0x20840
0002083c: b         #0x20840
00020840: mov       x28, x0
00020844: mov       x0, x19
00020848: b         #0x20990
0002084c: mov       x28, x0
00020850: b         #0x209a4
00020854: mov       x28, x0
00020858: b         #0x2099c
0002085c: mov       x28, x0
00020860: mov       x0, x19
00020864: b         #0x209b0
00020868: mov       x28, x0
0002086c: b         #0x209b4
00020870: mov       x28, x0
00020874: b         #0x209bc
00020878: mov       x28, x0
0002087c: b         #0x209c4
00020880: mov       x28, x0
00020884: b         #0x209cc
00020888: mov       x28, x0
0002088c: b         #0x209a4
00020890: mov       x28, x0
00020894: mov       x0, x19
00020898: b         #0x209c0
0002089c: mov       x28, x0
000208a0: b         #0x20994
000208a4: b         #0x208ac
000208a8: b         #0x208b4
000208ac: mov       x28, x0
000208b0: b         #0x20938
000208b4: mov       x28, x0
000208b8: b         #0x20984
000208bc: mov       x28, x0
000208c0: b         #0x208d0
000208c4: mov       x28, x0
000208c8: mov       x0, x21
000208cc: bl        #0x85d1c ; ->_objc_release
000208d0: mov       x0, x22
000208d4: bl        #0x85d1c ; ->_objc_release
000208d8: b         #0x20900
000208dc: mov       x28, x0
000208e0: b         #0x208f0
000208e4: mov       x28, x0
000208e8: mov       x0, x21
000208ec: bl        #0x85d1c ; ->_objc_release
000208f0: mov       x0, x22
000208f4: bl        #0x85d1c ; ->_objc_release
000208f8: b         #0x2094c
000208fc: mov       x28, x0
00020900: mov       x0, x19
00020904: bl        #0x85d1c ; ->_objc_release
00020908: b         #0x20918
0002090c: mov       x28, x0
00020910: b         #0x2092c
00020914: mov       x28, x0
00020918: mov       x0, x25
0002091c: bl        #0x85d1c ; ->_objc_release
00020920: mov       x0, x20
00020924: bl        #0x85d1c ; ->_objc_release
00020928: ldr       x25, [sp, #0x40]
0002092c: mov       x0, x24
00020930: bl        #0x85d1c ; ->_objc_release
00020934: ldr       x24, [sp, #0x48]
00020938: ldr       x0, [sp, #0x30]
0002093c: bl        #0x85d1c ; ->_objc_release
00020940: ldr       x0, [sp, #0x38]
00020944: b         #0x20990
00020948: mov       x28, x0
0002094c: mov       x0, x19
00020950: bl        #0x85d1c ; ->_objc_release
00020954: b         #0x20964
00020958: mov       x28, x0
0002095c: b         #0x20978
00020960: mov       x28, x0
00020964: mov       x0, x25
00020968: bl        #0x85d1c ; ->_objc_release
0002096c: mov       x0, x20
00020970: bl        #0x85d1c ; ->_objc_release
00020974: ldr       x25, [sp, #0x40]
00020978: mov       x0, x24
0002097c: bl        #0x85d1c ; ->_objc_release
00020980: ldr       x24, [sp, #0x48]
00020984: ldr       x0, [sp, #0x38]
00020988: bl        #0x85d1c ; ->_objc_release
0002098c: mov       x0, x26
00020990: bl        #0x85d1c ; ->_objc_release
00020994: ldr       x0, [sp, #0x10]
00020998: bl        #0x85d1c ; ->_objc_release
0002099c: ldr       x0, [sp, #0x28]
000209a0: bl        #0x85d1c ; ->_objc_release
000209a4: mov       x0, x24
000209a8: bl        #0x85d1c ; ->_objc_release
000209ac: ldr       x0, [sp, #0x20]
000209b0: bl        #0x85d1c ; ->_objc_release
000209b4: mov       x0, x24
000209b8: bl        #0x85d1c ; ->_objc_release
000209bc: ldr       x0, [sp, #0x20]
000209c0: bl        #0x85d1c ; ->_objc_release
000209c4: mov       x0, x25
000209c8: bl        #0x85d1c ; ->_objc_release
000209cc: ldr       x0, [sp, #0x18]
000209d0: bl        #0x85d1c ; ->_objc_release
000209d4: mov       x0, x28
000209d8: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x209dc size=0xd64 +[ConfigHandler collectConfigFromUI] =====
000209dc: stp       x28, x27, [sp, #-0x60]!
000209e0: stp       x26, x25, [sp, #0x10]
000209e4: stp       x24, x23, [sp, #0x20]
000209e8: stp       x22, x21, [sp, #0x30]
000209ec: stp       x20, x19, [sp, #0x40]
000209f0: stp       x29, x30, [sp, #0x50]
000209f4: add       x29, sp, #0x50
000209f8: sub       sp, sp, #0x230
000209fc: adrp      x8, #0xac000
00020a00: ldr       x8, [x8, #0xa58] ; "n"
00020a04: ldr       x8, [x8]
00020a08: stur      x8, [x29, #-0x60]
00020a0c: adrp      x8, #0x2d0000
00020a10: ldr       x0, [x8, #0x5a0]
00020a14: cbz       x0, #0x20e88
00020a18: movi      v0.16b, #0
00020a1c: stp       q0, q0, [sp, #0x90]
00020a20: stp       q0, q0, [sp, #0x70]
00020a24: bl        #0x89140 ; ->objc_msgSend$subviews
00020a28: mov       x29, x29
00020a2c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020a30: mov       x19, x0
00020a34: bl        #0x876a0 ; ->objc_msgSend$firstObject
00020a38: mov       x29, x29
00020a3c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020a40: mov       x21, x0
00020a44: bl        #0x89140 ; ->objc_msgSend$subviews
00020a48: mov       x29, x29
00020a4c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020a50: mov       x20, x0
00020a54: mov       x0, x21
00020a58: bl        #0x85d1c ; ->_objc_release
00020a5c: mov       x0, x19
00020a60: bl        #0x85d1c ; ->_objc_release
00020a64: add       x2, sp, #0x70
00020a68: sub       x3, x29, #0xe0
00020a6c: mov       x0, x20
00020a70: mov       w4, #0x10
00020a74: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00020a78: mov       x21, x0
00020a7c: cbz       x0, #0x20ae8
00020a80: ldr       x8, [sp, #0x80]
00020a84: ldr       x22, [x8]
00020a88: mov       x23, #0
00020a8c: ldr       x8, [sp, #0x80]
00020a90: ldr       x8, [x8]
00020a94: cmp       x8, x22
00020a98: b.eq      #0x20aa4
00020a9c: mov       x0, x20
00020aa0: bl        #0x85cc8 ; ->_objc_enumerationMutation
00020aa4: ldr       x8, [sp, #0x78]
00020aa8: ldr       x19, [x8, x23, lsl #3]
00020aac: bl        #0x86320 ; ->[_OBJC_CLASS_$_UIScrollView class]
00020ab0: mov       x2, x0
00020ab4: mov       x0, x19
00020ab8: bl        #0x87bc0 ; ->objc_msgSend$isKindOfClass:
00020abc: tbnz      w0, #0, #0x20af0
00020ac0: add       x23, x23, #1
00020ac4: cmp       x21, x23
00020ac8: b.ne      #0x20a8c
00020acc: add       x2, sp, #0x70
00020ad0: sub       x3, x29, #0xe0
00020ad4: mov       x0, x20
00020ad8: mov       w4, #0x10
00020adc: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00020ae0: mov       x21, x0
00020ae4: cbnz      x0, #0x20a88
00020ae8: mov       x19, x20
00020aec: b         #0x212d8
00020af0: mov       x0, x19
00020af4: bl        #0x85d28 ; ->_objc_retain
00020af8: mov       x0, x20
00020afc: bl        #0x85d1c ; ->_objc_release
00020b00: cbz       x19, #0x20e88
00020b04: adrp      x8, #0x2d0000
00020b08: ldr       x8, [x8, #0xfa8]
00020b0c: cmn       x8, #1
00020b10: b.ne      #0x2131c
00020b14: adrp      x8, #0x2d0000
00020b18: ldr       x0, [x8, #0xfa0]
00020b1c: bl        #0x85d28 ; ->_objc_retain
00020b20: str       x0, [sp, #0x28]
00020b24: str       x0, [sp, #0x130]
00020b28: adrp      x8, #0x2d0000
00020b2c: ldr       x8, [x8, #0xfd8]
00020b30: cmn       x8, #1
00020b34: b.ne      #0x21334
00020b38: adrp      x8, #0x2d0000
00020b3c: ldr       x0, [x8, #0xfd0]
00020b40: bl        #0x85d28 ; ->_objc_retain
00020b44: str       x0, [sp, #0x20]
00020b48: str       x0, [sp, #0x138]
00020b4c: adrp      x8, #0x2d1000
00020b50: ldr       x8, [x8, #8]
00020b54: cmn       x8, #1
00020b58: b.ne      #0x2134c
00020b5c: adrp      x8, #0x2d1000
00020b60: ldr       x0, [x8]
00020b64: bl        #0x85d28 ; ->_objc_retain
00020b68: str       x0, [sp, #0x18]
00020b6c: str       x0, [sp, #0x140]
00020b70: adrp      x8, #0x2d1000
00020b74: ldr       x8, [x8, #0x38]
00020b78: cmn       x8, #1
00020b7c: b.ne      #0x21364
00020b80: adrp      x8, #0x2d1000
00020b84: ldr       x0, [x8, #0x30]
00020b88: bl        #0x85d28 ; ->_objc_retain
00020b8c: str       x0, [sp, #0x10]
00020b90: str       x0, [sp, #0x148]
00020b94: adrp      x8, #0x2d1000
00020b98: ldr       x8, [x8, #0x70]
00020b9c: cmn       x8, #1
00020ba0: b.ne      #0x2137c
00020ba4: adrp      x8, #0x2d1000
00020ba8: ldr       x0, [x8, #0x68]
00020bac: bl        #0x85d28 ; ->_objc_retain
00020bb0: str       x0, [sp, #8]
00020bb4: str       x0, [sp, #0x150]
00020bb8: adrp      x8, #0x2d1000
00020bbc: ldr       x8, [x8, #0xa0]
00020bc0: cmn       x8, #1
00020bc4: b.ne      #0x21394
00020bc8: adrp      x8, #0x2d1000
00020bcc: ldr       x0, [x8, #0x98]
00020bd0: bl        #0x85d28 ; ->_objc_retain
00020bd4: str       x0, [sp]
00020bd8: str       x0, [sp, #0x158]
00020bdc: adrp      x8, #0x2d1000
00020be0: ldr       x8, [x8, #0xd0]
00020be4: cmn       x8, #1
00020be8: b.ne      #0x213ac
00020bec: adrp      x8, #0x2d1000
00020bf0: ldr       x27, [x8, #0xc8]
00020bf4: mov       x0, x27
00020bf8: bl        #0x85d28 ; ->_objc_retain
00020bfc: str       x27, [sp, #0x160]
00020c00: adrp      x8, #0x2d1000
00020c04: ldr       x8, [x8, #0x100]
00020c08: cmn       x8, #1
00020c0c: b.ne      #0x213c4
00020c10: adrp      x8, #0x2d1000
00020c14: ldr       x28, [x8, #0xf8]
00020c18: mov       x0, x28
00020c1c: bl        #0x85d28 ; ->_objc_retain
00020c20: str       x28, [sp, #0x168]
00020c24: adrp      x8, #0x2d1000
00020c28: ldr       x8, [x8, #0x130]
00020c2c: cmn       x8, #1
00020c30: b.ne      #0x213dc
00020c34: adrp      x8, #0x2d1000
00020c38: ldr       x21, [x8, #0x128]
00020c3c: mov       x0, x21
00020c40: bl        #0x85d28 ; ->_objc_retain
00020c44: str       x21, [sp, #0x170]
00020c48: adrp      x8, #0x2d1000
00020c4c: ldr       x8, [x8, #0x160]
00020c50: cmn       x8, #1
00020c54: b.ne      #0x213f4
00020c58: adrp      x8, #0x2d1000
00020c5c: ldr       x22, [x8, #0x158]
00020c60: mov       x0, x22
00020c64: bl        #0x85d28 ; ->_objc_retain
00020c68: str       x22, [sp, #0x178]
00020c6c: adrp      x8, #0x2d1000
00020c70: ldr       x8, [x8, #0x190]
00020c74: cmn       x8, #1
00020c78: b.ne      #0x2140c
00020c7c: adrp      x8, #0x2d1000
00020c80: ldr       x23, [x8, #0x188]
00020c84: mov       x0, x23
00020c88: bl        #0x85d28 ; ->_objc_retain
00020c8c: str       x23, [sp, #0x180]
00020c90: adrp      x8, #0x2d1000
00020c94: ldr       x8, [x8, #0x1c0]
00020c98: cmn       x8, #1
00020c9c: b.ne      #0x21424
00020ca0: adrp      x8, #0x2d1000
00020ca4: ldr       x24, [x8, #0x1b8]
00020ca8: mov       x0, x24
00020cac: bl        #0x85d28 ; ->_objc_retain
00020cb0: str       x24, [sp, #0x188]
00020cb4: adrp      x8, #0x2d1000
00020cb8: ldr       x8, [x8, #0x1f0]
00020cbc: cmn       x8, #1
00020cc0: b.ne      #0x2143c
00020cc4: adrp      x8, #0x2d1000
00020cc8: ldr       x25, [x8, #0x1e8]
00020ccc: mov       x0, x25
00020cd0: bl        #0x85d28 ; ->_objc_retain
00020cd4: str       x25, [sp, #0x190]
00020cd8: adrp      x8, #0x2d1000
00020cdc: ldr       x8, [x8, #0x220]
00020ce0: cmn       x8, #1
00020ce4: b.ne      #0x21454
00020ce8: adrp      x8, #0x2d1000
00020cec: ldr       x26, [x8, #0x218]
00020cf0: mov       x0, x26
00020cf4: bl        #0x85d28 ; ->_objc_retain
00020cf8: str       x26, [sp, #0x198]
00020cfc: add       x2, sp, #0x130
00020d00: mov       w3, #0xe
00020d04: bl        #0x86020 ; ->[_OBJC_CLASS_$_NSArray arrayWithObjects:count:]
00020d08: mov       x29, x29
00020d0c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020d10: mov       x20, x0
00020d14: mov       x0, x26
00020d18: bl        #0x85d1c ; ->_objc_release
00020d1c: mov       x0, x25
00020d20: bl        #0x85d1c ; ->_objc_release
00020d24: mov       x0, x24
00020d28: bl        #0x85d1c ; ->_objc_release
00020d2c: mov       x0, x23
00020d30: bl        #0x85d1c ; ->_objc_release
00020d34: mov       x0, x22
00020d38: bl        #0x85d1c ; ->_objc_release
00020d3c: mov       x0, x21
00020d40: bl        #0x85d1c ; ->_objc_release
00020d44: mov       x0, x28
00020d48: bl        #0x85d1c ; ->_objc_release
00020d4c: mov       x0, x27
00020d50: bl        #0x85d1c ; ->_objc_release
00020d54: ldr       x0, [sp]
00020d58: bl        #0x85d1c ; ->_objc_release
00020d5c: ldr       x0, [sp, #8]
00020d60: bl        #0x85d1c ; ->_objc_release
00020d64: ldr       x0, [sp, #0x10]
00020d68: bl        #0x85d1c ; ->_objc_release
00020d6c: ldr       x0, [sp, #0x18]
00020d70: bl        #0x85d1c ; ->_objc_release
00020d74: ldr       x0, [sp, #0x20]
00020d78: bl        #0x85d1c ; ->_objc_release
00020d7c: ldr       x0, [sp, #0x28]
00020d80: bl        #0x85d1c ; ->_objc_release
00020d84: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
00020d88: mov       x29, x29
00020d8c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020d90: mov       x21, x0
00020d94: mov       x22, #0
00020d98: mov       w26, #0x64
00020d9c: adrp      x27, #0xa7000
00020da0: add       x27, x27, #0x4b8 ; GOT->___CFConstantStringClassReference
00020da4: mov       x0, x20
00020da8: bl        #0x873c0 ; ->objc_msgSend$count
00020dac: cmp       x22, x0
00020db0: b.hs      #0x20e90
00020db4: and       x8, x22, x26
00020db8: orr       x9, x22, x26
00020dbc: add       x2, x8, x9
00020dc0: mov       x0, x19
00020dc4: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00020dc8: mov       x29, x29
00020dcc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020dd0: mov       x23, x0
00020dd4: mov       x24, x27
00020dd8: bl        #0x86360 ; ->[_OBJC_CLASS_$_UITextField class]
00020ddc: mov       x2, x0
00020de0: mov       x24, x27
00020de4: mov       x0, x23
00020de8: bl        #0x87bc0 ; ->objc_msgSend$isKindOfClass:
00020dec: tbnz      w0, #0, #0x20e10
00020df0: mov       x24, x27
00020df4: bl        #0x86380 ; ->[_OBJC_CLASS_$_UITextView class]
00020df8: mov       x2, x0
00020dfc: mov       x24, x27
00020e00: mov       x0, x23
00020e04: bl        #0x87bc0 ; ->objc_msgSend$isKindOfClass:
00020e08: mov       x24, x27
00020e0c: cbz       w0, #0x20e40
00020e10: mov       x24, x27
00020e14: mov       x0, x23
00020e18: bl        #0x89200 ; ->objc_msgSend$text
00020e1c: mov       x29, x29
00020e20: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020e24: cmp       x0, #0
00020e28: csel      x24, x27, x0, eq
00020e2c: mov       x25, x0
00020e30: mov       x0, x24
00020e34: bl        #0x85d28 ; ->_objc_retain
00020e38: mov       x0, x25
00020e3c: bl        #0x85d1c ; ->_objc_release
00020e40: mov       x0, x20
00020e44: mov       x2, x22
00020e48: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00020e4c: mov       x29, x29
00020e50: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020e54: mov       x25, x0
00020e58: mov       x0, x21
00020e5c: mov       x2, x24
00020e60: mov       x3, x25
00020e64: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00020e68: mov       x0, x25
00020e6c: bl        #0x85d1c ; ->_objc_release
00020e70: mov       x0, x24
00020e74: bl        #0x85d1c ; ->_objc_release
00020e78: mov       x0, x23
00020e7c: bl        #0x85d1c ; ->_objc_release
00020e80: add       x22, x22, #1
00020e84: b         #0x20da4
00020e88: mov       x21, #0
00020e8c: b         #0x212e0
00020e90: mov       x0, x19
00020e94: mov       w2, #0x1f4
00020e98: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00020e9c: mov       x29, x29
00020ea0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020ea4: str       x0, [sp, #0x28]
00020ea8: cbz       x0, #0x20ef0
00020eac: ldr       x0, [sp, #0x28]
00020eb0: bl        #0x89380 ; ->objc_msgSend$value
00020eb4: bl        #0x867c0 ; ->[_OBJC_CLASS_$_NSNumber numberWithFloat:]
00020eb8: mov       x29, x29
00020ebc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020ec0: mov       x23, x0
00020ec4: adrp      x8, #0x2d1000
00020ec8: ldr       x8, [x8, #0x250]
00020ecc: cmn       x8, #1
00020ed0: b.ne      #0x2146c
00020ed4: adrp      x8, #0x2d1000
00020ed8: ldr       x3, [x8, #0x248]
00020edc: mov       x0, x21
00020ee0: mov       x2, x23
00020ee4: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00020ee8: mov       x0, x23
00020eec: bl        #0x85d1c ; ->_objc_release
00020ef0: mov       x0, x19
00020ef4: mov       w2, #0x258
00020ef8: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00020efc: mov       x29, x29
00020f00: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020f04: str       x0, [sp, #0x20]
00020f08: cbz       x0, #0x21100
00020f0c: ldr       x0, [sp, #0x20]
00020f10: bl        #0x87c00 ; ->objc_msgSend$isOn
00020f14: mov       x2, x0
00020f18: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
00020f1c: mov       x29, x29
00020f20: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020f24: mov       x24, x0
00020f28: adrp      x8, #0x2d1000
00020f2c: ldr       x8, [x8, #0x280]
00020f30: cmn       x8, #1
00020f34: b.ne      #0x21484
00020f38: adrp      x8, #0x2d1000
00020f3c: ldr       x3, [x8, #0x278]
00020f40: mov       x0, x21
00020f44: mov       x2, x24
00020f48: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00020f4c: mov       x0, x24
00020f50: bl        #0x85d1c ; ->_objc_release
00020f54: mov       x0, x19
00020f58: mov       w2, #0x25a
00020f5c: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00020f60: mov       x29, x29
00020f64: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020f68: mov       x24, x0
00020f6c: cbz       x0, #0x20fb8
00020f70: mov       x0, x24
00020f74: bl        #0x87c00 ; ->objc_msgSend$isOn
00020f78: mov       x2, x0
00020f7c: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
00020f80: mov       x29, x29
00020f84: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020f88: mov       x25, x0
00020f8c: adrp      x8, #0x2d1000
00020f90: ldr       x8, [x8, #0x2b0]
00020f94: cmn       x8, #1
00020f98: b.ne      #0x214bc
00020f9c: adrp      x8, #0x2d1000
00020fa0: ldr       x3, [x8, #0x2a8]
00020fa4: mov       x0, x21
00020fa8: mov       x2, x25
00020fac: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00020fb0: mov       x0, x25
00020fb4: bl        #0x85d1c ; ->_objc_release
00020fb8: mov       x0, x19
00020fbc: mov       w2, #0x25b
00020fc0: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00020fc4: mov       x29, x29
00020fc8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020fcc: mov       x25, x0
00020fd0: cbz       x0, #0x2101c
00020fd4: mov       x0, x25
00020fd8: bl        #0x87c00 ; ->objc_msgSend$isOn
00020fdc: mov       x2, x0
00020fe0: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
00020fe4: mov       x29, x29
00020fe8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00020fec: mov       x26, x0
00020ff0: adrp      x8, #0x2d1000
00020ff4: ldr       x8, [x8, #0x2d8]
00020ff8: cmn       x8, #1
00020ffc: b.ne      #0x214d4
00021000: adrp      x8, #0x2d1000
00021004: ldr       x3, [x8, #0x2d0]
00021008: mov       x0, x21
0002100c: mov       x2, x26
00021010: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00021014: mov       x0, x26
00021018: bl        #0x85d1c ; ->_objc_release
0002101c: mov       x0, x19
00021020: mov       w2, #0x25c
00021024: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
00021028: mov       x29, x29
0002102c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00021030: mov       x26, x0
00021034: cbz       x0, #0x21080
00021038: mov       x0, x26
0002103c: bl        #0x87c00 ; ->objc_msgSend$isOn
00021040: mov       x2, x0
00021044: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
00021048: mov       x29, x29
0002104c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00021050: mov       x28, x0
00021054: adrp      x8, #0x2d1000
00021058: ldr       x8, [x8, #0x308]
0002105c: cmn       x8, #1
00021060: b.ne      #0x214ec
00021064: adrp      x8, #0x2d1000
00021068: ldr       x3, [x8, #0x300]
0002106c: mov       x0, x21
00021070: mov       x2, x28
00021074: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00021078: mov       x0, x28
0002107c: bl        #0x85d1c ; ->_objc_release
00021080: mov       x0, x19
00021084: mov       w2, #0x25d
00021088: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
0002108c: mov       x29, x29
00021090: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00021094: cbz       x0, #0x210e4
00021098: mov       x28, x0
0002109c: bl        #0x87c00 ; ->objc_msgSend$isOn
000210a0: mov       x2, x0
000210a4: bl        #0x86780 ; ->[_OBJC_CLASS_$_NSNumber numberWithBool:]
000210a8: mov       x29, x29
000210ac: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000210b0: mov       x27, x0
000210b4: adrp      x8, #0x2d1000
000210b8: ldr       x8, [x8, #0x338]
000210bc: cmn       x8, #1
000210c0: b.ne      #0x21504
000210c4: adrp      x8, #0x2d1000
000210c8: ldr       x3, [x8, #0x330]
000210cc: mov       x0, x21
000210d0: mov       x2, x27
000210d4: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
000210d8: mov       x0, x27
000210dc: bl        #0x85d1c ; ->_objc_release
000210e0: mov       x0, x28
000210e4: bl        #0x85d1c ; ->_objc_release
000210e8: mov       x0, x26
000210ec: bl        #0x85d1c ; ->_objc_release
000210f0: mov       x0, x25
000210f4: bl        #0x85d1c ; ->_objc_release
000210f8: mov       x0, x24
000210fc: bl        #0x85d1c ; ->_objc_release
00021100: mov       x0, x19
00021104: mov       w2, #0x2bc
00021108: bl        #0x89400 ; ->objc_msgSend$viewWithTag:
0002110c: mov       x29, x29
00021110: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00021114: mov       x24, x0
00021118: cbz       x0, #0x21160
0002111c: mov       x0, x24
00021120: bl        #0x89380 ; ->objc_msgSend$value
00021124: adrp      x8, #0xa8000
00021128: add       x8, x8, #0x9d8 ; @" slow"
0002112c: adrp      x9, #0xa8000
00021130: add       x9, x9, #0x9b8 ; @" fast"
00021134: fmov      s1, #0.50000000
00021138: fcmp      s0, s1
0002113c: csel      x2, x9, x8, mi
00021140: adrp      x8, #0x2d1000
00021144: ldr       x8, [x8, #0x368]
00021148: cmn       x8, #1
0002114c: b.ne      #0x2149c
00021150: adrp      x8, #0x2d1000
00021154: ldr       x3, [x8, #0x360]
00021158: mov       x0, x21
0002115c: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00021160: adrp      x22, #0x2d0000
00021164: ldr       x0, [x22, #0x508]
00021168: cbnz      x0, #0x21174
0002116c: bl        #0x27a98
00021170: ldr       x0, [x22, #0x508]
00021174: adrp      x23, #0x2d0000
00021178: ldr       x25, [x23, #0xf38]
0002117c: bl        #0x873c0 ; ->objc_msgSend$count
00021180: cmp       x25, x0
00021184: b.hs      #0x211c4
00021188: ldr       x0, [x22, #0x508]
0002118c: ldr       x2, [x23, #0xf38]
00021190: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00021194: mov       x29, x29
00021198: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0002119c: mov       x27, x0
000211a0: adrp      x2, #0xa9000
000211a4: add       x2, x2, #0xd98 ; @" config"
000211a8: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
000211ac: mov       x29, x29
000211b0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000211b4: mov       x25, x0
000211b8: mov       x0, x27
000211bc: bl        #0x85d1c ; ->_objc_release
000211c0: b         #0x211c8
000211c4: mov       x25, #0
000211c8: movi      v0.16b, #0
000211cc: stp       q0, q0, [sp, #0x50]
000211d0: stp       q0, q0, [sp, #0x30]
000211d4: mov       x0, x25
000211d8: bl        #0x85d28 ; ->_objc_retain
000211dc: add       x2, sp, #0x30
000211e0: add       x3, sp, #0xb0
000211e4: mov       w4, #0x10
000211e8: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
000211ec: mov       x26, x0
000211f0: cbz       x0, #0x212a8
000211f4: ldr       x8, [sp, #0x40]
000211f8: ldr       x22, [x8]
000211fc: mov       x23, #0
00021200: b         #0x21220
00021204: mov       x0, x28
00021208: bl        #0x85d1c ; ->_objc_release
0002120c: and       x8, x23, #1
00021210: eor       x9, x23, #1
00021214: add       x23, x9, x8, lsl #1
00021218: cmp       x23, x26
0002121c: b.eq      #0x2128c
00021220: ldr       x8, [sp, #0x40]
00021224: ldr       x8, [x8]
00021228: cmp       x8, x22
0002122c: b.eq      #0x21238
00021230: mov       x0, x25
00021234: bl        #0x85cc8 ; ->_objc_enumerationMutation
00021238: ldr       x8, [sp, #0x38]
0002123c: ldr       x27, [x8, x23, lsl #3]
00021240: mov       x0, x21
00021244: mov       x2, x27
00021248: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0002124c: mov       x29, x29
00021250: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00021254: mov       x28, x0
00021258: bl        #0x85d1c ; ->_objc_release
0002125c: cbnz      x28, #0x2120c
00021260: mov       x0, x25
00021264: mov       x2, x27
00021268: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0002126c: mov       x29, x29
00021270: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00021274: mov       x28, x0
00021278: mov       x0, x21
0002127c: mov       x2, x28
00021280: mov       x3, x27
00021284: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00021288: b         #0x21204
0002128c: add       x2, sp, #0x30
00021290: add       x3, sp, #0xb0
00021294: mov       x0, x25
00021298: mov       w4, #0x10
0002129c: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
000212a0: mov       x26, x0
000212a4: cbnz      x0, #0x211fc
000212a8: mov       x0, x25
000212ac: bl        #0x85d1c ; ->_objc_release
000212b0: mov       x0, x25
000212b4: bl        #0x85d1c ; ->_objc_release
000212b8: mov       x0, x24
000212bc: bl        #0x85d1c ; ->_objc_release
000212c0: ldr       x0, [sp, #0x20]
000212c4: bl        #0x85d1c ; ->_objc_release
000212c8: ldr       x0, [sp, #0x28]
000212cc: bl        #0x85d1c ; ->_objc_release
000212d0: mov       x0, x20
000212d4: bl        #0x85d1c ; ->_objc_release
000212d8: mov       x0, x19
000212dc: bl        #0x85d1c ; ->_objc_release
000212e0: ldur      x8, [x29, #-0x60]
000212e4: adrp      x9, #0xac000
000212e8: ldr       x9, [x9, #0xa58] ; "n"
000212ec: ldr       x9, [x9]
000212f0: cmp       x9, x8
000212f4: b.ne      #0x2151c
000212f8: mov       x0, x21
000212fc: add       sp, sp, #0x230
00021300: ldp       x29, x30, [sp, #0x50]
00021304: ldp       x20, x19, [sp, #0x40]
00021308: ldp       x22, x21, [sp, #0x30]
0002130c: ldp       x24, x23, [sp, #0x20]
00021310: ldp       x26, x25, [sp, #0x10]
00021314: ldp       x28, x27, [sp], #0x60
00021318: b         #0x85ca4 ; ->_objc_autoreleaseReturnValue
0002131c: adrp      x0, #0x2d0000
00021320: add       x0, x0, #0xfa8
00021324: adrp      x1, #0xa1000
00021328: add       x1, x1, #0x1b0 ; GOT->__NSConcreteGlobalBlock
0002132c: bl        #0x85b78 ; ->_dispatch_once
00021330: b         #0x20b14
00021334: adrp      x0, #0x2d0000
00021338: add       x0, x0, #0xfd8
0002133c: adrp      x1, #0xa1000
00021340: add       x1, x1, #0x1f0 ; GOT->__NSConcreteGlobalBlock
00021344: bl        #0x85b78 ; ->_dispatch_once
00021348: b         #0x20b38
0002134c: adrp      x0, #0x2d1000
00021350: add       x0, x0, #8
00021354: adrp      x1, #0xa1000
00021358: add       x1, x1, #0x230 ; GOT->__NSConcreteGlobalBlock
0002135c: bl        #0x85b78 ; ->_dispatch_once
00021360: b         #0x20b5c
00021364: adrp      x0, #0x2d1000
00021368: add       x0, x0, #0x38
0002136c: adrp      x1, #0xa1000
00021370: add       x1, x1, #0x270 ; GOT->__NSConcreteGlobalBlock
00021374: bl        #0x85b78 ; ->_dispatch_once
00021378: b         #0x20b80
0002137c: adrp      x0, #0x2d1000
00021380: add       x0, x0, #0x70
00021384: adrp      x1, #0xa1000
00021388: add       x1, x1, #0x2b0 ; GOT->__NSConcreteGlobalBlock
0002138c: bl        #0x85b78 ; ->_dispatch_once
00021390: b         #0x20ba4
00021394: adrp      x0, #0x2d1000
00021398: add       x0, x0, #0xa0
0002139c: adrp      x1, #0xa1000
000213a0: add       x1, x1, #0x2f0 ; GOT->__NSConcreteGlobalBlock
000213a4: bl        #0x85b78 ; ->_dispatch_once
000213a8: b         #0x20bc8
000213ac: adrp      x0, #0x2d1000
000213b0: add       x0, x0, #0xd0
000213b4: adrp      x1, #0xa1000
000213b8: add       x1, x1, #0x330 ; GOT->__NSConcreteGlobalBlock
000213bc: bl        #0x85b78 ; ->_dispatch_once
000213c0: b         #0x20bec
000213c4: adrp      x0, #0x2d1000
000213c8: add       x0, x0, #0x100
000213cc: adrp      x1, #0xa1000
000213d0: add       x1, x1, #0x370 ; GOT->__NSConcreteGlobalBlock
000213d4: bl        #0x85b78 ; ->_dispatch_once
000213d8: b         #0x20c10
000213dc: adrp      x0, #0x2d1000
000213e0: add       x0, x0, #0x130
000213e4: adrp      x1, #0xa1000
000213e8: add       x1, x1, #0x3b0 ; GOT->__NSConcreteGlobalBlock
000213ec: bl        #0x85b78 ; ->_dispatch_once
000213f0: b         #0x20c34
000213f4: adrp      x0, #0x2d1000
000213f8: add       x0, x0, #0x160
000213fc: adrp      x1, #0xa1000
00021400: add       x1, x1, #0x3f0 ; GOT->__NSConcreteGlobalBlock
00021404: bl        #0x85b78 ; ->_dispatch_once
00021408: b         #0x20c58
0002140c: adrp      x0, #0x2d1000
00021410: add       x0, x0, #0x190
00021414: adrp      x1, #0xa1000
00021418: add       x1, x1, #0x430 ; GOT->__NSConcreteGlobalBlock
0002141c: bl        #0x85b78 ; ->_dispatch_once
00021420: b         #0x20c7c
00021424: adrp      x0, #0x2d1000
00021428: add       x0, x0, #0x1c0
0002142c: adrp      x1, #0xa1000
00021430: add       x1, x1, #0x470 ; GOT->__NSConcreteGlobalBlock
00021434: bl        #0x85b78 ; ->_dispatch_once
00021438: b         #0x20ca0
0002143c: adrp      x0, #0x2d1000
00021440: add       x0, x0, #0x1f0
00021444: adrp      x1, #0xa1000
00021448: add       x1, x1, #0x4b0 ; GOT->__NSConcreteGlobalBlock
0002144c: bl        #0x85b78 ; ->_dispatch_once
00021450: b         #0x20cc4
00021454: adrp      x0, #0x2d1000
00021458: add       x0, x0, #0x220
0002145c: adrp      x1, #0xa1000
00021460: add       x1, x1, #0x4f0 ; GOT->__NSConcreteGlobalBlock
00021464: bl        #0x85b78 ; ->_dispatch_once
00021468: b         #0x20ce8
0002146c: adrp      x0, #0x2d1000
00021470: add       x0, x0, #0x250
00021474: adrp      x1, #0xa1000
00021478: add       x1, x1, #0x530 ; GOT->__NSConcreteGlobalBlock
0002147c: bl        #0x85b78 ; ->_dispatch_once
00021480: b         #0x20ed4
00021484: adrp      x0, #0x2d1000
00021488: add       x0, x0, #0x280
0002148c: adrp      x1, #0xa1000
00021490: add       x1, x1, #0x570 ; GOT->__NSConcreteGlobalBlock
00021494: bl        #0x85b78 ; ->_dispatch_once
00021498: b         #0x20f38
0002149c: adrp      x0, #0x2d1000
000214a0: add       x0, x0, #0x368
000214a4: adrp      x1, #0xa1000
000214a8: add       x1, x1, #0x6b0 ; GOT->__NSConcreteGlobalBlock
000214ac: mov       x22, x2
000214b0: bl        #0x85b78 ; ->_dispatch_once
000214b4: mov       x2, x22
000214b8: b         #0x21150
000214bc: adrp      x0, #0x2d1000
000214c0: add       x0, x0, #0x2b0
000214c4: adrp      x1, #0xa1000
000214c8: add       x1, x1, #0x5b0 ; GOT->__NSConcreteGlobalBlock
000214cc: bl        #0x85b78 ; ->_dispatch_once
000214d0: b         #0x20f9c
000214d4: adrp      x0, #0x2d1000
000214d8: add       x0, x0, #0x2d8
000214dc: adrp      x1, #0xa1000
000214e0: add       x1, x1, #0x5f0 ; GOT->__NSConcreteGlobalBlock
000214e4: bl        #0x85b78 ; ->_dispatch_once
000214e8: b         #0x21000
000214ec: adrp      x0, #0x2d1000
000214f0: add       x0, x0, #0x308
000214f4: adrp      x1, #0xa1000
000214f8: add       x1, x1, #0x630 ; GOT->__NSConcreteGlobalBlock
000214fc: bl        #0x85b78 ; ->_dispatch_once
00021500: b         #0x21064
00021504: adrp      x0, #0x2d1000
00021508: add       x0, x0, #0x338
0002150c: adrp      x1, #0xa1000
00021510: add       x1, x1, #0x670 ; GOT->__NSConcreteGlobalBlock
00021514: bl        #0x85b78 ; ->_dispatch_once
00021518: b         #0x210c4
0002151c: bl        #0x85aac ; ->___stack_chk_fail
00021520: str       x0, [sp, #0x18]
00021524: mov       x0, x27
00021528: bl        #0x85d1c ; ->_objc_release
0002152c: b         #0x21590
00021530: b         #0x2158c
00021534: b         #0x2159c
00021538: str       x0, [sp, #0x18]
0002153c: b         #0x215a8
00021540: mov       x26, x0
00021544: mov       x0, x27
00021548: b         #0x21704
0002154c: b         #0x2159c
00021550: mov       x26, x0
00021554: b         #0x21708
00021558: mov       x26, x0
0002155c: b         #0x21708
00021560: str       x0, [sp, #0x18]
00021564: b         #0x215a8
00021568: str       x0, [sp, #0x18]
0002156c: b         #0x215b0
00021570: mov       x26, x0
00021574: b         #0x21710
00021578: mov       x26, x0
0002157c: b         #0x21708
00021580: mov       x26, x0
00021584: mov       x0, x23
00021588: b         #0x21714
0002158c: str       x0, [sp, #0x18]
00021590: mov       x0, x28
00021594: bl        #0x85d1c ; ->_objc_release
00021598: b         #0x215a0
0002159c: str       x0, [sp, #0x18]
000215a0: mov       x0, x26
000215a4: bl        #0x85d1c ; ->_objc_release
000215a8: mov       x0, x25
000215ac: bl        #0x85d1c ; ->_objc_release
000215b0: mov       x0, x24
000215b4: bl        #0x85d1c ; ->_objc_release
000215b8: ldr       x26, [sp, #0x18]
000215bc: b         #0x21710
000215c0: str       x0, [sp, #0x18]
000215c4: b         #0x215a8
000215c8: str       x0, [sp, #0x18]
000215cc: b         #0x215b0
000215d0: b         #0x216f4
000215d4: mov       x26, x0
000215d8: b         #0x21710
000215dc: mov       x26, x0
000215e0: b         #0x21718
000215e4: mov       x26, x0
000215e8: b         #0x21720
000215ec: mov       x26, x0
000215f0: b         #0x21728
000215f4: mov       x20, x0
000215f8: mov       x0, x26
000215fc: bl        #0x85d1c ; ->_objc_release
00021600: mov       x0, x25
00021604: bl        #0x85d1c ; ->_objc_release
00021608: mov       x0, x24
0002160c: bl        #0x85d1c ; ->_objc_release
00021610: mov       x0, x23
00021614: bl        #0x85d1c ; ->_objc_release
00021618: mov       x0, x22
0002161c: bl        #0x85d1c ; ->_objc_release
00021620: mov       x0, x21
00021624: bl        #0x85d1c ; ->_objc_release
00021628: mov       x0, x28
0002162c: bl        #0x85d1c ; ->_objc_release
00021630: mov       x0, x27
00021634: bl        #0x85d1c ; ->_objc_release
00021638: ldr       x0, [sp]
0002163c: bl        #0x85d1c ; ->_objc_release
00021640: ldr       x0, [sp, #8]
00021644: bl        #0x85d1c ; ->_objc_release
00021648: ldr       x0, [sp, #0x10]
0002164c: mov       x26, x20
00021650: bl        #0x85d1c ; ->_objc_release
00021654: ldr       x0, [sp, #0x18]
00021658: bl        #0x85d1c ; ->_objc_release
0002165c: ldr       x0, [sp, #0x20]
00021660: bl        #0x85d1c ; ->_objc_release
00021664: ldr       x0, [sp, #0x28]
00021668: b         #0x2172c
0002166c: mov       x26, x0
00021670: b         #0x21710
00021674: mov       x26, x0
00021678: b         #0x21718
0002167c: b         #0x216c4
00021680: mov       x26, x0
00021684: b         #0x21708
00021688: b         #0x216c4
0002168c: mov       x26, x0
00021690: mov       x0, x21
00021694: b         #0x2172c
00021698: mov       x26, x0
0002169c: b         #0x21730
000216a0: b         #0x216f4
000216a4: mov       x26, x0
000216a8: b         #0x21720
000216ac: mov       x26, x0
000216b0: mov       x0, x25
000216b4: bl        #0x85d1c ; ->_objc_release
000216b8: b         #0x216d4
000216bc: mov       x26, x0
000216c0: b         #0x21720
000216c4: mov       x26, x0
000216c8: mov       x0, x20
000216cc: b         #0x21734
000216d0: mov       x26, x0
000216d4: mov       x0, x24
000216d8: bl        #0x85d1c ; ->_objc_release
000216dc: mov       x0, x23
000216e0: b         #0x2171c
000216e4: mov       x26, x0
000216e8: mov       x0, x28
000216ec: bl        #0x85d1c ; ->_objc_release
000216f0: b         #0x216f8
000216f4: mov       x26, x0
000216f8: mov       x0, x25
000216fc: bl        #0x85d1c ; ->_objc_release
00021700: mov       x0, x25
00021704: bl        #0x85d1c ; ->_objc_release
00021708: mov       x0, x24
0002170c: bl        #0x85d1c ; ->_objc_release
00021710: ldr       x0, [sp, #0x20]
00021714: bl        #0x85d1c ; ->_objc_release
00021718: ldr       x0, [sp, #0x28]
0002171c: bl        #0x85d1c ; ->_objc_release
00021720: mov       x0, x21
00021724: bl        #0x85d1c ; ->_objc_release
00021728: mov       x0, x20
0002172c: bl        #0x85d1c ; ->_objc_release
00021730: mov       x0, x19
00021734: bl        #0x85d1c ; ->_objc_release
00021738: mov       x0, x26
0002173c: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x23ce0 size=0x27c +[ConfigHandler showHint:] =====
00023ce0: sub       sp, sp, #0x70
00023ce4: stp       x24, x23, [sp, #0x30]
00023ce8: stp       x22, x21, [sp, #0x40]
00023cec: stp       x20, x19, [sp, #0x50]
00023cf0: stp       x29, x30, [sp, #0x60]
00023cf4: add       x29, sp, #0x60
00023cf8: mov       x19, x2
00023cfc: mov       x0, x2
00023d00: bl        #0x85d28 ; ->_objc_retain
00023d04: adrp      x8, #0x2d0000
00023d08: ldr       x20, [x8, #0x5a0]
00023d0c: cbz       x20, #0x23d1c
00023d10: mov       x0, x20
00023d14: bl        #0x85d28 ; ->_objc_retain
00023d18: b         #0x23d30
00023d1c: bl        #0x12ca0
00023d20: mov       x29, x29
00023d24: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00023d28: mov       x20, x0
00023d2c: cbz       x0, #0x23ed4
00023d30: adrp      x8, #0xb2000
00023d34: ldr       x0, [x8, #0x560] ; GOT->_OBJC_CLASS_$_UILabel
00023d38: bl        #0x85c74 ; ->_objc_alloc_init
00023d3c: mov       x21, x0
00023d40: mov       x2, x19
00023d44: bl        #0x88cc0 ; ->objc_msgSend$setText:
00023d48: bl        #0x86040 ; ->[_OBJC_CLASS_$_UIColor blackColor]
00023d4c: mov       x29, x29
00023d50: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00023d54: mov       x23, x0
00023d58: adrp      x8, #0x92000
00023d5c: ldr       d0, [x8, #0xa78]
00023d60: bl        #0x87220 ; ->objc_msgSend$colorWithAlphaComponent:
00023d64: mov       x29, x29
00023d68: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00023d6c: mov       x22, x0
00023d70: mov       x0, x21
00023d74: mov       x2, x22
00023d78: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
00023d7c: mov       x0, x22
00023d80: bl        #0x85d1c ; ->_objc_release
00023d84: mov       x0, x23
00023d88: bl        #0x85d1c ; ->_objc_release
00023d8c: bl        #0x86cc0 ; ->[_OBJC_CLASS_$_UIColor whiteColor]
00023d90: mov       x29, x29
00023d94: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00023d98: mov       x23, x0
00023d9c: mov       x0, x21
00023da0: mov       x2, x23
00023da4: bl        #0x88d00 ; ->objc_msgSend$setTextColor:
00023da8: mov       x0, x23
00023dac: bl        #0x85d1c ; ->_objc_release
00023db0: fmov      d0, #14.00000000
00023db4: bl        #0x86ba0 ; ->[_OBJC_CLASS_$_UIFont systemFontOfSize:]
00023db8: mov       x29, x29
00023dbc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00023dc0: mov       x23, x0
00023dc4: mov       x0, x21
00023dc8: mov       x2, x23
00023dcc: bl        #0x88740 ; ->objc_msgSend$setFont:
00023dd0: mov       x0, x23
00023dd4: bl        #0x85d1c ; ->_objc_release
00023dd8: mov       x0, x21
00023ddc: mov       w2, #1
00023de0: bl        #0x88ce0 ; ->objc_msgSend$setTextAlignment:
00023de4: mov       x0, x21
00023de8: bl        #0x87cc0 ; ->objc_msgSend$layer
00023dec: mov       x29, x29
00023df0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00023df4: mov       x23, x0
00023df8: fmov      d0, #6.00000000
00023dfc: bl        #0x88680 ; ->objc_msgSend$setCornerRadius:
00023e00: mov       x0, x23
00023e04: bl        #0x85d1c ; ->_objc_release
00023e08: mov       x0, x21
00023e0c: mov       w2, #1
00023e10: bl        #0x88600 ; ->objc_msgSend$setClipsToBounds:
00023e14: mov       x0, x21
00023e18: bl        #0x88f60 ; ->objc_msgSend$sizeToFit
00023e1c: mov       x0, x21
00023e20: bl        #0x87720 ; ->objc_msgSend$frame
00023e24: fmov      d4, #-10.00000000
00023e28: fmov      d5, #-6.00000000
00023e2c: bl        #0x85998 ; ->_CGRectInset
00023e30: mov       x0, x21
00023e34: bl        #0x88760 ; ->objc_msgSend$setFrame:
00023e38: mov       x0, x20
00023e3c: bl        #0x87080 ; ->objc_msgSend$bounds
00023e40: fmov      d0, #0.50000000
00023e44: fmul      d0, d2, d0
00023e48: mov       x8, #0x4059000000000000
00023e4c: fmov      d1, x8
00023e50: mov       x0, x21
00023e54: bl        #0x885c0 ; ->objc_msgSend$setCenter:
00023e58: mov       x0, x20
00023e5c: mov       x2, x21
00023e60: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
00023e64: mov       x0, #0
00023e68: mov       w1, #0x9400
00023e6c: movk      w1, #0x7735, lsl #16
00023e70: bl        #0x85b84 ; ->_dispatch_time
00023e74: mov       x22, x0
00023e78: adrp      x8, #0xac000
00023e7c: ldr       x8, [x8, #0xa38] ; "j"
00023e80: mov       w9, #-0x3e000000
00023e84: adrp      x10, #0x23000
00023e88: add       x10, x10, #0xf5c
00023e8c: stp       x8, x9, [sp, #8]
00023e90: adrp      x8, #0xa0000
00023e94: add       x8, x8, #0x100
00023e98: stp       x10, x8, [sp, #0x18]
00023e9c: str       x21, [sp, #0x28]
00023ea0: mov       x0, x21
00023ea4: bl        #0x85d28 ; ->_objc_retain
00023ea8: adrp      x1, #0xac000
00023eac: ldr       x1, [x1, #0xa60] ; "o"
00023eb0: add       x2, sp, #8
00023eb4: mov       x0, x22
00023eb8: bl        #0x85b54 ; ->_dispatch_after
00023ebc: ldr       x0, [sp, #0x28]
00023ec0: bl        #0x85d1c ; ->_objc_release
00023ec4: mov       x0, x21
00023ec8: bl        #0x85d1c ; ->_objc_release
00023ecc: mov       x0, x20
00023ed0: bl        #0x85d1c ; ->_objc_release
00023ed4: mov       x0, x19
00023ed8: bl        #0x85d1c ; ->_objc_release
00023edc: ldp       x29, x30, [sp, #0x60]
00023ee0: ldp       x20, x19, [sp, #0x50]
00023ee4: ldp       x22, x21, [sp, #0x40]
00023ee8: ldp       x24, x23, [sp, #0x30]
00023eec: add       sp, sp, #0x70
00023ef0: ret       
00023ef4: mov       x22, x0
00023ef8: b         #0x23f4c
00023efc: b         #0x23f1c
00023f00: b         #0x23f1c
00023f04: b         #0x23f1c
00023f08: mov       x1, x22
00023f0c: mov       x22, x0
00023f10: mov       x0, x1
00023f14: bl        #0x85d1c ; ->_objc_release
00023f18: b         #0x23f20
00023f1c: mov       x22, x0
00023f20: mov       x0, x23
00023f24: bl        #0x85d1c ; ->_objc_release
00023f28: b         #0x23f3c
00023f2c: mov       x22, x0
00023f30: b         #0x23f44
00023f34: b         #0x23f38
00023f38: mov       x22, x0
00023f3c: mov       x0, x21
00023f40: bl        #0x85d1c ; ->_objc_release
00023f44: mov       x0, x20
00023f48: bl        #0x85d1c ; ->_objc_release
00023f4c: mov       x0, x19
00023f50: bl        #0x85d1c ; ->_objc_release
00023f54: mov       x0, x22
00023f58: bl        #0x85a94 ; ->__Unwind_Resume