
; ===== FUNCTION 0x23f84 size=0x3a4 -[CircleMapVC viewDidLoad] =====
00023f84: sub       sp, sp, #0x80
00023f88: stp       x24, x23, [sp, #0x40]
00023f8c: stp       x22, x21, [sp, #0x50]
00023f90: stp       x20, x19, [sp, #0x60]
00023f94: stp       x29, x30, [sp, #0x70]
00023f98: add       x29, sp, #0x70
00023f9c: mov       x19, x0
00023fa0: adrp      x8, #0xb2000
00023fa4: ldr       x8, [x8, #0x7a8]
00023fa8: stp       x0, x8, [sp, #0x30]
00023fac: adrp      x8, #0xb1000
00023fb0: ldr       x1, [x8, #0x280]
00023fb4: add       x0, sp, #0x30
00023fb8: bl        #0x85d10 ; ->_objc_msgSendSuper2
00023fbc: mov       x0, x19
00023fc0: bl        #0x87180 ; ->objc_msgSend$circleType
00023fc4: adrp      x8, #0xa8000
00023fc8: add       x8, x8, #0xc98 ; GOT->___CFConstantStringClassReference
00023fcc: adrp      x9, #0xa8000
00023fd0: add       x9, x9, #0xc78 ; GOT->___CFConstantStringClassReference
00023fd4: cmp       x0, #1
00023fd8: csel      x2, x9, x8, eq
00023fdc: mov       x0, x19
00023fe0: bl        #0x88dc0 ; ->objc_msgSend$setTitle:
00023fe4: bl        #0x86cc0 ; ->[_OBJC_CLASS_$_UIColor whiteColor]
00023fe8: mov       x29, x29
00023fec: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00023ff0: mov       x20, x0
00023ff4: mov       x0, x19
00023ff8: bl        #0x893e0 ; ->objc_msgSend$view
00023ffc: mov       x29, x29
00024000: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024004: mov       x21, x0
00024008: mov       x2, x20
0002400c: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
00024010: mov       x0, x21
00024014: bl        #0x85d1c ; ->_objc_release
00024018: mov       x0, x20
0002401c: bl        #0x85d1c ; ->_objc_release
00024020: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
00024024: mov       x29, x29
00024028: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0002402c: adrp      x8, #0xb2000
00024030: ldrsw     x9, [x8, #0x804]
00024034: ldr       x8, [x19, x9]
00024038: str       x0, [x19, x9]
0002403c: mov       x0, x8
00024040: bl        #0x85d1c ; ->_objc_release
00024044: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
00024048: mov       x29, x29
0002404c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024050: adrp      x8, #0xb2000
00024054: ldrsw     x9, [x8, #0x808]
00024058: ldr       x8, [x19, x9]
0002405c: str       x0, [x19, x9]
00024060: mov       x0, x8
00024064: bl        #0x85d1c ; ->_objc_release
00024068: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
0002406c: mov       x29, x29
00024070: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024074: adrp      x8, #0xb2000
00024078: ldrsw     x9, [x8, #0x80c]
0002407c: ldr       x8, [x19, x9]
00024080: str       x0, [x19, x9]
00024084: mov       x0, x8
00024088: bl        #0x85d1c ; ->_objc_release
0002408c: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
00024090: mov       x29, x29
00024094: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024098: adrp      x8, #0xb2000
0002409c: ldrsw     x9, [x8, #0x810] ; " "
000240a0: ldr       x8, [x19, x9]
000240a4: str       x0, [x19, x9]
000240a8: mov       x0, x8
000240ac: bl        #0x85d1c ; ->_objc_release
000240b0: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
000240b4: mov       x29, x29
000240b8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000240bc: adrp      x8, #0xb2000
000240c0: ldrsw     x9, [x8, #0x814] ; "("
000240c4: ldr       x8, [x19, x9]
000240c8: str       x0, [x19, x9]
000240cc: mov       x0, x8
000240d0: bl        #0x85d1c ; ->_objc_release
000240d4: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
000240d8: mov       x29, x29
000240dc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000240e0: adrp      x8, #0xb2000
000240e4: ldrsw     x9, [x8, #0x818] ; "0"
000240e8: ldr       x8, [x19, x9]
000240ec: str       x0, [x19, x9]
000240f0: mov       x0, x8
000240f4: bl        #0x85d1c ; ->_objc_release
000240f8: adrp      x8, #0xb2000
000240fc: ldr       x0, [x8, #0x6d8] ; GOT->_OBJC_CLASS_$_MKMapView
00024100: bl        #0x85c68 ; ->_objc_alloc
00024104: mov       x21, x0
00024108: mov       x0, x19
0002410c: bl        #0x893e0 ; ->objc_msgSend$view
00024110: mov       x29, x29
00024114: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024118: mov       x20, x0
0002411c: bl        #0x87080 ; ->objc_msgSend$bounds
00024120: mov       x0, x21
00024124: bl        #0x879c0 ; ->objc_msgSend$initWithFrame:
00024128: adrp      x8, #0xb2000
0002412c: ldrsw     x21, [x8, #0x81c] ; "8"
00024130: ldr       x8, [x19, x21]
00024134: str       x0, [x19, x21]
00024138: mov       x0, x8
0002413c: bl        #0x85d1c ; ->_objc_release
00024140: mov       x0, x20
00024144: bl        #0x85d1c ; ->_objc_release
00024148: ldr       x0, [x19, x21]
0002414c: mov       w2, #0x12
00024150: bl        #0x884e0 ; ->objc_msgSend$setAutoresizingMask:
00024154: ldr       x0, [x19, x21]
00024158: mov       x2, x19
0002415c: bl        #0x886e0 ; ->objc_msgSend$setDelegate:
00024160: ldr       x0, [x19, x21]
00024164: mov       w2, #1
00024168: bl        #0x88c60 ; ->objc_msgSend$setShowsUserLocation:
0002416c: mov       x0, x19
00024170: bl        #0x893e0 ; ->objc_msgSend$view
00024174: mov       x29, x29
00024178: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0002417c: mov       x20, x0
00024180: ldr       x2, [x19, x21]
00024184: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
00024188: mov       x0, x20
0002418c: bl        #0x85d1c ; ->_objc_release
00024190: mov       x0, #0
00024194: mov       w1, #0x6500
00024198: movk      w1, #0x1dcd, lsl #16
0002419c: bl        #0x85b84 ; ->_dispatch_time
000241a0: adrp      x8, #0xac000
000241a4: ldr       x8, [x8, #0xa38] ; "j"
000241a8: mov       w9, #-0x3e000000
000241ac: adrp      x10, #0x24000
000241b0: add       x10, x10, #0x328
000241b4: stp       x8, x9, [sp, #8]
000241b8: adrp      x8, #0xa0000
000241bc: add       x8, x8, #0x100
000241c0: stp       x10, x8, [sp, #0x18]
000241c4: str       x19, [sp, #0x28]
000241c8: adrp      x1, #0xac000
000241cc: ldr       x1, [x1, #0xa60] ; "o"
000241d0: add       x2, sp, #8
000241d4: bl        #0x85b54 ; ->_dispatch_after
000241d8: adrp      x8, #0xb2000
000241dc: ldr       x0, [x8, #0x568] ; GOT->_OBJC_CLASS_$_UITapGestureRecognizer
000241e0: bl        #0x85c68 ; ->_objc_alloc
000241e4: adrp      x8, #0xb1000
000241e8: ldr       x3, [x8, #0x288] ; "Vj	"
000241ec: mov       x2, x19
000241f0: bl        #0x87a80 ; ->objc_msgSend$initWithTarget:action:
000241f4: mov       x20, x0
000241f8: ldr       x0, [x19, x21]
000241fc: mov       x2, x20
00024200: bl        #0x86e40 ; ->objc_msgSend$addGestureRecognizer:
00024204: adrp      x23, #0xb2000
00024208: ldr       x0, [x23, #0x6e0] ; GOT->_OBJC_CLASS_$_UIBarButtonItem
0002420c: bl        #0x85c68 ; ->_objc_alloc
00024210: adrp      x8, #0xb1000
00024214: ldr       x5, [x8, #0x290]
00024218: adrp      x2, #0xa8000
0002421c: add       x2, x2, #0xcb8 ; GOT->___CFConstantStringClassReference
00024220: mov       x3, #0
00024224: mov       x4, x19
00024228: bl        #0x87aa0 ; ->objc_msgSend$initWithTitle:style:target:action:
0002422c: mov       x21, x0
00024230: mov       x0, x19
00024234: bl        #0x87ec0 ; ->objc_msgSend$navigationItem
00024238: mov       x29, x29
0002423c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024240: mov       x22, x0
00024244: mov       x2, x21
00024248: bl        #0x88860 ; ->objc_msgSend$setLeftBarButtonItem:
0002424c: mov       x0, x22
00024250: bl        #0x85d1c ; ->_objc_release
00024254: mov       x0, x21
00024258: bl        #0x85d1c ; ->_objc_release
0002425c: ldr       x0, [x23, #0x6e0] ; GOT->_OBJC_CLASS_$_UIBarButtonItem
00024260: bl        #0x85c68 ; ->_objc_alloc
00024264: adrp      x8, #0xb1000
00024268: ldr       x5, [x8, #0x298] ; "#j	"
0002426c: adrp      x2, #0xa8000
00024270: add       x2, x2, #0xc38 ; GOT->___CFConstantStringClassReference
00024274: mov       w3, #2
00024278: mov       x4, x19
0002427c: bl        #0x87aa0 ; ->objc_msgSend$initWithTitle:style:target:action:
00024280: mov       x21, x0
00024284: mov       x0, x19
00024288: bl        #0x87ec0 ; ->objc_msgSend$navigationItem
0002428c: mov       x29, x29
00024290: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024294: mov       x22, x0
00024298: mov       x2, x21
0002429c: bl        #0x88b20 ; ->objc_msgSend$setRightBarButtonItem:
000242a0: mov       x0, x22
000242a4: bl        #0x85d1c ; ->_objc_release
000242a8: mov       x0, x21
000242ac: bl        #0x85d1c ; ->_objc_release
000242b0: mov       x0, x19
000242b4: bl        #0x87d20 ; ->objc_msgSend$loadExistingCircles
000242b8: mov       x0, x20
000242bc: bl        #0x85d1c ; ->_objc_release
000242c0: ldp       x29, x30, [sp, #0x70]
000242c4: ldp       x20, x19, [sp, #0x60]
000242c8: ldp       x22, x21, [sp, #0x50]
000242cc: ldp       x24, x23, [sp, #0x40]
000242d0: add       sp, sp, #0x80
000242d4: ret       
000242d8: b         #0x242e0
000242dc: b         #0x242f8
000242e0: mov       x19, x0
000242e4: mov       x0, x22
000242e8: bl        #0x85d1c ; ->_objc_release
000242ec: b         #0x242fc
000242f0: b         #0x242f8
000242f4: b         #0x24314
000242f8: mov       x19, x0
000242fc: mov       x0, x21
00024300: bl        #0x85d1c ; ->_objc_release
00024304: b         #0x24318
00024308: b         #0x24314
0002430c: bl        #0x85a94 ; ->__Unwind_Resume
00024310: b         #0x24314
00024314: mov       x19, x0
00024318: mov       x0, x20
0002431c: bl        #0x85d1c ; ->_objc_release
00024320: mov       x0, x19
00024324: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x24430 size=0x58 -[CircleMapVC viewWillDisappear:] =====
00024430: sub       sp, sp, #0x20
00024434: stp       x29, x30, [sp, #0x10]
00024438: add       x29, sp, #0x10
0002443c: adrp      x8, #0xb2000
00024440: ldr       x8, [x8, #0x7a8]
00024444: stp       x0, x8, [sp]
00024448: adrp      x8, #0xb1000
0002444c: ldr       x1, [x8, #0x2a0]
00024450: mov       x0, sp
00024454: bl        #0x85d10 ; ->_objc_msgSendSuper2
00024458: mov       x0, #0
0002445c: mov       w1, #0xca00
00024460: movk      w1, #0x3b9a, lsl #16
00024464: bl        #0x85b84 ; ->_dispatch_time
00024468: adrp      x1, #0xac000
0002446c: ldr       x1, [x1, #0xa60] ; "o"
00024470: adrp      x2, #0xa1000
00024474: add       x2, x2, #0x6f0 ; GOT->__NSConcreteGlobalBlock
00024478: bl        #0x85b54 ; ->_dispatch_after
0002447c: ldp       x29, x30, [sp, #0x10]
00024480: add       sp, sp, #0x20
00024484: ret       

; ===== FUNCTION 0x244b0 size=0x228 -[CircleMapVC onTap:] =====
000244b0: sub       sp, sp, #0x70
000244b4: stp       d9, d8, [sp, #0x10]
000244b8: stp       x26, x25, [sp, #0x20]
000244bc: stp       x24, x23, [sp, #0x30]
000244c0: stp       x22, x21, [sp, #0x40]
000244c4: stp       x20, x19, [sp, #0x50]
000244c8: stp       x29, x30, [sp, #0x60]
000244cc: add       x29, sp, #0x60
000244d0: mov       x19, x2
000244d4: mov       x20, x0
000244d8: mov       x0, x2
000244dc: bl        #0x85d28 ; ->_objc_retain
000244e0: adrp      x8, #0xb2000
000244e4: ldrsw     x25, [x8, #0x804]
000244e8: ldr       x0, [x20, x25]
000244ec: bl        #0x873c0 ; ->objc_msgSend$count
000244f0: cmp       x0, #5
000244f4: b.lo      #0x24528
000244f8: mov       w8, #5
000244fc: str       x8, [sp]
00024500: adrp      x2, #0xa8000
00024504: add       x2, x2, #0xcd8 ; GOT->___CFConstantStringClassReference
00024508: bl        #0x86b20 ; ->[_OBJC_CLASS_$_NSString stringWithFormat:]
0002450c: mov       x29, x29
00024510: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024514: mov       x21, x0
00024518: mov       x0, x20
0002451c: mov       x2, x21
00024520: bl        #0x88f20 ; ->objc_msgSend$showHint:
00024524: b         #0x24638
00024528: adrp      x8, #0xb2000
0002452c: ldrsw     x24, [x8, #0x81c] ; "8"
00024530: ldr       x21, [x20, x24]
00024534: mov       x0, x19
00024538: mov       x2, x21
0002453c: bl        #0x87dc0 ; ->objc_msgSend$locationInView:
00024540: ldr       x2, [x20, x24]
00024544: mov       x0, x21
00024548: bl        #0x87360 ; ->objc_msgSend$convertPoint:toCoordinateFromView:
0002454c: mov       v8.16b, v0.16b
00024550: mov       v9.16b, v1.16b
00024554: mov       x0, x20
00024558: bl        #0x87180 ; ->objc_msgSend$circleType
0002455c: mov       x8, #0x4069000000000000
00024560: fmov      d2, x8
00024564: mov       v0.16b, v8.16b
00024568: mov       v1.16b, v9.16b
0002456c: bl        #0x860c0 ; ->[_OBJC_CLASS_$_MKCircle circleWithCenterCoordinate:radius:]
00024570: mov       x29, x29
00024574: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024578: mov       x21, x0
0002457c: ldr       x0, [x20, x24]
00024580: mov       x2, x21
00024584: bl        #0x86ea0 ; ->objc_msgSend$addOverlay:
00024588: adrp      x8, #0xb2000
0002458c: ldrsw     x8, [x8, #0x808]
00024590: ldr       x0, [x20, x8]
00024594: mov       x2, x21
00024598: bl        #0x86e60 ; ->objc_msgSend$addObject:
0002459c: bl        #0x86740
000245a0: mov       x22, x0
000245a4: mov       v0.16b, v8.16b
000245a8: mov       v1.16b, v9.16b
000245ac: bl        #0x885c0 ; ->objc_msgSend$setCenter:
000245b0: mov       x8, #0x4069000000000000
000245b4: fmov      d0, x8
000245b8: mov       x0, x22
000245bc: bl        #0x88ae0 ; ->objc_msgSend$setRadius:
000245c0: ldr       x0, [x20, x25]
000245c4: mov       x2, x22
000245c8: bl        #0x86e60 ; ->objc_msgSend$addObject:
000245cc: bl        #0x866e0
000245d0: mov       x23, x0
000245d4: mov       v0.16b, v8.16b
000245d8: mov       v1.16b, v9.16b
000245dc: bl        #0x88660 ; ->objc_msgSend$setCoordinate:
000245e0: ldr       x0, [x20, x25]
000245e4: bl        #0x873c0 ; ->objc_msgSend$count
000245e8: sub       x2, x0, #1
000245ec: mov       x0, x23
000245f0: bl        #0x88800 ; ->objc_msgSend$setIndex:
000245f4: ldr       x0, [x20, x24]
000245f8: mov       x2, x23
000245fc: bl        #0x86de0 ; ->objc_msgSend$addAnnotation:
00024600: adrp      x8, #0xb2000
00024604: ldrsw     x8, [x8, #0x80c]
00024608: ldr       x0, [x20, x8]
0002460c: mov       x2, x23
00024610: bl        #0x86e60 ; ->objc_msgSend$addObject:
00024614: mov       x0, x23
00024618: bl        #0x878e0 ; ->objc_msgSend$index
0002461c: mov       x2, x0
00024620: mov       x0, x20
00024624: bl        #0x86e00 ; ->objc_msgSend$addButtonsAtIndex:
00024628: mov       x0, x23
0002462c: bl        #0x85d1c ; ->_objc_release
00024630: mov       x0, x22
00024634: bl        #0x85d1c ; ->_objc_release
00024638: mov       x0, x21
0002463c: bl        #0x85d1c ; ->_objc_release
00024640: mov       x0, x19
00024644: ldp       x29, x30, [sp, #0x60]
00024648: ldp       x20, x19, [sp, #0x50]
0002464c: ldp       x22, x21, [sp, #0x40]
00024650: ldp       x24, x23, [sp, #0x30]
00024654: ldp       x26, x25, [sp, #0x20]
00024658: ldp       d9, d8, [sp, #0x10]
0002465c: add       sp, sp, #0x70
00024660: b         #0x85d1c ; ->_objc_release
00024664: mov       x20, x0
00024668: b         #0x246b8
0002466c: mov       x20, x0
00024670: b         #0x246c0
00024674: mov       x20, x0
00024678: b         #0x246c8
0002467c: mov       x20, x0
00024680: b         #0x246c8
00024684: mov       x20, x0
00024688: b         #0x246c0
0002468c: mov       x20, x0
00024690: b         #0x246c0
00024694: mov       x20, x0
00024698: b         #0x246c8
0002469c: mov       x20, x0
000246a0: b         #0x246b8
000246a4: mov       x20, x0
000246a8: b         #0x246c8
000246ac: mov       x20, x0
000246b0: mov       x0, x23
000246b4: bl        #0x85d1c ; ->_objc_release
000246b8: mov       x0, x22
000246bc: bl        #0x85d1c ; ->_objc_release
000246c0: mov       x0, x21
000246c4: bl        #0x85d1c ; ->_objc_release
000246c8: mov       x0, x19
000246cc: bl        #0x85d1c ; ->_objc_release
000246d0: mov       x0, x20
000246d4: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x246d8 size=0x414 -[CircleMapVC addButtonsAtIndex:] =====
000246d8: stp       x24, x23, [sp, #-0x40]!
000246dc: stp       x22, x21, [sp, #0x10]
000246e0: stp       x20, x19, [sp, #0x20]
000246e4: stp       x29, x30, [sp, #0x30]
000246e8: add       x29, sp, #0x30
000246ec: mov       x22, x2
000246f0: mov       x20, x0
000246f4: mov       w2, #1
000246f8: bl        #0x86080 ; ->[_OBJC_CLASS_$_UIButton buttonWithType:]
000246fc: mov       x29, x29
00024700: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024704: mov       x19, x0
00024708: adrp      x2, #0xa8000
0002470c: add       x2, x2, #0xcf8 ; @" +"
00024710: mov       x3, #0
00024714: bl        #0x88de0 ; ->objc_msgSend$setTitle:forState:
00024718: bl        #0x86cc0 ; ->[_OBJC_CLASS_$_UIColor whiteColor]
0002471c: mov       x29, x29
00024720: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024724: mov       x21, x0
00024728: mov       x0, x19
0002472c: mov       x2, x21
00024730: mov       x3, #0
00024734: bl        #0x88e00 ; ->objc_msgSend$setTitleColor:forState:
00024738: mov       x0, x21
0002473c: bl        #0x85d1c ; ->_objc_release
00024740: bl        #0x86be0 ; ->[_OBJC_CLASS_$_UIColor systemGreenColor]
00024744: mov       x29, x29
00024748: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0002474c: mov       x21, x0
00024750: mov       x0, x19
00024754: mov       x2, x21
00024758: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0002475c: mov       x0, x21
00024760: bl        #0x85d1c ; ->_objc_release
00024764: mov       x8, #0x4044000000000000
00024768: fmov      d2, x8
0002476c: mov       x8, #0x4042000000000000
00024770: fmov      d3, x8
00024774: fmov      d0, xzr
00024778: fmov      d1, xzr
0002477c: mov       x0, x19
00024780: bl        #0x88760 ; ->objc_msgSend$setFrame:
00024784: mov       x0, x19
00024788: bl        #0x87cc0 ; ->objc_msgSend$layer
0002478c: mov       x29, x29
00024790: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024794: mov       x21, x0
00024798: fmov      d0, #8.00000000
0002479c: bl        #0x88680 ; ->objc_msgSend$setCornerRadius:
000247a0: mov       x0, x21
000247a4: bl        #0x85d1c ; ->_objc_release
000247a8: mov       x0, x19
000247ac: mov       x2, x22
000247b0: bl        #0x88ca0 ; ->objc_msgSend$setTag:
000247b4: adrp      x8, #0xb1000
000247b8: ldr       x3, [x8, #0x2a8] ; "*U	"
000247bc: mov       x0, x19
000247c0: mov       x2, x20
000247c4: mov       w4, #0x40
000247c8: bl        #0x86ee0 ; ->objc_msgSend$addTarget:action:forControlEvents:
000247cc: mov       x0, x20
000247d0: bl        #0x893e0 ; ->objc_msgSend$view
000247d4: mov       x29, x29
000247d8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000247dc: mov       x21, x0
000247e0: mov       x2, x19
000247e4: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
000247e8: mov       x0, x21
000247ec: bl        #0x85d1c ; ->_objc_release
000247f0: adrp      x8, #0xb2000
000247f4: ldrsw     x8, [x8, #0x810] ; " "
000247f8: ldr       x0, [x20, x8]
000247fc: mov       x2, x19
00024800: bl        #0x86e60 ; ->objc_msgSend$addObject:
00024804: mov       w2, #1
00024808: bl        #0x86080 ; ->[_OBJC_CLASS_$_UIButton buttonWithType:]
0002480c: mov       x29, x29
00024810: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024814: mov       x21, x0
00024818: adrp      x2, #0xa7000
0002481c: add       x2, x2, #0x918 ; @" -"
00024820: mov       x3, #0
00024824: bl        #0x88de0 ; ->objc_msgSend$setTitle:forState:
00024828: bl        #0x86cc0 ; ->[_OBJC_CLASS_$_UIColor whiteColor]
0002482c: mov       x29, x29
00024830: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024834: mov       x23, x0
00024838: mov       x0, x21
0002483c: mov       x2, x23
00024840: mov       x3, #0
00024844: bl        #0x88e00 ; ->objc_msgSend$setTitleColor:forState:
00024848: mov       x0, x23
0002484c: bl        #0x85d1c ; ->_objc_release
00024850: bl        #0x86c40 ; ->[_OBJC_CLASS_$_UIColor systemRedColor]
00024854: mov       x29, x29
00024858: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0002485c: mov       x23, x0
00024860: mov       x0, x21
00024864: mov       x2, x23
00024868: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0002486c: mov       x0, x23
00024870: bl        #0x85d1c ; ->_objc_release
00024874: mov       x8, #0x4044000000000000
00024878: fmov      d2, x8
0002487c: mov       x8, #0x4042000000000000
00024880: fmov      d3, x8
00024884: fmov      d0, xzr
00024888: fmov      d1, xzr
0002488c: mov       x0, x21
00024890: bl        #0x88760 ; ->objc_msgSend$setFrame:
00024894: mov       x0, x21
00024898: bl        #0x87cc0 ; ->objc_msgSend$layer
0002489c: mov       x29, x29
000248a0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000248a4: mov       x23, x0
000248a8: fmov      d0, #8.00000000
000248ac: bl        #0x88680 ; ->objc_msgSend$setCornerRadius:
000248b0: mov       x0, x23
000248b4: bl        #0x85d1c ; ->_objc_release
000248b8: mov       x0, x21
000248bc: mov       x2, x22
000248c0: bl        #0x88ca0 ; ->objc_msgSend$setTag:
000248c4: adrp      x8, #0xb1000
000248c8: ldr       x3, [x8, #0x2b0] ; "}i	"
000248cc: mov       x0, x21
000248d0: mov       x2, x20
000248d4: mov       w4, #0x40
000248d8: bl        #0x86ee0 ; ->objc_msgSend$addTarget:action:forControlEvents:
000248dc: mov       x0, x20
000248e0: bl        #0x893e0 ; ->objc_msgSend$view
000248e4: mov       x29, x29
000248e8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000248ec: mov       x23, x0
000248f0: mov       x2, x21
000248f4: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
000248f8: mov       x0, x23
000248fc: bl        #0x85d1c ; ->_objc_release
00024900: adrp      x8, #0xb2000
00024904: ldrsw     x8, [x8, #0x814] ; "("
00024908: ldr       x0, [x20, x8]
0002490c: mov       x2, x21
00024910: bl        #0x86e60 ; ->objc_msgSend$addObject:
00024914: mov       w2, #1
00024918: bl        #0x86080 ; ->[_OBJC_CLASS_$_UIButton buttonWithType:]
0002491c: mov       x29, x29
00024920: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024924: mov       x23, x0
00024928: adrp      x2, #0xa8000
0002492c: add       x2, x2, #0xd18 ; GOT->___CFConstantStringClassReference
00024930: mov       x3, #0
00024934: bl        #0x88de0 ; ->objc_msgSend$setTitle:forState:
00024938: bl        #0x86cc0 ; ->[_OBJC_CLASS_$_UIColor whiteColor]
0002493c: mov       x29, x29
00024940: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024944: mov       x24, x0
00024948: mov       x0, x23
0002494c: mov       x2, x24
00024950: mov       x3, #0
00024954: bl        #0x88e00 ; ->objc_msgSend$setTitleColor:forState:
00024958: mov       x0, x24
0002495c: bl        #0x85d1c ; ->_objc_release
00024960: bl        #0x86460 ; ->[_OBJC_CLASS_$_UIColor darkGrayColor]
00024964: mov       x29, x29
00024968: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0002496c: mov       x24, x0
00024970: mov       x0, x23
00024974: mov       x2, x24
00024978: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0002497c: mov       x0, x24
00024980: bl        #0x85d1c ; ->_objc_release
00024984: mov       x8, #0x4044000000000000
00024988: fmov      d2, x8
0002498c: mov       x8, #0x4042000000000000
00024990: fmov      d3, x8
00024994: fmov      d0, xzr
00024998: fmov      d1, xzr
0002499c: mov       x0, x23
000249a0: bl        #0x88760 ; ->objc_msgSend$setFrame:
000249a4: mov       x0, x23
000249a8: bl        #0x87cc0 ; ->objc_msgSend$layer
000249ac: mov       x29, x29
000249b0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000249b4: mov       x24, x0
000249b8: fmov      d0, #8.00000000
000249bc: bl        #0x88680 ; ->objc_msgSend$setCornerRadius:
000249c0: mov       x0, x24
000249c4: bl        #0x85d1c ; ->_objc_release
000249c8: mov       x0, x23
000249cc: mov       x2, x22
000249d0: bl        #0x88ca0 ; ->objc_msgSend$setTag:
000249d4: adrp      x8, #0xb1000
000249d8: ldr       x3, [x8, #0x2b8]
000249dc: mov       x0, x23
000249e0: mov       x2, x20
000249e4: mov       w4, #0x40
000249e8: bl        #0x86ee0 ; ->objc_msgSend$addTarget:action:forControlEvents:
000249ec: mov       x0, x20
000249f0: bl        #0x893e0 ; ->objc_msgSend$view
000249f4: mov       x29, x29
000249f8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000249fc: mov       x22, x0
00024a00: mov       x2, x23
00024a04: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
00024a08: mov       x0, x22
00024a0c: bl        #0x85d1c ; ->_objc_release
00024a10: adrp      x8, #0xb2000
00024a14: ldrsw     x8, [x8, #0x818] ; "0"
00024a18: ldr       x0, [x20, x8]
00024a1c: mov       x2, x23
00024a20: bl        #0x86e60 ; ->objc_msgSend$addObject:
00024a24: mov       x0, x20
00024a28: bl        #0x89300 ; ->objc_msgSend$updateButtonFrames
00024a2c: mov       x0, x23
00024a30: bl        #0x85d1c ; ->_objc_release
00024a34: mov       x0, x21
00024a38: bl        #0x85d1c ; ->_objc_release
00024a3c: mov       x0, x19
00024a40: ldp       x29, x30, [sp, #0x30]
00024a44: ldp       x20, x19, [sp, #0x20]
00024a48: ldp       x22, x21, [sp, #0x10]
00024a4c: ldp       x24, x23, [sp], #0x40
00024a50: b         #0x85d1c ; ->_objc_release
00024a54: mov       x20, x0
00024a58: mov       x0, x22
00024a5c: b         #0x24a70
00024a60: b         #0x24a68
00024a64: b         #0x24a68
00024a68: mov       x20, x0
00024a6c: mov       x0, x24
00024a70: bl        #0x85d1c ; ->_objc_release
00024a74: b         #0x24acc
00024a78: mov       x20, x0
00024a7c: b         #0x24ad4
00024a80: b         #0x24ac8
00024a84: b         #0x24ac8
00024a88: b         #0x24ac8
00024a8c: b         #0x24ac8
00024a90: mov       x20, x0
00024a94: b         #0x24adc
00024a98: mov       x20, x0
00024a9c: b         #0x24ad4
00024aa0: mov       x20, x0
00024aa4: b         #0x24ad4
00024aa8: mov       x20, x0
00024aac: b         #0x24ad4
00024ab0: mov       x20, x0
00024ab4: b         #0x24ad4
00024ab8: mov       x20, x0
00024abc: b         #0x24ad4
00024ac0: mov       x20, x0
00024ac4: b         #0x24adc
00024ac8: mov       x20, x0
00024acc: mov       x0, x23
00024ad0: bl        #0x85d1c ; ->_objc_release
00024ad4: mov       x0, x21
00024ad8: bl        #0x85d1c ; ->_objc_release
00024adc: mov       x0, x19
00024ae0: bl        #0x85d1c ; ->_objc_release
00024ae4: mov       x0, x20
00024ae8: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x24aec size=0xc0 -[CircleMapVC onPlus:] =====
00024aec: stp       x22, x21, [sp, #-0x30]!
00024af0: stp       x20, x19, [sp, #0x10]
00024af4: stp       x29, x30, [sp, #0x20]
00024af8: add       x29, sp, #0x20
00024afc: mov       x19, x2
00024b00: mov       x20, x0
00024b04: mov       x0, x2
00024b08: bl        #0x85d28 ; ->_objc_retain
00024b0c: mov       x0, x19
00024b10: bl        #0x891e0 ; ->objc_msgSend$tag
00024b14: mov       x21, x0
00024b18: adrp      x8, #0xb2000
00024b1c: ldrsw     x22, [x8, #0x804]
00024b20: ldr       x0, [x20, x22]
00024b24: bl        #0x873c0 ; ->objc_msgSend$count
00024b28: cmp       x21, x0
00024b2c: b.hs      #0x24b74
00024b30: ldr       x0, [x20, x22]
00024b34: mov       x2, x21
00024b38: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024b3c: mov       x29, x29
00024b40: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024b44: mov       x22, x0
00024b48: bl        #0x880a0 ; ->objc_msgSend$radius
00024b4c: mov       x8, #0x4049000000000000
00024b50: fmov      d1, x8
00024b54: fadd      d0, d0, d1
00024b58: mov       x0, x22
00024b5c: bl        #0x88ae0 ; ->objc_msgSend$setRadius:
00024b60: mov       x0, x22
00024b64: bl        #0x85d1c ; ->_objc_release
00024b68: mov       x0, x20
00024b6c: mov       x2, x21
00024b70: bl        #0x88120 ; ->objc_msgSend$refreshCircleAtIndex:
00024b74: mov       x0, x19
00024b78: ldp       x29, x30, [sp, #0x20]
00024b7c: ldp       x20, x19, [sp, #0x10]
00024b80: ldp       x22, x21, [sp], #0x30
00024b84: b         #0x85d1c ; ->_objc_release
00024b88: mov       x20, x0
00024b8c: mov       x0, x22
00024b90: bl        #0x85d1c ; ->_objc_release
00024b94: b         #0x24b9c
00024b98: mov       x20, x0
00024b9c: mov       x0, x19
00024ba0: bl        #0x85d1c ; ->_objc_release
00024ba4: mov       x0, x20
00024ba8: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x24bac size=0x114 -[CircleMapVC onMinus:] =====
00024bac: stp       d9, d8, [sp, #-0x50]!
00024bb0: stp       x24, x23, [sp, #0x10]
00024bb4: stp       x22, x21, [sp, #0x20]
00024bb8: stp       x20, x19, [sp, #0x30]
00024bbc: stp       x29, x30, [sp, #0x40]
00024bc0: add       x29, sp, #0x40
00024bc4: mov       x19, x2
00024bc8: mov       x20, x0
00024bcc: mov       x0, x2
00024bd0: bl        #0x85d28 ; ->_objc_retain
00024bd4: mov       x0, x19
00024bd8: bl        #0x891e0 ; ->objc_msgSend$tag
00024bdc: mov       x21, x0
00024be0: adrp      x8, #0xb2000
00024be4: ldrsw     x23, [x8, #0x804]
00024be8: ldr       x0, [x20, x23]
00024bec: bl        #0x873c0 ; ->objc_msgSend$count
00024bf0: cmp       x21, x0
00024bf4: b.hs      #0x24c74
00024bf8: mov       x0, x20
00024bfc: bl        #0x87180 ; ->objc_msgSend$circleType
00024c00: ldr       x0, [x20, x23]
00024c04: mov       x2, x21
00024c08: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024c0c: mov       x29, x29
00024c10: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024c14: mov       x22, x0
00024c18: bl        #0x880a0 ; ->objc_msgSend$radius
00024c1c: mov       v8.16b, v0.16b
00024c20: mov       x0, x22
00024c24: bl        #0x85d1c ; ->_objc_release
00024c28: ldr       x0, [x20, x23]
00024c2c: mov       x2, x21
00024c30: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024c34: mov       x29, x29
00024c38: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024c3c: mov       x22, x0
00024c40: mov       x8, #-0x3fb7000000000000
00024c44: fmov      d0, x8
00024c48: fadd      d0, d8, d0
00024c4c: mov       x8, #0x4059000000000000
00024c50: fmov      d1, x8
00024c54: fcmp      d0, d1
00024c58: fcsel     d0, d0, d1, gt
00024c5c: bl        #0x88ae0 ; ->objc_msgSend$setRadius:
00024c60: mov       x0, x22
00024c64: bl        #0x85d1c ; ->_objc_release
00024c68: mov       x0, x20
00024c6c: mov       x2, x21
00024c70: bl        #0x88120 ; ->objc_msgSend$refreshCircleAtIndex:
00024c74: mov       x0, x19
00024c78: ldp       x29, x30, [sp, #0x40]
00024c7c: ldp       x20, x19, [sp, #0x30]
00024c80: ldp       x22, x21, [sp, #0x20]
00024c84: ldp       x24, x23, [sp, #0x10]
00024c88: ldp       d9, d8, [sp], #0x50
00024c8c: b         #0x85d1c ; ->_objc_release
00024c90: b         #0x24c94
00024c94: mov       x20, x0
00024c98: mov       x0, x22
00024c9c: bl        #0x85d1c ; ->_objc_release
00024ca0: b         #0x24cb0
00024ca4: b         #0x24cac
00024ca8: b         #0x24cac
00024cac: mov       x20, x0
00024cb0: mov       x0, x19
00024cb4: bl        #0x85d1c ; ->_objc_release
00024cb8: mov       x0, x20
00024cbc: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x24cc0 size=0x2cc -[CircleMapVC onDeleteCircle:] =====
00024cc0: stp       x26, x25, [sp, #-0x50]!
00024cc4: stp       x24, x23, [sp, #0x10]
00024cc8: stp       x22, x21, [sp, #0x20]
00024ccc: stp       x20, x19, [sp, #0x30]
00024cd0: stp       x29, x30, [sp, #0x40]
00024cd4: add       x29, sp, #0x40
00024cd8: mov       x19, x2
00024cdc: mov       x20, x0
00024ce0: mov       x0, x2
00024ce4: bl        #0x85d28 ; ->_objc_retain
00024ce8: mov       x0, x19
00024cec: bl        #0x891e0 ; ->objc_msgSend$tag
00024cf0: mov       x21, x0
00024cf4: adrp      x8, #0xb2000
00024cf8: ldrsw     x25, [x8, #0x804]
00024cfc: ldr       x0, [x20, x25]
00024d00: bl        #0x873c0 ; ->objc_msgSend$count
00024d04: cmp       x21, x0
00024d08: b.hs      #0x24f28
00024d0c: adrp      x8, #0xb2000
00024d10: ldrsw     x24, [x8, #0x81c] ; "8"
00024d14: ldr       x23, [x20, x24]
00024d18: adrp      x8, #0xb2000
00024d1c: ldrsw     x26, [x8, #0x808]
00024d20: ldr       x0, [x20, x26]
00024d24: mov       x2, x21
00024d28: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024d2c: mov       x29, x29
00024d30: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024d34: mov       x22, x0
00024d38: mov       x0, x23
00024d3c: mov       x2, x22
00024d40: bl        #0x882a0 ; ->objc_msgSend$removeOverlay:
00024d44: mov       x0, x22
00024d48: bl        #0x85d1c ; ->_objc_release
00024d4c: ldr       x23, [x20, x24]
00024d50: adrp      x8, #0xb2000
00024d54: ldrsw     x24, [x8, #0x80c]
00024d58: ldr       x0, [x20, x24]
00024d5c: mov       x2, x21
00024d60: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024d64: mov       x29, x29
00024d68: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024d6c: mov       x22, x0
00024d70: mov       x0, x23
00024d74: mov       x2, x22
00024d78: bl        #0x881a0 ; ->objc_msgSend$removeAnnotation:
00024d7c: mov       x0, x22
00024d80: bl        #0x85d1c ; ->_objc_release
00024d84: ldr       x0, [x20, x26]
00024d88: mov       x2, x21
00024d8c: bl        #0x88240 ; ->objc_msgSend$removeObjectAtIndex:
00024d90: ldr       x0, [x20, x25]
00024d94: mov       x2, x21
00024d98: bl        #0x88240 ; ->objc_msgSend$removeObjectAtIndex:
00024d9c: ldr       x0, [x20, x24]
00024da0: mov       x2, x21
00024da4: bl        #0x88240 ; ->objc_msgSend$removeObjectAtIndex:
00024da8: adrp      x8, #0xb2000
00024dac: ldrsw     x23, [x8, #0x810] ; " "
00024db0: ldr       x0, [x20, x23]
00024db4: mov       x2, x21
00024db8: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024dbc: mov       x29, x29
00024dc0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024dc4: mov       x22, x0
00024dc8: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
00024dcc: mov       x0, x22
00024dd0: bl        #0x85d1c ; ->_objc_release
00024dd4: adrp      x8, #0xb2000
00024dd8: ldrsw     x25, [x8, #0x814] ; "("
00024ddc: ldr       x0, [x20, x25]
00024de0: mov       x2, x21
00024de4: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024de8: mov       x29, x29
00024dec: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024df0: mov       x22, x0
00024df4: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
00024df8: mov       x0, x22
00024dfc: bl        #0x85d1c ; ->_objc_release
00024e00: adrp      x8, #0xb2000
00024e04: ldrsw     x26, [x8, #0x818] ; "0"
00024e08: ldr       x0, [x20, x26]
00024e0c: mov       x2, x21
00024e10: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024e14: mov       x29, x29
00024e18: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024e1c: mov       x22, x0
00024e20: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
00024e24: mov       x0, x22
00024e28: bl        #0x85d1c ; ->_objc_release
00024e2c: ldr       x0, [x20, x23]
00024e30: mov       x2, x21
00024e34: bl        #0x88240 ; ->objc_msgSend$removeObjectAtIndex:
00024e38: ldr       x0, [x20, x25]
00024e3c: mov       x2, x21
00024e40: bl        #0x88240 ; ->objc_msgSend$removeObjectAtIndex:
00024e44: ldr       x0, [x20, x26]
00024e48: mov       x2, x21
00024e4c: bl        #0x88240 ; ->objc_msgSend$removeObjectAtIndex:
00024e50: ldr       x0, [x20, x23]
00024e54: bl        #0x873c0 ; ->objc_msgSend$count
00024e58: cmp       x21, x0
00024e5c: b.hs      #0x24f10
00024e60: ldr       x0, [x20, x23]
00024e64: mov       x2, x21
00024e68: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024e6c: mov       x29, x29
00024e70: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024e74: mov       x22, x0
00024e78: mov       x2, x21
00024e7c: bl        #0x88ca0 ; ->objc_msgSend$setTag:
00024e80: mov       x0, x22
00024e84: bl        #0x85d1c ; ->_objc_release
00024e88: ldr       x0, [x20, x25]
00024e8c: mov       x2, x21
00024e90: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024e94: mov       x29, x29
00024e98: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024e9c: mov       x22, x0
00024ea0: mov       x2, x21
00024ea4: bl        #0x88ca0 ; ->objc_msgSend$setTag:
00024ea8: mov       x0, x22
00024eac: bl        #0x85d1c ; ->_objc_release
00024eb0: ldr       x0, [x20, x26]
00024eb4: mov       x2, x21
00024eb8: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024ebc: mov       x29, x29
00024ec0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024ec4: mov       x22, x0
00024ec8: mov       x2, x21
00024ecc: bl        #0x88ca0 ; ->objc_msgSend$setTag:
00024ed0: mov       x0, x22
00024ed4: bl        #0x85d1c ; ->_objc_release
00024ed8: ldr       x0, [x20, x24]
00024edc: mov       x2, x21
00024ee0: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024ee4: mov       x29, x29
00024ee8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024eec: mov       x22, x0
00024ef0: mov       x2, x21
00024ef4: bl        #0x88800 ; ->objc_msgSend$setIndex:
00024ef8: mov       x0, x22
00024efc: bl        #0x85d1c ; ->_objc_release
00024f00: and       x8, x21, #1
00024f04: orr       x9, x21, #1
00024f08: add       x21, x8, x9
00024f0c: b         #0x24e50
00024f10: mov       x0, x20
00024f14: bl        #0x89300 ; ->objc_msgSend$updateButtonFrames
00024f18: adrp      x2, #0xa8000
00024f1c: add       x2, x2, #0xd38 ; GOT->___CFConstantStringClassReference
00024f20: mov       x0, x20
00024f24: bl        #0x88f20 ; ->objc_msgSend$showHint:
00024f28: mov       x0, x19
00024f2c: ldp       x29, x30, [sp, #0x40]
00024f30: ldp       x20, x19, [sp, #0x30]
00024f34: ldp       x22, x21, [sp, #0x20]
00024f38: ldp       x24, x23, [sp, #0x10]
00024f3c: ldp       x26, x25, [sp], #0x50
00024f40: b         #0x85d1c ; ->_objc_release
00024f44: b         #0x24f68
00024f48: b         #0x24f68
00024f4c: b         #0x24f68
00024f50: b         #0x24f68
00024f54: b         #0x24f68
00024f58: b         #0x24f78
00024f5c: b         #0x24f68
00024f60: b         #0x24f68
00024f64: b         #0x24f68
00024f68: mov       x20, x0
00024f6c: mov       x0, x22
00024f70: bl        #0x85d1c ; ->_objc_release
00024f74: b         #0x24f7c
00024f78: mov       x20, x0
00024f7c: mov       x0, x19
00024f80: bl        #0x85d1c ; ->_objc_release
00024f84: mov       x0, x20
00024f88: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x24f8c size=0x170 -[CircleMapVC refreshCircleAtIndex:] =====
00024f8c: stp       d9, d8, [sp, #-0x60]!
00024f90: stp       x26, x25, [sp, #0x10]
00024f94: stp       x24, x23, [sp, #0x20]
00024f98: stp       x22, x21, [sp, #0x30]
00024f9c: stp       x20, x19, [sp, #0x40]
00024fa0: stp       x29, x30, [sp, #0x50]
00024fa4: add       x29, sp, #0x50
00024fa8: mov       x20, x2
00024fac: mov       x21, x0
00024fb0: adrp      x8, #0xb2000
00024fb4: ldrsw     x24, [x8, #0x81c] ; "8"
00024fb8: ldr       x22, [x0, x24]
00024fbc: adrp      x8, #0xb2000
00024fc0: ldrsw     x25, [x8, #0x808]
00024fc4: ldr       x0, [x0, x25]
00024fc8: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00024fcc: mov       x29, x29
00024fd0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00024fd4: mov       x19, x0
00024fd8: mov       x0, x22
00024fdc: mov       x2, x19
00024fe0: bl        #0x882a0 ; ->objc_msgSend$removeOverlay:
00024fe4: mov       x0, x19
00024fe8: bl        #0x85d1c ; ->_objc_release
00024fec: adrp      x8, #0xb2000
00024ff0: ldrsw     x22, [x8, #0x804]
00024ff4: ldr       x0, [x21, x22]
00024ff8: mov       x2, x20
00024ffc: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00025000: mov       x29, x29
00025004: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025008: mov       x19, x0
0002500c: bl        #0x87120 ; ->objc_msgSend$center
00025010: mov       v8.16b, v0.16b
00025014: mov       v9.16b, v1.16b
00025018: ldr       x0, [x21, x22]
0002501c: mov       x2, x20
00025020: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00025024: mov       x29, x29
00025028: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0002502c: mov       x22, x0
00025030: bl        #0x880a0 ; ->objc_msgSend$radius
00025034: mov       v2.16b, v0.16b
00025038: mov       v0.16b, v8.16b
0002503c: mov       v1.16b, v9.16b
00025040: bl        #0x860c0 ; ->[_OBJC_CLASS_$_MKCircle circleWithCenterCoordinate:radius:]
00025044: mov       x29, x29
00025048: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0002504c: mov       x23, x0
00025050: ldr       x0, [x21, x25]
00025054: mov       x2, x23
00025058: mov       x3, x20
0002505c: bl        #0x88a00 ; ->objc_msgSend$setObject:atIndexedSubscript:
00025060: mov       x0, x23
00025064: bl        #0x85d1c ; ->_objc_release
00025068: mov       x0, x22
0002506c: bl        #0x85d1c ; ->_objc_release
00025070: mov       x0, x19
00025074: bl        #0x85d1c ; ->_objc_release
00025078: ldr       x22, [x21, x24]
0002507c: ldr       x0, [x21, x25]
00025080: mov       x2, x20
00025084: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00025088: mov       x29, x29
0002508c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025090: mov       x19, x0
00025094: mov       x0, x22
00025098: mov       x2, x19
0002509c: bl        #0x86ea0 ; ->objc_msgSend$addOverlay:
000250a0: mov       x0, x19
000250a4: ldp       x29, x30, [sp, #0x50]
000250a8: ldp       x20, x19, [sp, #0x40]
000250ac: ldp       x22, x21, [sp, #0x30]
000250b0: ldp       x24, x23, [sp, #0x20]
000250b4: ldp       x26, x25, [sp, #0x10]
000250b8: ldp       d9, d8, [sp], #0x60
000250bc: b         #0x85d1c ; ->_objc_release
000250c0: b         #0x250e8
000250c4: mov       x20, x0
000250c8: mov       x0, x23
000250cc: bl        #0x85d1c ; ->_objc_release
000250d0: b         #0x250dc
000250d4: b         #0x250e8
000250d8: mov       x20, x0
000250dc: mov       x0, x22
000250e0: bl        #0x85d1c ; ->_objc_release
000250e4: b         #0x250ec
000250e8: mov       x20, x0
000250ec: mov       x0, x19
000250f0: bl        #0x85d1c ; ->_objc_release
000250f4: mov       x0, x20
000250f8: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x250fc size=0x200 -[CircleMapVC updateButtonFrames] =====
000250fc: stp       d15, d14, [sp, #-0xa0]!
00025100: stp       d13, d12, [sp, #0x10]
00025104: stp       d11, d10, [sp, #0x20]
00025108: stp       d9, d8, [sp, #0x30]
0002510c: stp       x28, x27, [sp, #0x40]
00025110: stp       x26, x25, [sp, #0x50]
00025114: stp       x24, x23, [sp, #0x60]
00025118: stp       x22, x21, [sp, #0x70]
0002511c: stp       x20, x19, [sp, #0x80]
00025120: stp       x29, x30, [sp, #0x90]
00025124: add       x29, sp, #0x90
00025128: mov       x19, x0
0002512c: adrp      x8, #0xb2000
00025130: ldrsw     x24, [x8, #0x80c]
00025134: ldr       x0, [x0, x24]
00025138: bl        #0x873c0 ; ->objc_msgSend$count
0002513c: cbz       x0, #0x252a0
00025140: mov       x20, #0
00025144: adrp      x8, #0xb2000
00025148: ldrsw     x25, [x8, #0x810] ; " "
0002514c: adrp      x26, #0xb2000
00025150: mov       x8, #0x800000000000
00025154: movk      x8, #0x4046, lsl #48
00025158: fmov      d12, x8
0002515c: fmov      d13, #-20.00000000
00025160: mov       x8, #0x800000000000
00025164: movk      x8, #0xc046, lsl #48
00025168: fmov      d14, x8
0002516c: adrp      x27, #0xb2000
00025170: adrp      x28, #0xb2000
00025174: ldr       x0, [x19, x25]
00025178: bl        #0x873c0 ; ->objc_msgSend$count
0002517c: cmp       x20, x0
00025180: b.hs      #0x252a0
00025184: ldrsw     x8, [x26, #0x81c] ; "8"
00025188: ldr       x22, [x19, x8]
0002518c: ldr       x0, [x19, x24]
00025190: mov       x2, x20
00025194: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00025198: mov       x29, x29
0002519c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000251a0: mov       x21, x0
000251a4: bl        #0x87380 ; ->objc_msgSend$coordinate
000251a8: mov       v8.16b, v0.16b
000251ac: mov       v9.16b, v1.16b
000251b0: mov       x0, x19
000251b4: bl        #0x893e0 ; ->objc_msgSend$view
000251b8: mov       x29, x29
000251bc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000251c0: mov       x23, x0
000251c4: mov       x0, x22
000251c8: mov       v0.16b, v8.16b
000251cc: mov       v1.16b, v9.16b
000251d0: mov       x2, x23
000251d4: bl        #0x87340 ; ->objc_msgSend$convertCoordinate:toPointToView:
000251d8: mov       v8.16b, v0.16b
000251dc: mov       v9.16b, v1.16b
000251e0: mov       x0, x23
000251e4: bl        #0x85d1c ; ->_objc_release
000251e8: mov       x0, x21
000251ec: bl        #0x85d1c ; ->_objc_release
000251f0: fadd      d11, d8, d12
000251f4: fadd      d10, d9, d13
000251f8: ldr       x0, [x19, x25]
000251fc: mov       x2, x20
00025200: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00025204: mov       x29, x29
00025208: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0002520c: mov       x21, x0
00025210: mov       v0.16b, v11.16b
00025214: mov       v1.16b, v10.16b
00025218: bl        #0x885c0 ; ->objc_msgSend$setCenter:
0002521c: mov       x0, x21
00025220: bl        #0x85d1c ; ->_objc_release
00025224: fadd      d11, d8, d14
00025228: ldrsw     x8, [x27, #0x814] ; "("
0002522c: ldr       x0, [x19, x8]
00025230: mov       x2, x20
00025234: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00025238: mov       x29, x29
0002523c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025240: mov       x21, x0
00025244: mov       v0.16b, v11.16b
00025248: mov       v1.16b, v10.16b
0002524c: bl        #0x885c0 ; ->objc_msgSend$setCenter:
00025250: mov       x0, x21
00025254: bl        #0x85d1c ; ->_objc_release
00025258: fadd      d9, d9, d14
0002525c: ldrsw     x8, [x28, #0x818] ; "0"
00025260: ldr       x0, [x19, x8]
00025264: mov       x2, x20
00025268: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
0002526c: mov       x29, x29
00025270: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025274: mov       x21, x0
00025278: mov       v0.16b, v8.16b
0002527c: mov       v1.16b, v9.16b
00025280: bl        #0x885c0 ; ->objc_msgSend$setCenter:
00025284: mov       x0, x21
00025288: bl        #0x85d1c ; ->_objc_release
0002528c: add       x20, x20, #1
00025290: ldr       x0, [x19, x24]
00025294: bl        #0x873c0 ; ->objc_msgSend$count
00025298: cmp       x20, x0
0002529c: b.lo      #0x25174
000252a0: ldp       x29, x30, [sp, #0x90]
000252a4: ldp       x20, x19, [sp, #0x80]
000252a8: ldp       x22, x21, [sp, #0x70]
000252ac: ldp       x24, x23, [sp, #0x60]
000252b0: ldp       x26, x25, [sp, #0x50]
000252b4: ldp       x28, x27, [sp, #0x40]
000252b8: ldp       d9, d8, [sp, #0x30]
000252bc: ldp       d11, d10, [sp, #0x20]
000252c0: ldp       d13, d12, [sp, #0x10]
000252c4: ldp       d15, d14, [sp], #0xa0
000252c8: ret       
000252cc: b         #0x252e8
000252d0: mov       x19, x0
000252d4: mov       x0, x23
000252d8: bl        #0x85d1c ; ->_objc_release
000252dc: b         #0x252ec
000252e0: b         #0x252e8
000252e4: b         #0x252e8
000252e8: mov       x19, x0
000252ec: mov       x0, x21
000252f0: bl        #0x85d1c ; ->_objc_release
000252f4: mov       x0, x19
000252f8: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x252fc size=0x4 -[CircleMapVC mapView:regionDidChangeAnimated:] =====
000252fc: b         #0x89300 ; ->objc_msgSend$updateButtonFrames

; ===== FUNCTION 0x25300 size=0x114 -[CircleMapVC mapView:viewForAnnotation:] =====
00025300: stp       x22, x21, [sp, #-0x30]!
00025304: stp       x20, x19, [sp, #0x10]
00025308: stp       x29, x30, [sp, #0x20]
0002530c: add       x29, sp, #0x20
00025310: mov       x20, x3
00025314: mov       x19, x2
00025318: mov       x0, x2
0002531c: bl        #0x85d28 ; ->_objc_retain
00025320: mov       x0, x20
00025324: bl        #0x85d28 ; ->_objc_retain
00025328: bl        #0x86100
0002532c: mov       x2, x0
00025330: mov       x0, x20
00025334: bl        #0x87bc0 ; ->objc_msgSend$isKindOfClass:
00025338: cbz       w0, #0x253a8
0002533c: adrp      x2, #0xa8000
00025340: add       x2, x2, #0xd58 ; @" pin"
00025344: mov       x0, x19
00025348: bl        #0x87520 ; ->objc_msgSend$dequeueReusableAnnotationViewWithIdentifier:
0002534c: mov       x29, x29
00025350: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025354: mov       x21, x0
00025358: cbnz      x0, #0x25380
0002535c: adrp      x8, #0xb2000
00025360: ldr       x0, [x8, #0x700] ; GOT->_OBJC_CLASS_$_MKPinAnnotationView
00025364: bl        #0x85c68 ; ->_objc_alloc
00025368: mov       x21, #0
0002536c: adrp      x3, #0xa8000
00025370: add       x3, x3, #0xd58 ; @" pin"
00025374: mov       x2, x20
00025378: bl        #0x87900 ; ->objc_msgSend$initWithAnnotation:reuseIdentifier:
0002537c: mov       x21, x0
00025380: bl        #0x86880 ; ->[_OBJC_CLASS_$_UIColor redColor]
00025384: mov       x29, x29
00025388: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0002538c: mov       x22, x0
00025390: mov       x0, x21
00025394: mov       x2, x22
00025398: bl        #0x88aa0 ; ->objc_msgSend$setPinTintColor:
0002539c: mov       x0, x22
000253a0: bl        #0x85d1c ; ->_objc_release
000253a4: b         #0x253ac
000253a8: mov       x21, #0
000253ac: mov       x0, x20
000253b0: bl        #0x85d1c ; ->_objc_release
000253b4: mov       x0, x19
000253b8: bl        #0x85d1c ; ->_objc_release
000253bc: mov       x0, x21
000253c0: ldp       x29, x30, [sp, #0x20]
000253c4: ldp       x20, x19, [sp, #0x10]
000253c8: ldp       x22, x21, [sp], #0x30
000253cc: b         #0x85ca4 ; ->_objc_autoreleaseReturnValue
000253d0: mov       x1, x22
000253d4: mov       x22, x0
000253d8: mov       x0, x1
000253dc: bl        #0x85d1c ; ->_objc_release
000253e0: b         #0x253ec
000253e4: b         #0x253f8
000253e8: mov       x22, x0
000253ec: mov       x0, x21
000253f0: bl        #0x85d1c ; ->_objc_release
000253f4: b         #0x253fc
000253f8: mov       x22, x0
000253fc: mov       x0, x20
00025400: bl        #0x85d1c ; ->_objc_release
00025404: mov       x0, x19
00025408: bl        #0x85d1c ; ->_objc_release
0002540c: mov       x0, x22
00025410: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x25414 size=0x134 -[CircleMapVC mapView:rendererForOverlay:] =====
00025414: stp       x22, x21, [sp, #-0x30]!
00025418: stp       x20, x19, [sp, #0x10]
0002541c: stp       x29, x30, [sp, #0x20]
00025420: add       x29, sp, #0x20
00025424: mov       x19, x3
00025428: mov       x0, x3
0002542c: bl        #0x85d28 ; ->_objc_retain
00025430: bl        #0x86180 ; ->[_OBJC_CLASS_$_MKCircle class]
00025434: mov       x2, x0
00025438: mov       x0, x19
0002543c: bl        #0x87bc0 ; ->objc_msgSend$isKindOfClass:
00025440: cbz       w0, #0x254d8
00025444: adrp      x8, #0xb2000
00025448: ldr       x0, [x8, #0x708] ; GOT->_OBJC_CLASS_$_MKCircleRenderer
0002544c: bl        #0x85c68 ; ->_objc_alloc
00025450: mov       x2, x19
00025454: bl        #0x87940 ; ->objc_msgSend$initWithCircle:
00025458: mov       x20, x0
0002545c: bl        #0x86b80 ; ->[_OBJC_CLASS_$_UIColor systemBlueColor]
00025460: mov       x29, x29
00025464: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025468: mov       x22, x0
0002546c: mov       x8, #0x3333333333333333
00025470: movk      x8, #0x3fc3, lsl #48
00025474: fmov      d0, x8
00025478: bl        #0x87220 ; ->objc_msgSend$colorWithAlphaComponent:
0002547c: mov       x29, x29
00025480: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025484: mov       x21, x0
00025488: mov       x0, x20
0002548c: mov       x2, x21
00025490: bl        #0x88720 ; ->objc_msgSend$setFillColor:
00025494: mov       x0, x21
00025498: bl        #0x85d1c ; ->_objc_release
0002549c: mov       x0, x22
000254a0: bl        #0x85d1c ; ->_objc_release
000254a4: bl        #0x86b80 ; ->[_OBJC_CLASS_$_UIColor systemBlueColor]
000254a8: mov       x29, x29
000254ac: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000254b0: mov       x22, x0
000254b4: mov       x0, x20
000254b8: mov       x2, x22
000254bc: bl        #0x88c80 ; ->objc_msgSend$setStrokeColor:
000254c0: mov       x0, x22
000254c4: bl        #0x85d1c ; ->_objc_release
000254c8: fmov      d0, #1.50000000
000254cc: mov       x0, x20
000254d0: bl        #0x888e0 ; ->objc_msgSend$setLineWidth:
000254d4: b         #0x254dc
000254d8: mov       x20, #0
000254dc: mov       x0, x19
000254e0: bl        #0x85d1c ; ->_objc_release
000254e4: mov       x0, x20
000254e8: ldp       x29, x30, [sp, #0x20]
000254ec: ldp       x20, x19, [sp, #0x10]
000254f0: ldp       x22, x21, [sp], #0x30
000254f4: b         #0x85ca4 ; ->_objc_autoreleaseReturnValue
000254f8: b         #0x25510
000254fc: mov       x1, x21
00025500: mov       x21, x0
00025504: mov       x0, x1
00025508: bl        #0x85d1c ; ->_objc_release
0002550c: b         #0x25514
00025510: mov       x21, x0
00025514: mov       x0, x22
00025518: bl        #0x85d1c ; ->_objc_release
0002551c: b         #0x25528
00025520: b         #0x25534
00025524: mov       x21, x0
00025528: mov       x0, x20
0002552c: bl        #0x85d1c ; ->_objc_release
00025530: b         #0x25538
00025534: mov       x21, x0
00025538: mov       x0, x19
0002553c: bl        #0x85d1c ; ->_objc_release
00025540: mov       x0, x21
00025544: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x25548 size=0x2d4 -[CircleMapVC onClear] =====
00025548: stp       x28, x27, [sp, #-0x60]!
0002554c: stp       x26, x25, [sp, #0x10]
00025550: stp       x24, x23, [sp, #0x20]
00025554: stp       x22, x21, [sp, #0x30]
00025558: stp       x20, x19, [sp, #0x40]
0002555c: stp       x29, x30, [sp, #0x50]
00025560: add       x29, sp, #0x50
00025564: sub       sp, sp, #0x250
00025568: mov       x19, x0
0002556c: adrp      x8, #0xac000
00025570: ldr       x8, [x8, #0xa58] ; "n"
00025574: ldr       x8, [x8]
00025578: stur      x8, [x29, #-0x58]
0002557c: adrp      x8, #0xb2000
00025580: ldrsw     x20, [x8, #0x81c] ; "8"
00025584: ldr       x0, [x0, x20]
00025588: adrp      x8, #0xb2000
0002558c: ldrsw     x21, [x8, #0x808]
00025590: ldr       x2, [x19, x21]
00025594: bl        #0x882c0 ; ->objc_msgSend$removeOverlays:
00025598: ldr       x0, [x19, x20]
0002559c: adrp      x8, #0xb2000
000255a0: ldrsw     x20, [x8, #0x80c]
000255a4: ldr       x2, [x19, x20]
000255a8: bl        #0x881c0 ; ->objc_msgSend$removeAnnotations:
000255ac: ldr       x0, [x19, x21]
000255b0: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
000255b4: adrp      x8, #0xb2000
000255b8: ldrsw     x8, [x8, #0x804]
000255bc: ldr       x0, [x19, x8]
000255c0: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
000255c4: ldr       x0, [x19, x20]
000255c8: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
000255cc: movi      v0.16b, #0
000255d0: stp       q0, q0, [sp, #0xa0]
000255d4: stp       q0, q0, [sp, #0x80]
000255d8: adrp      x8, #0xb2000
000255dc: ldrsw     x22, [x8, #0x810] ; " "
000255e0: ldr       x20, [x19, x22]
000255e4: mov       x0, x20
000255e8: bl        #0x85d28 ; ->_objc_retain
000255ec: add       x2, sp, #0x80
000255f0: sub       x3, x29, #0xd8
000255f4: mov       w4, #0x10
000255f8: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
000255fc: mov       x21, x0
00025600: cbz       x0, #0x2565c
00025604: ldr       x8, [sp, #0x90]
00025608: ldr       x23, [x8]
0002560c: mov       x24, #0
00025610: ldr       x8, [sp, #0x90]
00025614: ldr       x8, [x8]
00025618: cmp       x8, x23
0002561c: b.eq      #0x25628
00025620: mov       x0, x20
00025624: bl        #0x85cc8 ; ->_objc_enumerationMutation
00025628: ldr       x8, [sp, #0x88]
0002562c: ldr       x0, [x8, x24, lsl #3]
00025630: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
00025634: add       x24, x24, #1
00025638: cmp       x21, x24
0002563c: b.ne      #0x25610
00025640: add       x2, sp, #0x80
00025644: sub       x3, x29, #0xd8
00025648: mov       x0, x20
0002564c: mov       w4, #0x10
00025650: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00025654: mov       x21, x0
00025658: cbnz      x0, #0x2560c
0002565c: mov       x0, x20
00025660: bl        #0x85d1c ; ->_objc_release
00025664: movi      v0.16b, #0
00025668: stp       q0, q0, [sp, #0x60]
0002566c: stp       q0, q0, [sp, #0x40]
00025670: adrp      x8, #0xb2000
00025674: ldrsw     x23, [x8, #0x814] ; "("
00025678: ldr       x20, [x19, x23]
0002567c: mov       x0, x20
00025680: bl        #0x85d28 ; ->_objc_retain
00025684: add       x2, sp, #0x40
00025688: add       x3, sp, #0x148
0002568c: mov       w4, #0x10
00025690: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00025694: mov       x21, x0
00025698: cbz       x0, #0x256f4
0002569c: ldr       x8, [sp, #0x50]
000256a0: ldr       x24, [x8]
000256a4: mov       x25, #0
000256a8: ldr       x8, [sp, #0x50]
000256ac: ldr       x8, [x8]
000256b0: cmp       x8, x24
000256b4: b.eq      #0x256c0
000256b8: mov       x0, x20
000256bc: bl        #0x85cc8 ; ->_objc_enumerationMutation
000256c0: ldr       x8, [sp, #0x48]
000256c4: ldr       x0, [x8, x25, lsl #3]
000256c8: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
000256cc: add       x25, x25, #1
000256d0: cmp       x21, x25
000256d4: b.ne      #0x256a8
000256d8: add       x2, sp, #0x40
000256dc: add       x3, sp, #0x148
000256e0: mov       x0, x20
000256e4: mov       w4, #0x10
000256e8: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
000256ec: mov       x21, x0
000256f0: cbnz      x0, #0x256a4
000256f4: mov       x0, x20
000256f8: bl        #0x85d1c ; ->_objc_release
000256fc: movi      v0.16b, #0
00025700: stp       q0, q0, [sp, #0x20]
00025704: stp       q0, q0, [sp]
00025708: adrp      x8, #0xb2000
0002570c: ldrsw     x24, [x8, #0x818] ; "0"
00025710: ldr       x20, [x19, x24]
00025714: mov       x0, x20
00025718: bl        #0x85d28 ; ->_objc_retain
0002571c: mov       x2, sp
00025720: add       x3, sp, #0xc8
00025724: mov       w4, #0x10
00025728: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
0002572c: mov       x21, x0
00025730: cbz       x0, #0x2578c
00025734: ldr       x8, [sp, #0x10]
00025738: ldr       x25, [x8]
0002573c: mov       x26, #0
00025740: ldr       x8, [sp, #0x10]
00025744: ldr       x8, [x8]
00025748: cmp       x8, x25
0002574c: b.eq      #0x25758
00025750: mov       x0, x20
00025754: bl        #0x85cc8 ; ->_objc_enumerationMutation
00025758: ldr       x8, [sp, #8]
0002575c: ldr       x0, [x8, x26, lsl #3]
00025760: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
00025764: add       x26, x26, #1
00025768: cmp       x21, x26
0002576c: b.ne      #0x25740
00025770: mov       x2, sp
00025774: add       x3, sp, #0xc8
00025778: mov       x0, x20
0002577c: mov       w4, #0x10
00025780: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00025784: mov       x21, x0
00025788: cbnz      x0, #0x2573c
0002578c: mov       x0, x20
00025790: bl        #0x85d1c ; ->_objc_release
00025794: ldr       x0, [x19, x22]
00025798: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
0002579c: ldr       x0, [x19, x23]
000257a0: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
000257a4: ldr       x0, [x19, x24]
000257a8: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
000257ac: ldur      x8, [x29, #-0x58]
000257b0: adrp      x9, #0xac000
000257b4: ldr       x9, [x9, #0xa58] ; "n"
000257b8: ldr       x9, [x9]
000257bc: cmp       x9, x8
000257c0: b.ne      #0x257e4
000257c4: add       sp, sp, #0x250
000257c8: ldp       x29, x30, [sp, #0x50]
000257cc: ldp       x20, x19, [sp, #0x40]
000257d0: ldp       x22, x21, [sp, #0x30]
000257d4: ldp       x24, x23, [sp, #0x20]
000257d8: ldp       x26, x25, [sp, #0x10]
000257dc: ldp       x28, x27, [sp], #0x60
000257e0: ret       
000257e4: bl        #0x85aac ; ->___stack_chk_fail
000257e8: b         #0x25808
000257ec: b         #0x25808
000257f0: b         #0x25808
000257f4: b         #0x25808
000257f8: b         #0x25808
000257fc: b         #0x25808
00025800: b         #0x25808
00025804: b         #0x25808
00025808: mov       x19, x0
0002580c: mov       x0, x20
00025810: bl        #0x85d1c ; ->_objc_release
00025814: mov       x0, x19
00025818: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x2581c size=0x82c -[CircleMapVC onSave] =====
0002581c: sub       sp, sp, #0x1a0
00025820: stp       x28, x27, [sp, #0x140]
00025824: stp       x26, x25, [sp, #0x150]
00025828: stp       x24, x23, [sp, #0x160]
0002582c: stp       x22, x21, [sp, #0x170]
00025830: stp       x20, x19, [sp, #0x180]
00025834: stp       x29, x30, [sp, #0x190]
00025838: add       x29, sp, #0x190
0002583c: mov       x19, x0
00025840: adrp      x8, #0xac000
00025844: ldr       x8, [x8, #0xa58] ; "n"
00025848: ldr       x8, [x8]
0002584c: stur      x8, [x29, #-0x60]
00025850: bl        #0x87180 ; ->objc_msgSend$circleType
00025854: adrp      x8, #0xb2000
00025858: ldrsw     x8, [x8, #0x804]
0002585c: str       x19, [sp]
00025860: ldr       x19, [x19, x8]
00025864: cmp       x0, #1
00025868: str       x19, [sp, #0x10]
0002586c: mov       x0, x19
00025870: b.ne      #0x25aac
00025874: bl        #0x85d28 ; ->_objc_retain
00025878: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
0002587c: mov       x29, x29
00025880: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025884: str       x0, [sp, #8]
00025888: movi      v0.16b, #0
0002588c: stp       q0, q0, [sp, #0x60]
00025890: stp       q0, q0, [sp, #0x40]
00025894: mov       x0, x19
00025898: bl        #0x85d28 ; ->_objc_retain
0002589c: add       x2, sp, #0x40
000258a0: add       x3, sp, #0xb0
000258a4: mov       w4, #0x10
000258a8: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
000258ac: mov       x22, x0
000258b0: cbz       x0, #0x25a40
000258b4: ldr       x8, [sp, #0x50]
000258b8: ldr       x19, [x8]
000258bc: adrp      x21, #0xa8000
000258c0: add       x21, x21, #0xa78 ; @" radius"
000258c4: mov       x20, #0
000258c8: ldr       x8, [sp, #0x50]
000258cc: ldr       x8, [x8]
000258d0: cmp       x8, x19
000258d4: b.eq      #0x258e0
000258d8: ldr       x0, [sp, #0x10]
000258dc: bl        #0x85cc8 ; ->_objc_enumerationMutation
000258e0: ldr       x8, [sp, #0x48]
000258e4: ldr       x25, [x8, x20, lsl #3]
000258e8: adrp      x8, #0x2d2000
000258ec: ldr       x8, [x8, #0x840]
000258f0: cmn       x8, #1
000258f4: b.ne      #0x259f4
000258f8: adrp      x8, #0x2d2000
000258fc: ldr       x27, [x8, #0x838]
00025900: mov       x0, x27
00025904: bl        #0x85d28 ; ->_objc_retain
00025908: str       x27, [sp, #0x80]
0002590c: mov       x0, x25
00025910: bl        #0x87120 ; ->objc_msgSend$center
00025914: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
00025918: mov       x29, x29
0002591c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025920: mov       x28, x0
00025924: str       x0, [sp, #0x98]
00025928: adrp      x8, #0x2d2000
0002592c: ldr       x8, [x8, #0x860]
00025930: cmn       x8, #1
00025934: b.ne      #0x25a0c
00025938: adrp      x8, #0x2d2000
0002593c: ldr       x23, [x8, #0x858]
00025940: mov       x0, x23
00025944: bl        #0x85d28 ; ->_objc_retain
00025948: str       x23, [sp, #0x88]
0002594c: mov       x0, x25
00025950: bl        #0x87120 ; ->objc_msgSend$center
00025954: mov       v0.16b, v1.16b
00025958: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
0002595c: mov       x29, x29
00025960: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025964: mov       x24, x0
00025968: str       x0, [sp, #0xa0]
0002596c: str       x21, [sp, #0x90]
00025970: mov       x0, x25
00025974: bl        #0x880a0 ; ->objc_msgSend$radius
00025978: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
0002597c: mov       x29, x29
00025980: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025984: mov       x25, x0
00025988: str       x0, [sp, #0xa8]
0002598c: add       x2, sp, #0x98
00025990: add       x3, sp, #0x80
00025994: mov       w4, #3
00025998: bl        #0x865c0 ; ->[_OBJC_CLASS_$_NSDictionary dictionaryWithObjects:forKeys:count:]
0002599c: mov       x29, x29
000259a0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000259a4: mov       x26, x0
000259a8: ldr       x0, [sp, #8]
000259ac: mov       x2, x26
000259b0: bl        #0x86e60 ; ->objc_msgSend$addObject:
000259b4: mov       x0, x26
000259b8: bl        #0x85d1c ; ->_objc_release
000259bc: mov       x0, x25
000259c0: bl        #0x85d1c ; ->_objc_release
000259c4: mov       x0, x24
000259c8: bl        #0x85d1c ; ->_objc_release
000259cc: mov       x0, x23
000259d0: bl        #0x85d1c ; ->_objc_release
000259d4: mov       x0, x28
000259d8: bl        #0x85d1c ; ->_objc_release
000259dc: mov       x0, x27
000259e0: bl        #0x85d1c ; ->_objc_release
000259e4: add       x20, x20, #1
000259e8: cmp       x22, x20
000259ec: b.ne      #0x258c8
000259f0: b         #0x25a24
000259f4: adrp      x0, #0x2d2000
000259f8: add       x0, x0, #0x840
000259fc: adrp      x1, #0xa3000
00025a00: add       x1, x1, #0x590 ; GOT->__NSConcreteGlobalBlock
00025a04: bl        #0x85b78 ; ->_dispatch_once
00025a08: b         #0x258f8
00025a0c: adrp      x0, #0x2d2000
00025a10: add       x0, x0, #0x860
00025a14: adrp      x1, #0xa3000
00025a18: add       x1, x1, #0x5d0 ; GOT->__NSConcreteGlobalBlock
00025a1c: bl        #0x85b78 ; ->_dispatch_once
00025a20: b         #0x25938
00025a24: add       x2, sp, #0x40
00025a28: add       x3, sp, #0xb0
00025a2c: ldr       x0, [sp, #0x10]
00025a30: mov       w4, #0x10
00025a34: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00025a38: mov       x22, x0
00025a3c: cbnz      x0, #0x258c4
00025a40: ldr       x0, [sp, #0x10]
00025a44: bl        #0x85d1c ; ->_objc_release
00025a48: adrp      x19, #0x2d0000
00025a4c: ldr       x0, [x19, #0x508]
00025a50: cbnz      x0, #0x25a5c
00025a54: bl        #0x27a98
00025a58: ldr       x0, [x19, #0x508]
00025a5c: adrp      x20, #0x2d0000
00025a60: ldr       x21, [x20, #0xf38]
00025a64: bl        #0x873c0 ; ->objc_msgSend$count
00025a68: cmp       x21, x0
00025a6c: b.hs      #0x25ce4
00025a70: ldr       x0, [x19, #0x508]
00025a74: ldr       x2, [x20, #0xf38]
00025a78: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00025a7c: mov       x29, x29
00025a80: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025a84: mov       x22, x0
00025a88: adrp      x2, #0xa9000
00025a8c: add       x2, x2, #0xd98 ; @" config"
00025a90: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00025a94: mov       x29, x29
00025a98: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025a9c: mov       x23, x0
00025aa0: mov       x0, x22
00025aa4: bl        #0x85d1c ; ->_objc_release
00025aa8: b         #0x25ce8
00025aac: bl        #0x85d28 ; ->_objc_retain
00025ab0: bl        #0x85fc0 ; ->[_OBJC_CLASS_$_NSMutableArray array]
00025ab4: mov       x29, x29
00025ab8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025abc: str       x0, [sp, #8]
00025ac0: movi      v0.16b, #0
00025ac4: stp       q0, q0, [sp, #0x60]
00025ac8: stp       q0, q0, [sp, #0x40]
00025acc: mov       x0, x19
00025ad0: bl        #0x85d28 ; ->_objc_retain
00025ad4: add       x2, sp, #0x40
00025ad8: add       x3, sp, #0xb0
00025adc: mov       w4, #0x10
00025ae0: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00025ae4: mov       x22, x0
00025ae8: cbz       x0, #0x25c78
00025aec: ldr       x8, [sp, #0x50]
00025af0: ldr       x19, [x8]
00025af4: adrp      x21, #0xa8000
00025af8: add       x21, x21, #0xa78 ; @" radius"
00025afc: mov       x20, #0
00025b00: ldr       x8, [sp, #0x50]
00025b04: ldr       x8, [x8]
00025b08: cmp       x8, x19
00025b0c: b.eq      #0x25b18
00025b10: ldr       x0, [sp, #0x10]
00025b14: bl        #0x85cc8 ; ->_objc_enumerationMutation
00025b18: ldr       x8, [sp, #0x48]
00025b1c: ldr       x25, [x8, x20, lsl #3]
00025b20: adrp      x8, #0x2d2000
00025b24: ldr       x8, [x8, #0x8b0]
00025b28: cmn       x8, #1
00025b2c: b.ne      #0x25c2c
00025b30: adrp      x8, #0x2d2000
00025b34: ldr       x27, [x8, #0x8a8]
00025b38: mov       x0, x27
00025b3c: bl        #0x85d28 ; ->_objc_retain
00025b40: str       x27, [sp, #0x80]
00025b44: mov       x0, x25
00025b48: bl        #0x87120 ; ->objc_msgSend$center
00025b4c: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
00025b50: mov       x29, x29
00025b54: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025b58: mov       x28, x0
00025b5c: str       x0, [sp, #0x98]
00025b60: adrp      x8, #0x2d2000
00025b64: ldr       x8, [x8, #0x8d0]
00025b68: cmn       x8, #1
00025b6c: b.ne      #0x25c44
00025b70: adrp      x8, #0x2d2000
00025b74: ldr       x23, [x8, #0x8c8]
00025b78: mov       x0, x23
00025b7c: bl        #0x85d28 ; ->_objc_retain
00025b80: str       x23, [sp, #0x88]
00025b84: mov       x0, x25
00025b88: bl        #0x87120 ; ->objc_msgSend$center
00025b8c: mov       v0.16b, v1.16b
00025b90: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
00025b94: mov       x29, x29
00025b98: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025b9c: mov       x24, x0
00025ba0: str       x0, [sp, #0xa0]
00025ba4: str       x21, [sp, #0x90]
00025ba8: mov       x0, x25
00025bac: bl        #0x880a0 ; ->objc_msgSend$radius
00025bb0: bl        #0x867a0 ; ->[_OBJC_CLASS_$_NSNumber numberWithDouble:]
00025bb4: mov       x29, x29
00025bb8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025bbc: mov       x25, x0
00025bc0: str       x0, [sp, #0xa8]
00025bc4: add       x2, sp, #0x98
00025bc8: add       x3, sp, #0x80
00025bcc: mov       w4, #3
00025bd0: bl        #0x865c0 ; ->[_OBJC_CLASS_$_NSDictionary dictionaryWithObjects:forKeys:count:]
00025bd4: mov       x29, x29
00025bd8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025bdc: mov       x26, x0
00025be0: ldr       x0, [sp, #8]
00025be4: mov       x2, x26
00025be8: bl        #0x86e60 ; ->objc_msgSend$addObject:
00025bec: mov       x0, x26
00025bf0: bl        #0x85d1c ; ->_objc_release
00025bf4: mov       x0, x25
00025bf8: bl        #0x85d1c ; ->_objc_release
00025bfc: mov       x0, x24
00025c00: bl        #0x85d1c ; ->_objc_release
00025c04: mov       x0, x23
00025c08: bl        #0x85d1c ; ->_objc_release
00025c0c: mov       x0, x28
00025c10: bl        #0x85d1c ; ->_objc_release
00025c14: mov       x0, x27
00025c18: bl        #0x85d1c ; ->_objc_release
00025c1c: add       x20, x20, #1
00025c20: cmp       x22, x20
00025c24: b.ne      #0x25b00
00025c28: b         #0x25c5c
00025c2c: adrp      x0, #0x2d2000
00025c30: add       x0, x0, #0x8b0
00025c34: adrp      x1, #0xa3000
00025c38: add       x1, x1, #0x650 ; GOT->__NSConcreteGlobalBlock
00025c3c: bl        #0x85b78 ; ->_dispatch_once
00025c40: b         #0x25b30
00025c44: adrp      x0, #0x2d2000
00025c48: add       x0, x0, #0x8d0
00025c4c: adrp      x1, #0xa3000
00025c50: add       x1, x1, #0x690 ; GOT->__NSConcreteGlobalBlock
00025c54: bl        #0x85b78 ; ->_dispatch_once
00025c58: b         #0x25b70
00025c5c: add       x2, sp, #0x40
00025c60: add       x3, sp, #0xb0
00025c64: ldr       x0, [sp, #0x10]
00025c68: mov       w4, #0x10
00025c6c: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00025c70: mov       x22, x0
00025c74: cbnz      x0, #0x25afc
00025c78: ldr       x0, [sp, #0x10]
00025c7c: bl        #0x85d1c ; ->_objc_release
00025c80: adrp      x19, #0x2d0000
00025c84: ldr       x0, [x19, #0x508]
00025c88: cbnz      x0, #0x25c94
00025c8c: bl        #0x27a98
00025c90: ldr       x0, [x19, #0x508]
00025c94: adrp      x20, #0x2d0000
00025c98: ldr       x21, [x20, #0xf38]
00025c9c: bl        #0x873c0 ; ->objc_msgSend$count
00025ca0: cmp       x21, x0
00025ca4: b.hs      #0x25d08
00025ca8: ldr       x0, [x19, #0x508]
00025cac: ldr       x2, [x20, #0xf38]
00025cb0: bl        #0x87f00 ; ->objc_msgSend$objectAtIndexedSubscript:
00025cb4: mov       x29, x29
00025cb8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025cbc: mov       x22, x0
00025cc0: adrp      x2, #0xa9000
00025cc4: add       x2, x2, #0xd98 ; @" config"
00025cc8: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00025ccc: mov       x29, x29
00025cd0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025cd4: mov       x23, x0
00025cd8: mov       x0, x22
00025cdc: bl        #0x85d1c ; ->_objc_release
00025ce0: b         #0x25d0c
00025ce4: mov       x23, #0
00025ce8: mov       x0, x23
00025cec: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
00025cf0: mov       x24, x0
00025cf4: cbz       x0, #0x25d2c
00025cf8: mov       x0, x24
00025cfc: bl        #0x85d28 ; ->_objc_retain
00025d00: mov       x22, x24
00025d04: b         #0x25d3c
00025d08: mov       x23, #0
00025d0c: mov       x0, x23
00025d10: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
00025d14: mov       x24, x0
00025d18: cbz       x0, #0x25d9c
00025d1c: mov       x0, x24
00025d20: bl        #0x85d28 ; ->_objc_retain
00025d24: mov       x22, x24
00025d28: b         #0x25dac
00025d2c: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
00025d30: mov       x29, x29
00025d34: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025d38: mov       x22, x0
00025d3c: mov       x0, x24
00025d40: bl        #0x85d1c ; ->_objc_release
00025d44: mov       x0, x23
00025d48: bl        #0x85d1c ; ->_objc_release
00025d4c: adrp      x8, #0x2d2000
00025d50: ldr       x8, [x8, #0x880]
00025d54: cmn       x8, #1
00025d58: b.ne      #0x25f10
00025d5c: adrp      x8, #0x2d2000
00025d60: ldr       x3, [x8, #0x878]
00025d64: mov       x0, x22
00025d68: ldr       x2, [sp, #8]
00025d6c: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00025d70: mov       x0, x22
00025d74: bl        #0x1474c
00025d78: ldr       x0, [sp, #0x10]
00025d7c: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
00025d80: adrp      x9, #0x2d0000
00025d84: ldr       x8, [x9, #0x518]
00025d88: str       x0, [x9, #0x518]
00025d8c: mov       x0, x8
00025d90: bl        #0x85d1c ; ->_objc_release
00025d94: bl        #0x1e6f0
00025d98: b         #0x25e08
00025d9c: bl        #0x86580 ; ->[_OBJC_CLASS_$_NSMutableDictionary dictionary]
00025da0: mov       x29, x29
00025da4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00025da8: mov       x22, x0
00025dac: mov       x0, x24
00025db0: bl        #0x85d1c ; ->_objc_release
00025db4: mov       x0, x23
00025db8: bl        #0x85d1c ; ->_objc_release
00025dbc: adrp      x8, #0x2d2000
00025dc0: ldr       x8, [x8, #0x8f0]
00025dc4: cmn       x8, #1
00025dc8: b.ne      #0x25f28
00025dcc: adrp      x8, #0x2d2000
00025dd0: ldr       x3, [x8, #0x8e8]
00025dd4: mov       x0, x22
00025dd8: ldr       x2, [sp, #8]
00025ddc: bl        #0x88a40 ; ->objc_msgSend$setObject:forKeyedSubscript:
00025de0: mov       x0, x22
00025de4: bl        #0x1474c
00025de8: ldr       x0, [sp, #0x10]
00025dec: bl        #0x87e80 ; ->objc_msgSend$mutableCopy
00025df0: adrp      x9, #0x2d0000
00025df4: ldr       x8, [x9, #0x510]
00025df8: str       x0, [x9, #0x510]
00025dfc: mov       x0, x8
00025e00: bl        #0x85d1c ; ->_objc_release
00025e04: bl        #0x1e6f0
00025e08: mov       x0, x22
00025e0c: bl        #0x85d1c ; ->_objc_release
00025e10: ldr       x0, [sp, #8]
00025e14: bl        #0x85d1c ; ->_objc_release
00025e18: ldr       x0, [sp, #0x10]
00025e1c: bl        #0x85d1c ; ->_objc_release
00025e20: adrp      x19, #0x2d0000
00025e24: add       x19, x19, #0x710
00025e28: mov       x0, x19
00025e2c: bl        #0x85dc4 ; ->_os_unfair_lock_lock
00025e30: adrp      x8, #0x2d0000
00025e34: ldr       x0, [x8, #0x560]
00025e38: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
00025e3c: mov       x0, x19
00025e40: bl        #0x85dd0 ; ->_os_unfair_lock_unlock
00025e44: adrp      x19, #0x2d0000
00025e48: add       x19, x19, #0x714
00025e4c: mov       x0, x19
00025e50: bl        #0x85dc4 ; ->_os_unfair_lock_lock
00025e54: adrp      x8, #0x2d0000
00025e58: ldr       x0, [x8, #0x570]
00025e5c: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
00025e60: mov       x0, x19
00025e64: bl        #0x85dd0 ; ->_os_unfair_lock_unlock
00025e68: adrp      x19, #0x2d0000
00025e6c: add       x19, x19, #0x718
00025e70: mov       x0, x19
00025e74: bl        #0x85dc4 ; ->_os_unfair_lock_lock
00025e78: adrp      x8, #0x2d0000
00025e7c: ldr       x0, [x8, #0x568]
00025e80: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
00025e84: mov       x0, x19
00025e88: bl        #0x85dd0 ; ->_os_unfair_lock_unlock
00025e8c: adrp      x0, #0xac000
00025e90: ldr       x0, [x0, #0xa60] ; "o"
00025e94: adrp      x1, #0xa1000
00025e98: add       x1, x1, #0x710 ; GOT->__NSConcreteGlobalBlock
00025e9c: bl        #0x85b60 ; ->_dispatch_async
00025ea0: adrp      x8, #0xac000
00025ea4: ldr       x8, [x8, #0xa38] ; "j"
00025ea8: mov       w9, #-0x3e000000
00025eac: adrp      x10, #0x26000
00025eb0: add       x10, x10, #0xd8
00025eb4: stp       x8, x9, [sp, #0x18]
00025eb8: adrp      x8, #0xa0000
00025ebc: add       x8, x8, #0x100
00025ec0: stp       x10, x8, [sp, #0x28]
00025ec4: ldr       x0, [sp]
00025ec8: str       x0, [sp, #0x38]
00025ecc: add       x3, sp, #0x18
00025ed0: mov       w2, #1
00025ed4: bl        #0x87620 ; ->objc_msgSend$dismissViewControllerAnimated:completion:
00025ed8: ldur      x8, [x29, #-0x60]
00025edc: adrp      x9, #0xac000
00025ee0: ldr       x9, [x9, #0xa58] ; "n"
00025ee4: ldr       x9, [x9]
00025ee8: cmp       x9, x8
00025eec: b.ne      #0x25f40
00025ef0: ldp       x29, x30, [sp, #0x190]
00025ef4: ldp       x20, x19, [sp, #0x180]
00025ef8: ldp       x22, x21, [sp, #0x170]
00025efc: ldp       x24, x23, [sp, #0x160]
00025f00: ldp       x26, x25, [sp, #0x150]
00025f04: ldp       x28, x27, [sp, #0x140]
00025f08: add       sp, sp, #0x1a0
00025f0c: ret       
00025f10: adrp      x0, #0x2d2000
00025f14: add       x0, x0, #0x880
00025f18: adrp      x1, #0xa3000
00025f1c: add       x1, x1, #0x610 ; GOT->__NSConcreteGlobalBlock
00025f20: bl        #0x85b78 ; ->_dispatch_once
00025f24: b         #0x25d5c
00025f28: adrp      x0, #0x2d2000
00025f2c: add       x0, x0, #0x8f0
00025f30: adrp      x1, #0xa3000
00025f34: add       x1, x1, #0x6d0 ; GOT->__NSConcreteGlobalBlock
00025f38: bl        #0x85b78 ; ->_dispatch_once
00025f3c: b         #0x25dcc
00025f40: bl        #0x85aac ; ->___stack_chk_fail
00025f44: b         #0x25f60
00025f48: b         #0x25f60
00025f4c: b         #0x25f98
00025f50: b         #0x25f98
00025f54: b         #0x25f98
00025f58: b         #0x25f98
00025f5c: b         #0x25f60
00025f60: mov       x20, x0
00025f64: mov       x0, x23
00025f68: b         #0x2602c
00025f6c: b         #0x25fb0
00025f70: b         #0x25fb0
00025f74: b         #0x25f78
00025f78: mov       x20, x0
00025f7c: b         #0x26038
00025f80: mov       x20, x0
00025f84: b         #0x26030
00025f88: mov       x20, x0
00025f8c: b         #0x26030
00025f90: bl        #0x85a94 ; ->__Unwind_Resume
00025f94: b         #0x25f98
00025f98: mov       x20, x0
00025f9c: mov       x0, x22
00025fa0: b         #0x2602c
00025fa4: b         #0x25fb0
00025fa8: b         #0x25fb0
00025fac: b         #0x25fb0
00025fb0: mov       x20, x0
00025fb4: b         #0x26028
00025fb8: mov       x20, x0
00025fbc: b         #0x25fd8
00025fc0: mov       x20, x0
00025fc4: b         #0x25fd8
00025fc8: b         #0x25fcc
00025fcc: mov       x20, x0
00025fd0: mov       x0, x26
00025fd4: bl        #0x85d1c ; ->_objc_release
00025fd8: mov       x0, x25
00025fdc: bl        #0x85d1c ; ->_objc_release
00025fe0: b         #0x25fec
00025fe4: b         #0x25fe8
00025fe8: mov       x20, x0
00025fec: mov       x0, x24
00025ff0: bl        #0x85d1c ; ->_objc_release
00025ff4: b         #0x26010
00025ff8: mov       x20, x0
00025ffc: b         #0x26020
00026000: mov       x20, x0
00026004: b         #0x26020
00026008: b         #0x2600c
0002600c: mov       x20, x0
00026010: mov       x0, x23
00026014: bl        #0x85d1c ; ->_objc_release
00026018: mov       x0, x28
0002601c: bl        #0x85d1c ; ->_objc_release
00026020: mov       x0, x27
00026024: bl        #0x85d1c ; ->_objc_release
00026028: ldr       x0, [sp, #0x10]
0002602c: bl        #0x85d1c ; ->_objc_release
00026030: ldr       x0, [sp, #8]
00026034: bl        #0x85d1c ; ->_objc_release
00026038: ldr       x0, [sp, #0x10]
0002603c: bl        #0x85d1c ; ->_objc_release
00026040: mov       x0, x20
00026044: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x26118 size=0x520 -[CircleMapVC loadExistingCircles] =====
00026118: stp       d9, d8, [sp, #-0x70]!
0002611c: stp       x28, x27, [sp, #0x10]
00026120: stp       x26, x25, [sp, #0x20]
00026124: stp       x24, x23, [sp, #0x30]
00026128: stp       x22, x21, [sp, #0x40]
0002612c: stp       x20, x19, [sp, #0x50]
00026130: stp       x29, x30, [sp, #0x60]
00026134: add       x29, sp, #0x60
00026138: sub       sp, sp, #0x330
0002613c: mov       x20, x0
00026140: adrp      x8, #0xac000
00026144: ldr       x8, [x8, #0xa58] ; "n"
00026148: ldr       x8, [x8]
0002614c: stur      x8, [x29, #-0x70]
00026150: adrp      x8, #0xb2000
00026154: ldrsw     x26, [x8, #0x81c] ; "8"
00026158: ldr       x0, [x0, x26]
0002615c: adrp      x8, #0xb2000
00026160: ldrsw     x19, [x8, #0x808]
00026164: ldr       x2, [x20, x19]
00026168: bl        #0x882c0 ; ->objc_msgSend$removeOverlays:
0002616c: ldr       x0, [x20, x26]
00026170: adrp      x8, #0xb2000
00026174: ldrsw     x21, [x8, #0x80c]
00026178: ldr       x2, [x20, x21]
0002617c: bl        #0x881c0 ; ->objc_msgSend$removeAnnotations:
00026180: str       x19, [sp, #0x18]
00026184: ldr       x0, [x20, x19]
00026188: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
0002618c: adrp      x8, #0xb2000
00026190: ldrsw     x27, [x8, #0x804]
00026194: ldr       x0, [x20, x27]
00026198: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
0002619c: str       x21, [sp, #0x10]
000261a0: ldr       x0, [x20, x21]
000261a4: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
000261a8: movi      v0.16b, #0
000261ac: stp       q0, q0, [sp, #0x100]
000261b0: stp       q0, q0, [sp, #0xe0]
000261b4: adrp      x8, #0xb2000
000261b8: ldrsw     x22, [x8, #0x810] ; " "
000261bc: ldr       x0, [x20, x22]
000261c0: bl        #0x85d28 ; ->_objc_retain
000261c4: add       x2, sp, #0xe0
000261c8: sub       x3, x29, #0xf0
000261cc: mov       x24, x0
000261d0: mov       w4, #0x10
000261d4: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
000261d8: mov       x21, x0
000261dc: cbz       x0, #0x26238
000261e0: ldr       x8, [sp, #0xf0]
000261e4: ldr       x19, [x8]
000261e8: mov       x23, #0
000261ec: ldr       x8, [sp, #0xf0]
000261f0: ldr       x8, [x8]
000261f4: cmp       x8, x19
000261f8: b.eq      #0x26204
000261fc: mov       x0, x24
00026200: bl        #0x85cc8 ; ->_objc_enumerationMutation
00026204: ldr       x8, [sp, #0xe8]
00026208: ldr       x0, [x8, x23, lsl #3]
0002620c: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
00026210: add       x23, x23, #1
00026214: cmp       x21, x23
00026218: b.ne      #0x261ec
0002621c: add       x2, sp, #0xe0
00026220: sub       x3, x29, #0xf0
00026224: mov       x0, x24
00026228: mov       w4, #0x10
0002622c: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00026230: mov       x21, x0
00026234: cbnz      x0, #0x261e8
00026238: mov       x0, x24
0002623c: bl        #0x85d1c ; ->_objc_release
00026240: movi      v0.16b, #0
00026244: stp       q0, q0, [sp, #0xc0]
00026248: stp       q0, q0, [sp, #0xa0]
0002624c: adrp      x8, #0xb2000
00026250: ldrsw     x19, [x8, #0x814] ; "("
00026254: ldr       x0, [x20, x19]
00026258: bl        #0x85d28 ; ->_objc_retain
0002625c: add       x2, sp, #0xa0
00026260: add       x3, sp, #0x220
00026264: mov       x25, x0
00026268: mov       w4, #0x10
0002626c: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00026270: mov       x21, x0
00026274: cbz       x0, #0x262d0
00026278: ldr       x8, [sp, #0xb0]
0002627c: ldr       x23, [x8]
00026280: mov       x24, #0
00026284: ldr       x8, [sp, #0xb0]
00026288: ldr       x8, [x8]
0002628c: cmp       x8, x23
00026290: b.eq      #0x2629c
00026294: mov       x0, x25
00026298: bl        #0x85cc8 ; ->_objc_enumerationMutation
0002629c: ldr       x8, [sp, #0xa8]
000262a0: ldr       x0, [x8, x24, lsl #3]
000262a4: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
000262a8: add       x24, x24, #1
000262ac: cmp       x21, x24
000262b0: b.ne      #0x26284
000262b4: add       x2, sp, #0xa0
000262b8: add       x3, sp, #0x220
000262bc: mov       x0, x25
000262c0: mov       w4, #0x10
000262c4: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
000262c8: mov       x21, x0
000262cc: cbnz      x0, #0x26280
000262d0: mov       x0, x25
000262d4: bl        #0x85d1c ; ->_objc_release
000262d8: movi      v0.16b, #0
000262dc: stp       q0, q0, [sp, #0x80]
000262e0: stp       q0, q0, [sp, #0x60]
000262e4: adrp      x8, #0xb2000
000262e8: ldrsw     x23, [x8, #0x818] ; "0"
000262ec: ldr       x0, [x20, x23]
000262f0: bl        #0x85d28 ; ->_objc_retain
000262f4: add       x2, sp, #0x60
000262f8: add       x3, sp, #0x1a0
000262fc: mov       x28, x0
00026300: mov       w4, #0x10
00026304: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00026308: mov       x21, x0
0002630c: cbz       x0, #0x26368
00026310: ldr       x8, [sp, #0x70]
00026314: ldr       x24, [x8]
00026318: mov       x25, #0
0002631c: ldr       x8, [sp, #0x70]
00026320: ldr       x8, [x8]
00026324: cmp       x8, x24
00026328: b.eq      #0x26334
0002632c: mov       x0, x28
00026330: bl        #0x85cc8 ; ->_objc_enumerationMutation
00026334: ldr       x8, [sp, #0x68]
00026338: ldr       x0, [x8, x25, lsl #3]
0002633c: bl        #0x881e0 ; ->objc_msgSend$removeFromSuperview
00026340: add       x25, x25, #1
00026344: cmp       x21, x25
00026348: b.ne      #0x2631c
0002634c: add       x2, sp, #0x60
00026350: add       x3, sp, #0x1a0
00026354: mov       x0, x28
00026358: mov       w4, #0x10
0002635c: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00026360: mov       x21, x0
00026364: cbnz      x0, #0x26318
00026368: mov       x0, x28
0002636c: bl        #0x85d1c ; ->_objc_release
00026370: ldr       x0, [x20, x22]
00026374: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
00026378: ldr       x0, [x20, x19]
0002637c: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
00026380: ldr       x0, [x20, x23]
00026384: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
00026388: mov       x0, x20
0002638c: bl        #0x87180 ; ->objc_msgSend$circleType
00026390: adrp      x8, #0x2d0000
00026394: add       x8, x8, #0x518
00026398: adrp      x9, #0x2d0000
0002639c: add       x9, x9, #0x510
000263a0: cmp       x0, #1
000263a4: csel      x8, x8, x9, eq
000263a8: ldr       x0, [x8]
000263ac: bl        #0x85d28 ; ->_objc_retain
000263b0: movi      v0.16b, #0
000263b4: stp       q0, q0, [sp, #0x40]
000263b8: stp       q0, q0, [sp, #0x20]
000263bc: bl        #0x85d28 ; ->_objc_retain
000263c0: add       x2, sp, #0x20
000263c4: add       x3, sp, #0x120
000263c8: str       x0, [sp, #8]
000263cc: mov       w4, #0x10
000263d0: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
000263d4: mov       x21, x0
000263d8: cbz       x0, #0x26528
000263dc: ldr       x8, [sp, #0x30]
000263e0: ldr       x28, [x8]
000263e4: mov       x19, #0
000263e8: ldr       x8, [sp, #0x30]
000263ec: ldr       x8, [x8]
000263f0: cmp       x8, x28
000263f4: b.eq      #0x26400
000263f8: ldr       x0, [sp, #8]
000263fc: bl        #0x85cc8 ; ->_objc_enumerationMutation
00026400: ldr       x8, [sp, #0x28]
00026404: ldr       x24, [x8, x19, lsl #3]
00026408: mov       x0, x24
0002640c: bl        #0x87120 ; ->objc_msgSend$center
00026410: mov       v8.16b, v0.16b
00026414: mov       v9.16b, v1.16b
00026418: mov       x0, x24
0002641c: bl        #0x880a0 ; ->objc_msgSend$radius
00026420: mov       v2.16b, v0.16b
00026424: mov       v0.16b, v8.16b
00026428: mov       v1.16b, v9.16b
0002642c: bl        #0x860c0 ; ->[_OBJC_CLASS_$_MKCircle circleWithCenterCoordinate:radius:]
00026430: mov       x29, x29
00026434: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00026438: mov       x22, x0
0002643c: ldr       x0, [x20, x26]
00026440: mov       x2, x22
00026444: bl        #0x86ea0 ; ->objc_msgSend$addOverlay:
00026448: ldr       x8, [sp, #0x18]
0002644c: ldr       x0, [x20, x8]
00026450: mov       x2, x22
00026454: bl        #0x86e60 ; ->objc_msgSend$addObject:
00026458: bl        #0x86740
0002645c: mov       x23, x0
00026460: mov       x0, x24
00026464: bl        #0x87120 ; ->objc_msgSend$center
00026468: mov       x0, x23
0002646c: bl        #0x885c0 ; ->objc_msgSend$setCenter:
00026470: mov       x0, x24
00026474: bl        #0x880a0 ; ->objc_msgSend$radius
00026478: mov       x0, x23
0002647c: bl        #0x88ae0 ; ->objc_msgSend$setRadius:
00026480: ldr       x0, [x20, x27]
00026484: mov       x2, x23
00026488: bl        #0x86e60 ; ->objc_msgSend$addObject:
0002648c: bl        #0x866e0
00026490: mov       x25, x0
00026494: mov       x0, x24
00026498: bl        #0x87120 ; ->objc_msgSend$center
0002649c: mov       x0, x25
000264a0: bl        #0x88660 ; ->objc_msgSend$setCoordinate:
000264a4: ldr       x0, [x20, x27]
000264a8: bl        #0x873c0 ; ->objc_msgSend$count
000264ac: sub       x2, x0, #1
000264b0: mov       x0, x25
000264b4: bl        #0x88800 ; ->objc_msgSend$setIndex:
000264b8: ldr       x0, [x20, x26]
000264bc: mov       x2, x25
000264c0: bl        #0x86de0 ; ->objc_msgSend$addAnnotation:
000264c4: ldr       x8, [sp, #0x10]
000264c8: ldr       x0, [x20, x8]
000264cc: mov       x2, x25
000264d0: bl        #0x86e60 ; ->objc_msgSend$addObject:
000264d4: mov       x0, x25
000264d8: bl        #0x878e0 ; ->objc_msgSend$index
000264dc: mov       x2, x0
000264e0: mov       x0, x20
000264e4: bl        #0x86e00 ; ->objc_msgSend$addButtonsAtIndex:
000264e8: mov       x0, x25
000264ec: bl        #0x85d1c ; ->_objc_release
000264f0: mov       x0, x23
000264f4: bl        #0x85d1c ; ->_objc_release
000264f8: mov       x0, x22
000264fc: bl        #0x85d1c ; ->_objc_release
00026500: add       x19, x19, #1
00026504: cmp       x21, x19
00026508: b.ne      #0x263e8
0002650c: add       x2, sp, #0x20
00026510: add       x3, sp, #0x120
00026514: ldr       x0, [sp, #8]
00026518: mov       w4, #0x10
0002651c: bl        #0x873e0 ; ->objc_msgSend$countByEnumeratingWithState:objects:count:
00026520: mov       x21, x0
00026524: cbnz      x0, #0x263e4
00026528: ldr       x24, [sp, #8]
0002652c: mov       x0, x24
00026530: bl        #0x85d1c ; ->_objc_release
00026534: mov       x0, x20
00026538: bl        #0x89300 ; ->objc_msgSend$updateButtonFrames
0002653c: mov       x0, x24
00026540: bl        #0x85d1c ; ->_objc_release
00026544: ldur      x8, [x29, #-0x70]
00026548: adrp      x9, #0xac000
0002654c: ldr       x9, [x9, #0xa58] ; "n"
00026550: ldr       x9, [x9]
00026554: cmp       x9, x8
00026558: b.ne      #0x26580
0002655c: add       sp, sp, #0x330
00026560: ldp       x29, x30, [sp, #0x60]
00026564: ldp       x20, x19, [sp, #0x50]
00026568: ldp       x22, x21, [sp, #0x40]
0002656c: ldp       x24, x23, [sp, #0x30]
00026570: ldp       x26, x25, [sp, #0x20]
00026574: ldp       x28, x27, [sp, #0x10]
00026578: ldp       d9, d8, [sp], #0x70
0002657c: ret       
00026580: bl        #0x85aac ; ->___stack_chk_fail
00026584: b         #0x265e0
00026588: mov       x20, x0
0002658c: b         #0x2661c
00026590: b         #0x265c8
00026594: b         #0x265d4
00026598: b         #0x265e0
0002659c: mov       x20, x0
000265a0: b         #0x2661c
000265a4: b         #0x265c8
000265a8: b         #0x265d4
000265ac: b         #0x265e0
000265b0: mov       x20, x0
000265b4: b         #0x2661c
000265b8: mov       x20, x0
000265bc: b         #0x26614
000265c0: mov       x20, x0
000265c4: b         #0x2660c
000265c8: mov       x20, x0
000265cc: mov       x24, x28
000265d0: b         #0x26628
000265d4: mov       x20, x0
000265d8: mov       x24, x25
000265dc: b         #0x26628
000265e0: mov       x20, x0
000265e4: b         #0x26628
000265e8: mov       x20, x0
000265ec: b         #0x26614
000265f0: mov       x20, x0
000265f4: b         #0x2661c
000265f8: mov       x20, x0
000265fc: b         #0x2660c
00026600: mov       x20, x0
00026604: mov       x0, x25
00026608: bl        #0x85d1c ; ->_objc_release
0002660c: mov       x0, x23
00026610: bl        #0x85d1c ; ->_objc_release
00026614: mov       x0, x22
00026618: bl        #0x85d1c ; ->_objc_release
0002661c: ldr       x24, [sp, #8]
00026620: mov       x0, x24
00026624: bl        #0x85d1c ; ->_objc_release
00026628: mov       x0, x24
0002662c: bl        #0x85d1c ; ->_objc_release
00026630: mov       x0, x20
00026634: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x26638 size=0x31c -[CircleMapVC showHint:] =====
00026638: sub       sp, sp, #0x90
0002663c: stp       d9, d8, [sp, #0x40]
00026640: stp       x24, x23, [sp, #0x50]
00026644: stp       x22, x21, [sp, #0x60]
00026648: stp       x20, x19, [sp, #0x70]
0002664c: stp       x29, x30, [sp, #0x80]
00026650: add       x29, sp, #0x80
00026654: mov       x19, x2
00026658: adrp      x8, #0xac000
0002665c: ldr       x8, [x8, #0xa58] ; "n"
00026660: ldr       x8, [x8]
00026664: str       x8, [sp, #0x38]
00026668: mov       x0, x2
0002666c: bl        #0x85d28 ; ->_objc_retain
00026670: bl        #0x12ca0
00026674: mov       x29, x29
00026678: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0002667c: mov       x20, x0
00026680: cbz       x0, #0x26894
00026684: adrp      x8, #0xb2000
00026688: ldr       x0, [x8, #0x560] ; GOT->_OBJC_CLASS_$_UILabel
0002668c: bl        #0x85c74 ; ->_objc_alloc_init
00026690: mov       x21, x0
00026694: mov       x2, x19
00026698: bl        #0x88cc0 ; ->objc_msgSend$setText:
0002669c: bl        #0x86040 ; ->[_OBJC_CLASS_$_UIColor blackColor]
000266a0: mov       x29, x29
000266a4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000266a8: mov       x23, x0
000266ac: adrp      x8, #0x92000
000266b0: ldr       d0, [x8, #0xa78]
000266b4: bl        #0x87220 ; ->objc_msgSend$colorWithAlphaComponent:
000266b8: mov       x29, x29
000266bc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000266c0: mov       x22, x0
000266c4: mov       x0, x21
000266c8: mov       x2, x22
000266cc: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
000266d0: mov       x0, x22
000266d4: bl        #0x85d1c ; ->_objc_release
000266d8: mov       x0, x23
000266dc: bl        #0x85d1c ; ->_objc_release
000266e0: bl        #0x86cc0 ; ->[_OBJC_CLASS_$_UIColor whiteColor]
000266e4: mov       x29, x29
000266e8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000266ec: mov       x23, x0
000266f0: mov       x0, x21
000266f4: mov       x2, x23
000266f8: bl        #0x88d00 ; ->objc_msgSend$setTextColor:
000266fc: mov       x0, x23
00026700: bl        #0x85d1c ; ->_objc_release
00026704: fmov      d0, #14.00000000
00026708: bl        #0x86ba0 ; ->[_OBJC_CLASS_$_UIFont systemFontOfSize:]
0002670c: mov       x29, x29
00026710: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00026714: mov       x23, x0
00026718: mov       x0, x21
0002671c: mov       x2, x23
00026720: bl        #0x88740 ; ->objc_msgSend$setFont:
00026724: mov       x0, x23
00026728: bl        #0x85d1c ; ->_objc_release
0002672c: mov       x0, x21
00026730: mov       w2, #1
00026734: bl        #0x88ce0 ; ->objc_msgSend$setTextAlignment:
00026738: mov       x0, x21
0002673c: bl        #0x87cc0 ; ->objc_msgSend$layer
00026740: mov       x29, x29
00026744: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00026748: mov       x23, x0
0002674c: fmov      d0, #6.00000000
00026750: bl        #0x88680 ; ->objc_msgSend$setCornerRadius:
00026754: mov       x0, x23
00026758: bl        #0x85d1c ; ->_objc_release
0002675c: mov       x0, x21
00026760: mov       w2, #1
00026764: bl        #0x88600 ; ->objc_msgSend$setClipsToBounds:
00026768: adrp      x8, #0xac000
0002676c: ldr       x8, [x8, #0x710] ; GOT->_NSFontAttributeName
00026770: ldr       x8, [x8]
00026774: str       x8, [sp, #0x28]
00026778: mov       x0, x21
0002677c: bl        #0x876e0 ; ->objc_msgSend$font
00026780: mov       x29, x29
00026784: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00026788: mov       x23, x0
0002678c: str       x0, [sp, #0x30]
00026790: add       x2, sp, #0x30
00026794: add       x3, sp, #0x28
00026798: mov       w4, #1
0002679c: bl        #0x865c0 ; ->[_OBJC_CLASS_$_NSDictionary dictionaryWithObjects:forKeys:count:]
000267a0: mov       x29, x29
000267a4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000267a8: mov       x22, x0
000267ac: mov       x0, x19
000267b0: mov       x2, x22
000267b4: bl        #0x88f80 ; ->objc_msgSend$sizeWithAttributes:
000267b8: mov       v9.16b, v0.16b
000267bc: mov       v8.16b, v1.16b
000267c0: mov       x0, x22
000267c4: bl        #0x85d1c ; ->_objc_release
000267c8: mov       x0, x23
000267cc: bl        #0x85d1c ; ->_objc_release
000267d0: fmov      d0, #20.00000000
000267d4: fadd      d2, d9, d0
000267d8: fmov      d0, #12.00000000
000267dc: fadd      d3, d8, d0
000267e0: fmov      d0, xzr
000267e4: fmov      d1, xzr
000267e8: mov       x0, x21
000267ec: bl        #0x88760 ; ->objc_msgSend$setFrame:
000267f0: mov       x0, x20
000267f4: bl        #0x87080 ; ->objc_msgSend$bounds
000267f8: mov       v8.16b, v2.16b
000267fc: mov       x0, x20
00026800: bl        #0x87080 ; ->objc_msgSend$bounds
00026804: fmov      d0, #0.50000000
00026808: fmul      d0, d8, d0
0002680c: mov       x8, #-0x3fa7000000000000
00026810: fmov      d1, x8
00026814: fadd      d1, d3, d1
00026818: mov       x0, x21
0002681c: bl        #0x885c0 ; ->objc_msgSend$setCenter:
00026820: mov       x0, x20
00026824: mov       x2, x21
00026828: bl        #0x86ec0 ; ->objc_msgSend$addSubview:
0002682c: mov       x0, #0
00026830: mov       w1, #0x9400
00026834: movk      w1, #0x7735, lsl #16
00026838: bl        #0x85b84 ; ->_dispatch_time
0002683c: mov       x22, x0
00026840: adrp      x8, #0xac000
00026844: ldr       x8, [x8, #0xa38] ; "j"
00026848: mov       w9, #-0x3e000000
0002684c: adrp      x10, #0x26000
00026850: add       x10, x10, #0x954
00026854: stp       x8, x9, [sp]
00026858: adrp      x8, #0xa0000
0002685c: add       x8, x8, #0x100
00026860: stp       x10, x8, [sp, #0x10]
00026864: str       x21, [sp, #0x20]
00026868: mov       x0, x21
0002686c: bl        #0x85d28 ; ->_objc_retain
00026870: adrp      x1, #0xac000
00026874: ldr       x1, [x1, #0xa60] ; "o"
00026878: mov       x2, sp
0002687c: mov       x0, x22
00026880: bl        #0x85b54 ; ->_dispatch_after
00026884: ldr       x0, [sp, #0x20]
00026888: bl        #0x85d1c ; ->_objc_release
0002688c: mov       x0, x21
00026890: bl        #0x85d1c ; ->_objc_release
00026894: mov       x0, x20
00026898: bl        #0x85d1c ; ->_objc_release
0002689c: mov       x0, x19
000268a0: bl        #0x85d1c ; ->_objc_release
000268a4: ldr       x8, [sp, #0x38]
000268a8: adrp      x9, #0xac000
000268ac: ldr       x9, [x9, #0xa58] ; "n"
000268b0: ldr       x9, [x9]
000268b4: cmp       x9, x8
000268b8: b.ne      #0x268d8
000268bc: ldp       x29, x30, [sp, #0x80]
000268c0: ldp       x20, x19, [sp, #0x70]
000268c4: ldp       x22, x21, [sp, #0x60]
000268c8: ldp       x24, x23, [sp, #0x50]
000268cc: ldp       d9, d8, [sp, #0x40]
000268d0: add       sp, sp, #0x90
000268d4: ret       
000268d8: bl        #0x85aac ; ->___stack_chk_fail
000268dc: b         #0x26930
000268e0: b         #0x268f4
000268e4: b         #0x26908
000268e8: b         #0x26908
000268ec: b         #0x26908
000268f0: b         #0x26908
000268f4: mov       x1, x22
000268f8: mov       x22, x0
000268fc: mov       x0, x1
00026900: bl        #0x85d1c ; ->_objc_release
00026904: b         #0x2690c
00026908: mov       x22, x0
0002690c: mov       x0, x23
00026910: bl        #0x85d1c ; ->_objc_release
00026914: b         #0x26934
00026918: mov       x22, x0
0002691c: b         #0x2693c
00026920: mov       x22, x0
00026924: b         #0x26944
00026928: b         #0x26930
0002692c: b         #0x26930
00026930: mov       x22, x0
00026934: mov       x0, x21
00026938: bl        #0x85d1c ; ->_objc_release
0002693c: mov       x0, x20
00026940: bl        #0x85d1c ; ->_objc_release
00026944: mov       x0, x19
00026948: bl        #0x85d1c ; ->_objc_release
0002694c: mov       x0, x22
00026950: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x26a4c size=0xa4 -[CircleMapVC .cxx_destruct] =====
00026a4c: stp       x20, x19, [sp, #-0x20]!
00026a50: stp       x29, x30, [sp, #0x10]
00026a54: add       x29, sp, #0x10
00026a58: mov       x19, x0
00026a5c: adrp      x8, #0xb2000
00026a60: ldrsw     x8, [x8, #0x81c] ; "8"
00026a64: add       x0, x0, x8
00026a68: mov       x1, #0
00026a6c: bl        #0x85d7c ; ->_objc_storeStrong
00026a70: adrp      x8, #0xb2000
00026a74: ldrsw     x8, [x8, #0x818] ; "0"
00026a78: add       x0, x19, x8
00026a7c: mov       x1, #0
00026a80: bl        #0x85d7c ; ->_objc_storeStrong
00026a84: adrp      x8, #0xb2000
00026a88: ldrsw     x8, [x8, #0x814] ; "("
00026a8c: add       x0, x19, x8
00026a90: mov       x1, #0
00026a94: bl        #0x85d7c ; ->_objc_storeStrong
00026a98: adrp      x8, #0xb2000
00026a9c: ldrsw     x8, [x8, #0x810] ; " "
00026aa0: add       x0, x19, x8
00026aa4: mov       x1, #0
00026aa8: bl        #0x85d7c ; ->_objc_storeStrong
00026aac: adrp      x8, #0xb2000
00026ab0: ldrsw     x8, [x8, #0x80c]
00026ab4: add       x0, x19, x8
00026ab8: mov       x1, #0
00026abc: bl        #0x85d7c ; ->_objc_storeStrong
00026ac0: adrp      x8, #0xb2000
00026ac4: ldrsw     x8, [x8, #0x804]
00026ac8: add       x0, x19, x8
00026acc: mov       x1, #0
00026ad0: bl        #0x85d7c ; ->_objc_storeStrong
00026ad4: adrp      x8, #0xb2000
00026ad8: ldrsw     x8, [x8, #0x808]
00026adc: add       x0, x19, x8
00026ae0: mov       x1, #0
00026ae4: ldp       x29, x30, [sp, #0x10]
00026ae8: ldp       x20, x19, [sp], #0x20
00026aec: b         #0x85d7c ; ->_objc_storeStrong