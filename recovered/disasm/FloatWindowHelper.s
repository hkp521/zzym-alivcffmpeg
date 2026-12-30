
; ===== FUNCTION 0x133c4 size=0x1c8 +[FloatWindowHelper onRefreshButton:] =====
000133c4: sub       sp, sp, #0x50
000133c8: stp       x20, x19, [sp, #0x30]
000133cc: stp       x29, x30, [sp, #0x40]
000133d0: add       x29, sp, #0x40
000133d4: mov       x19, x2
000133d8: mov       x0, x2
000133dc: bl        #0x85d28 ; ->_objc_retain
000133e0: adrp      x8, #0x2d0000
000133e4: ldrb      w9, [x8, #0x6a8]
000133e8: cmp       w9, #1
000133ec: b.ne      #0x13440
000133f0: strb      wzr, [x8, #0x6a8]
000133f4: adrp      x8, #0x2d1000
000133f8: ldr       w9, [x8, #0x8f4]
000133fc: add       w9, w9, #1
00013400: str       w9, [x8, #0x8f4]
00013404: mov       x0, x19
00013408: mov       w2, #0
0001340c: bl        #0x88b80 ; ->objc_msgSend$setSelected:
00013410: bl        #0x86be0 ; ->[_OBJC_CLASS_$_UIColor systemGreenColor]
00013414: mov       x29, x29
00013418: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001341c: mov       x20, x0
00013420: mov       x0, x19
00013424: mov       x2, x20
00013428: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
0001342c: mov       x0, x20
00013430: bl        #0x85d1c ; ->_objc_release
00013434: adrp      x2, #0xa8000
00013438: add       x2, x2, #0x718 ; GOT->___CFConstantStringClassReference
0001343c: b         #0x13544
00013440: mov       w9, #1
00013444: strb      w9, [x8, #0x6a8]
00013448: adrp      x8, #0xb9000
0001344c: ldr       x0, [x8, #0x608] ; "xt
"
00013450: adrp      x2, #0xa8000
00013454: add       x2, x2, #0x9b8 ; @" fast"
00013458: bl        #0x87b60 ; ->objc_msgSend$isEqualToString:
0001345c: mov       x20, x0
00013460: cmp       w0, #0
00013464: mov       w8, #0x3e9
00013468: mov       w9, #0x259
0001346c: csel      w0, w9, w8, ne
00013470: bl        #0x85adc ; ->_arc4random_uniform
00013474: cmp       w20, #0
00013478: fmov      d0, #3.00000000
0001347c: fmov      d1, #2.00000000
00013480: fcsel     d0, d1, d0, ne
00013484: ucvtf     d1, w0
00013488: mov       x8, #0x400000000000
0001348c: movk      x8, #0x408f, lsl #48
00013490: fmov      d2, x8
00013494: fdiv      d1, d1, d2
00013498: fadd      d0, d0, d1
0001349c: adrp      x8, #0x2d1000
000134a0: ldr       w9, [x8, #0x8f4]
000134a4: and       w10, w9, #1
000134a8: orr       w9, w9, #1
000134ac: add       w20, w10, w9
000134b0: str       w20, [x8, #0x8f4]
000134b4: mov       x8, #0xcd6500000000
000134b8: movk      x8, #0x41cd, lsl #48
000134bc: fmov      d1, x8
000134c0: fmul      d0, d0, d1
000134c4: fcvtzs    x1, d0
000134c8: mov       x0, #0
000134cc: bl        #0x85b84 ; ->_dispatch_time
000134d0: adrp      x8, #0xac000
000134d4: ldr       x8, [x8, #0xa38] ; "j"
000134d8: mov       w9, #-0x40000000
000134dc: adrp      x10, #0x38000
000134e0: add       x10, x10, #0x950
000134e4: stp       x8, x9, [sp, #8]
000134e8: adrp      x8, #0xa2000
000134ec: add       x8, x8, #0x950
000134f0: stp       x10, x8, [sp, #0x18]
000134f4: str       w20, [sp, #0x28]
000134f8: adrp      x1, #0xac000
000134fc: ldr       x1, [x1, #0xa60] ; "o"
00013500: add       x2, sp, #8
00013504: bl        #0x85b54 ; ->_dispatch_after
00013508: mov       x0, x19
0001350c: mov       w2, #1
00013510: bl        #0x88b80 ; ->objc_msgSend$setSelected:
00013514: bl        #0x86c20 ; ->[_OBJC_CLASS_$_UIColor systemOrangeColor]
00013518: mov       x29, x29
0001351c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00013520: mov       x20, x0
00013524: mov       x0, x19
00013528: mov       x2, x20
0001352c: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
00013530: mov       x0, x20
00013534: bl        #0x85d1c ; ->_objc_release
00013538: bl        #0x1358c
0001353c: adrp      x2, #0xa8000
00013540: add       x2, x2, #0x738 ; GOT->___CFConstantStringClassReference
00013544: bl        #0x86a60
00013548: mov       x0, x19
0001354c: bl        #0x85d1c ; ->_objc_release
00013550: ldp       x29, x30, [sp, #0x40]
00013554: ldp       x20, x19, [sp, #0x30]
00013558: add       sp, sp, #0x50
0001355c: ret       
00013560: b         #0x13564
00013564: mov       x1, x20
00013568: mov       x20, x0
0001356c: mov       x0, x1
00013570: bl        #0x85d1c ; ->_objc_release
00013574: b         #0x1357c
00013578: mov       x20, x0
0001357c: mov       x0, x19
00013580: bl        #0x85d1c ; ->_objc_release
00013584: mov       x0, x20
00013588: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x1370c size=0x4b8 +[FloatWindowHelper onMasterButton:] =====
0001370c: stp       d9, d8, [sp, #-0x50]!
00013710: stp       x24, x23, [sp, #0x10]
00013714: stp       x22, x21, [sp, #0x20]
00013718: stp       x20, x19, [sp, #0x30]
0001371c: stp       x29, x30, [sp, #0x40]
00013720: add       x29, sp, #0x40
00013724: mov       x19, x2
00013728: mov       x0, x2
0001372c: bl        #0x85d28 ; ->_objc_retain
00013730: bl        #0x86a00
00013734: mov       x29, x29
00013738: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001373c: mov       x20, x0
00013740: bl        #0x87be0 ; ->objc_msgSend$isLicenseValid
00013744: mov       x21, x0
00013748: mov       x0, x20
0001374c: bl        #0x85d1c ; ->_objc_release
00013750: tbz       w21, #0, #0x1381c
00013754: adrp      x24, #0x2d0000
00013758: ldrb      w8, [x24, #0x688]
0001375c: cmp       w8, #1
00013760: b.ne      #0x13898
00013764: strb      wzr, [x24, #0x688]
00013768: adrp      x8, #0x2d0000
0001376c: ldrb      w9, [x8, #0x6a8]
00013770: cmp       w9, #1
00013774: b.ne      #0x1378c
00013778: strb      wzr, [x8, #0x6a8]
0001377c: adrp      x8, #0x2d1000
00013780: ldr       w9, [x8, #0x8f4]
00013784: add       w9, w9, #1
00013788: str       w9, [x8, #0x8f4]
0001378c: adrp      x20, #0x2d0000
00013790: ldr       x0, [x20, #0x590]
00013794: cbz       x0, #0x137b4
00013798: mov       w2, #0
0001379c: bl        #0x88b80 ; ->objc_msgSend$setSelected:
000137a0: ldr       x0, [x20, #0x590]
000137a4: adrp      x2, #0xa8000
000137a8: add       x2, x2, #0x678 ; GOT->___CFConstantStringClassReference
000137ac: mov       x3, #0
000137b0: bl        #0x88de0 ; ->objc_msgSend$setTitle:forState:
000137b4: adrp      x21, #0x2d0000
000137b8: ldr       x0, [x21, #0x598]
000137bc: cbz       x0, #0x137ec
000137c0: mov       w2, #0
000137c4: bl        #0x88b80 ; ->objc_msgSend$setSelected:
000137c8: bl        #0x86be0 ; ->[_OBJC_CLASS_$_UIColor systemGreenColor]
000137cc: mov       x29, x29
000137d0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000137d4: mov       x20, x0
000137d8: ldr       x0, [x21, #0x598]
000137dc: mov       x2, x20
000137e0: bl        #0x88500 ; ->objc_msgSend$setBackgroundColor:
000137e4: mov       x0, x20
000137e8: bl        #0x85d1c ; ->_objc_release
000137ec: mov       x0, x19
000137f0: mov       w2, #0
000137f4: bl        #0x88b80 ; ->objc_msgSend$setSelected:
000137f8: adrp      x2, #0xa8000
000137fc: add       x2, x2, #0x678 ; GOT->___CFConstantStringClassReference
00013800: mov       x0, x19
00013804: mov       x3, #0
00013808: bl        #0x88de0 ; ->objc_msgSend$setTitle:forState:
0001380c: adrp      x2, #0xa8000
00013810: add       x2, x2, #0x758 ; GOT->___CFConstantStringClassReference
00013814: bl        #0x86a60
00013818: b         #0x13af8
0001381c: adrp      x8, #0x2d0000
00013820: ldrb      w8, [x8, #0x5d0]
00013824: cmp       w8, #1
00013828: b.ne      #0x1384c
0001382c: adrp      x20, #0x2d0000
00013830: ldr       x0, [x20, #0x4d0]
00013834: bl        #0x87ce0 ; ->objc_msgSend$length
00013838: cbz       x0, #0x1384c
0001383c: ldr       x20, [x20, #0x4d0]
00013840: mov       x0, x20
00013844: bl        #0x85d28 ; ->_objc_retain
00013848: b         #0x13874
0001384c: bl        #0x86a20
00013850: mov       x29, x29
00013854: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00013858: mov       x22, x0
0001385c: bl        #0x877e0 ; ->objc_msgSend$getRiderId
00013860: mov       x29, x29
00013864: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00013868: mov       x20, x0
0001386c: mov       x0, x22
00013870: bl        #0x85d1c ; ->_objc_release
00013874: bl        #0x86a00
00013878: mov       x29, x29
0001387c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00013880: mov       x22, x0
00013884: mov       x2, x20
00013888: bl        #0x88f40 ; ->objc_msgSend$showLicenseWindowWithRiderId:
0001388c: mov       x0, x22
00013890: bl        #0x85d1c ; ->_objc_release
00013894: b         #0x13af0
00013898: bl        #0x13bc4
0001389c: mov       x29, x29
000138a0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000138a4: mov       x20, x0
000138a8: adrp      x8, #0x2d0000
000138ac: ldr       x8, [x8, #0x6b8]
000138b0: cmn       x8, #1
000138b4: b.ne      #0x13b14
000138b8: adrp      x8, #0x2d0000
000138bc: ldr       x22, [x8, #0x6b0]
000138c0: mov       x0, x22
000138c4: bl        #0x85d28 ; ->_objc_retain
000138c8: mov       x0, x20
000138cc: mov       x2, x22
000138d0: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
000138d4: mov       x29, x29
000138d8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000138dc: mov       x21, x0
000138e0: bl        #0x85d28 ; ->_objc_retain
000138e4: cbz       x0, #0x13948
000138e8: bl        #0x86760 ; ->[_OBJC_CLASS_$_NSNull null]
000138ec: mov       x29, x29
000138f0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000138f4: mov       x23, x0
000138f8: bl        #0x85d1c ; ->_objc_release
000138fc: cmp       x21, x23
00013900: b.eq      #0x13948
00013904: adrp      x8, #0xb1000
00013908: ldr       x2, [x8, #0x710]
0001390c: mov       x0, x21
00013910: bl        #0x88340 ; ->objc_msgSend$respondsToSelector:
00013914: cbz       w0, #0x13948
00013918: mov       x0, x21
0001391c: bl        #0x876c0 ; ->objc_msgSend$floatValue
00013920: mov       v8.16b, v0.16b
00013924: mov       x0, x21
00013928: bl        #0x85d1c ; ->_objc_release
0001392c: mov       x0, x21
00013930: bl        #0x85d1c ; ->_objc_release
00013934: mov       x0, x22
00013938: bl        #0x85d1c ; ->_objc_release
0001393c: fcmp      s8, #0.0
00013940: b.ls      #0x13960
00013944: b         #0x13970
00013948: mov       x0, x21
0001394c: bl        #0x85d1c ; ->_objc_release
00013950: mov       x0, x21
00013954: bl        #0x85d1c ; ->_objc_release
00013958: mov       x0, x22
0001395c: bl        #0x85d1c ; ->_objc_release
00013960: adrp      x8, #0x2d0000
00013964: ldr       x0, [x8, #0x518]
00013968: bl        #0x873c0 ; ->objc_msgSend$count
0001396c: cbz       x0, #0x13ae4
00013970: adrp      x8, #0x2d0000
00013974: ldr       x8, [x8, #0x6e8]
00013978: cmn       x8, #1
0001397c: b.ne      #0x13b2c
00013980: adrp      x8, #0x2d0000
00013984: ldr       x22, [x8, #0x6e0]
00013988: mov       x0, x22
0001398c: bl        #0x85d28 ; ->_objc_retain
00013990: mov       x0, x20
00013994: mov       x2, x22
00013998: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
0001399c: mov       x29, x29
000139a0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000139a4: mov       x21, x0
000139a8: bl        #0x85d28 ; ->_objc_retain
000139ac: cbz       x0, #0x139f0
000139b0: bl        #0x86760 ; ->[_OBJC_CLASS_$_NSNull null]
000139b4: mov       x29, x29
000139b8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000139bc: mov       x23, x0
000139c0: bl        #0x85d1c ; ->_objc_release
000139c4: cmp       x21, x23
000139c8: b.eq      #0x139f0
000139cc: adrp      x8, #0xb1000
000139d0: ldr       x2, [x8, #0x818]
000139d4: mov       x0, x21
000139d8: bl        #0x88340 ; ->objc_msgSend$respondsToSelector:
000139dc: cbz       w0, #0x139f0
000139e0: mov       x0, x21
000139e4: bl        #0x87ae0 ; ->objc_msgSend$integerValue
000139e8: mov       x23, x0
000139ec: b         #0x139f4
000139f0: mov       x23, #0
000139f4: mov       x0, x21
000139f8: bl        #0x85d1c ; ->_objc_release
000139fc: mov       x0, x21
00013a00: bl        #0x85d1c ; ->_objc_release
00013a04: mov       x0, x22
00013a08: bl        #0x85d1c ; ->_objc_release
00013a0c: sub       x8, x23, #1
00013a10: cmp       x8, #0x32
00013a14: mov       w8, #0xa
00013a18: csel      x8, x23, x8, lo
00013a1c: adrp      x9, #0xb9000
00013a20: str       x8, [x9, #0x6d8] ; "
"
00013a24: mov       w8, #1
00013a28: strb      w8, [x24, #0x688]
00013a2c: mov       x0, x19
00013a30: mov       w2, #1
00013a34: bl        #0x88b80 ; ->objc_msgSend$setSelected:
00013a38: adrp      x2, #0xa8000
00013a3c: add       x2, x2, #0x798 ; GOT->___CFConstantStringClassReference
00013a40: mov       x0, x19
00013a44: mov       x3, #0
00013a48: bl        #0x88de0 ; ->objc_msgSend$setTitle:forState:
00013a4c: adrp      x8, #0x2d0000
00013a50: str       xzr, [x8, #0x690]
00013a54: adrp      x0, #0x2d0000
00013a58: add       x0, x0, #0x710
00013a5c: bl        #0x85dc4 ; ->_os_unfair_lock_lock
00013a60: adrp      x8, #0x2d0000
00013a64: ldr       x0, [x8, #0x560]
00013a68: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
00013a6c: adrp      x0, #0x2d0000
00013a70: add       x0, x0, #0x710
00013a74: bl        #0x85dd0 ; ->_os_unfair_lock_unlock
00013a78: adrp      x0, #0x2d0000
00013a7c: add       x0, x0, #0x714
00013a80: bl        #0x85dc4 ; ->_os_unfair_lock_lock
00013a84: adrp      x8, #0x2d0000
00013a88: ldr       x0, [x8, #0x570]
00013a8c: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
00013a90: adrp      x0, #0x2d0000
00013a94: add       x0, x0, #0x714
00013a98: bl        #0x85dd0 ; ->_os_unfair_lock_unlock
00013a9c: adrp      x0, #0x2d0000
00013aa0: add       x0, x0, #0x718
00013aa4: bl        #0x85dc4 ; ->_os_unfair_lock_lock
00013aa8: adrp      x8, #0x2d0000
00013aac: ldr       x0, [x8, #0x568]
00013ab0: bl        #0x88180 ; ->objc_msgSend$removeAllObjects
00013ab4: adrp      x0, #0x2d0000
00013ab8: add       x0, x0, #0x718
00013abc: bl        #0x85dd0 ; ->_os_unfair_lock_unlock
00013ac0: adrp      x0, #0xac000
00013ac4: ldr       x0, [x0, #0xa60] ; "o"
00013ac8: adrp      x1, #0xa0000
00013acc: add       x1, x1, #0x5d0 ; GOT->__NSConcreteGlobalBlock
00013ad0: bl        #0x85b60 ; ->_dispatch_async
00013ad4: adrp      x2, #0xa8000
00013ad8: add       x2, x2, #0x7b8 ; GOT->___CFConstantStringClassReference
00013adc: bl        #0x86a60
00013ae0: b         #0x13af0
00013ae4: adrp      x2, #0xa8000
00013ae8: add       x2, x2, #0x778 ; GOT->___CFConstantStringClassReference
00013aec: bl        #0x86a60
00013af0: mov       x0, x20
00013af4: bl        #0x85d1c ; ->_objc_release
00013af8: mov       x0, x19
00013afc: ldp       x29, x30, [sp, #0x40]
00013b00: ldp       x20, x19, [sp, #0x30]
00013b04: ldp       x22, x21, [sp, #0x20]
00013b08: ldp       x24, x23, [sp, #0x10]
00013b0c: ldp       d9, d8, [sp], #0x50
00013b10: b         #0x85d1c ; ->_objc_release
00013b14: adrp      x0, #0x2d0000
00013b18: add       x0, x0, #0x6b8
00013b1c: adrp      x1, #0xa0000
00013b20: add       x1, x1, #0x550 ; GOT->__NSConcreteGlobalBlock
00013b24: bl        #0x85b78 ; ->_dispatch_once
00013b28: b         #0x138b8
00013b2c: adrp      x0, #0x2d0000
00013b30: add       x0, x0, #0x6e8
00013b34: adrp      x1, #0xa0000
00013b38: add       x1, x1, #0x590 ; GOT->__NSConcreteGlobalBlock
00013b3c: bl        #0x85b78 ; ->_dispatch_once
00013b40: b         #0x13980
00013b44: b         #0x13ba0
00013b48: b         #0x13b84
00013b4c: b         #0x13b58
00013b50: b         #0x13b84
00013b54: b         #0x13bb0
00013b58: mov       x23, x21
00013b5c: mov       x21, x0
00013b60: mov       x0, x23
00013b64: bl        #0x85d1c ; ->_objc_release
00013b68: mov       x0, x23
00013b6c: bl        #0x85d1c ; ->_objc_release
00013b70: b         #0x13b88
00013b74: b         #0x13ba0
00013b78: mov       x21, x0
00013b7c: mov       x0, x22
00013b80: b         #0x13ba8
00013b84: mov       x21, x0
00013b88: mov       x0, x22
00013b8c: bl        #0x85d1c ; ->_objc_release
00013b90: b         #0x13ba4
00013b94: b         #0x13ba0
00013b98: b         #0x13bb0
00013b9c: b         #0x13ba0
00013ba0: mov       x21, x0
00013ba4: mov       x0, x20
00013ba8: bl        #0x85d1c ; ->_objc_release
00013bac: b         #0x13bb4
00013bb0: mov       x21, x0
00013bb4: mov       x0, x19
00013bb8: bl        #0x85d1c ; ->_objc_release
00013bbc: mov       x0, x21
00013bc0: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x14350 size=0x24 +[FloatWindowHelper openConfig] =====
00014350: adrp      x0, #0xac000
00014354: ldr       x0, [x0, #0xa60] ; "o"
00014358: adrp      x1, #0xa2000
0001435c: add       x1, x1, #0x130 ; GOT->__NSConcreteGlobalBlock
00014360: b         #0x85b60 ; ->_dispatch_async
00014364: adrp      x8, #0x2d0000
00014368: ldr       x0, [x8, #0x578]
0001436c: mov       w2, #1
00014370: b         #0x887c0 ; ->objc_msgSend$setHidden:

; ===== FUNCTION 0x14374 size=0x1c0 +[FloatWindowHelper handlePan:] =====
00014374: sub       sp, sp, #0xb0
00014378: stp       d13, d12, [sp, #0x40]
0001437c: stp       d11, d10, [sp, #0x50]
00014380: stp       d9, d8, [sp, #0x60]
00014384: stp       x24, x23, [sp, #0x70]
00014388: stp       x22, x21, [sp, #0x80]
0001438c: stp       x20, x19, [sp, #0x90]
00014390: stp       x29, x30, [sp, #0xa0]
00014394: add       x29, sp, #0xa0
00014398: mov       x19, x2
0001439c: mov       x0, x2
000143a0: bl        #0x85d28 ; ->_objc_retain
000143a4: mov       x0, x19
000143a8: bl        #0x89000 ; ->objc_msgSend$state
000143ac: adrp      x21, #0x2d0000
000143b0: adrp      x23, #0x2d0000
000143b4: adrp      x22, #0x2d0000
000143b8: cmp       x0, #1
000143bc: b.ne      #0x143d0
000143c0: ldr       x0, [x21, #0x578]
000143c4: bl        #0x87120 ; ->objc_msgSend$center
000143c8: str       d0, [x23, #0x720]
000143cc: str       d1, [x22, #0x728]
000143d0: ldr       x0, [x21, #0x578]
000143d4: bl        #0x89160 ; ->objc_msgSend$superview
000143d8: mov       x29, x29
000143dc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000143e0: mov       x20, x0
000143e4: mov       x0, x19
000143e8: mov       x2, x20
000143ec: bl        #0x892a0 ; ->objc_msgSend$translationInView:
000143f0: mov       v9.16b, v0.16b
000143f4: mov       v8.16b, v1.16b
000143f8: mov       x0, x20
000143fc: bl        #0x85d1c ; ->_objc_release
00014400: ldr       d0, [x23, #0x720]
00014404: fadd      d0, d9, d0
00014408: ldr       d1, [x22, #0x728]
0001440c: fadd      d1, d8, d1
00014410: ldr       x0, [x21, #0x578]
00014414: bl        #0x885c0 ; ->objc_msgSend$setCenter:
00014418: mov       x0, x19
0001441c: bl        #0x89000 ; ->objc_msgSend$state
00014420: cmp       x0, #3
00014424: b.ne      #0x144cc
00014428: ldr       x0, [x21, #0x578]
0001442c: bl        #0x87720 ; ->objc_msgSend$frame
00014430: mov       v11.16b, v0.16b
00014434: mov       v10.16b, v1.16b
00014438: mov       v8.16b, v2.16b
0001443c: mov       v9.16b, v3.16b
00014440: bl        #0x866c0 ; ->[_OBJC_CLASS_$_UIScreen mainScreen]
00014444: mov       x29, x29
00014448: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001444c: mov       x20, x0
00014450: bl        #0x87080 ; ->objc_msgSend$bounds
00014454: mov       v13.16b, v2.16b
00014458: mov       v12.16b, v3.16b
0001445c: mov       x0, x20
00014460: bl        #0x85d1c ; ->_objc_release
00014464: fsub      d0, d13, d8
00014468: fcmp      d11, d0
0001446c: fcsel     d0, d11, d0, mi
00014470: fcmp      d0, #0.0
00014474: fmov      d1, xzr
00014478: fcsel     d0, d0, d1, gt
0001447c: fsub      d2, d12, d9
00014480: fcmp      d10, d2
00014484: fcsel     d2, d10, d2, mi
00014488: adrp      x8, #0xac000
0001448c: ldr       x8, [x8, #0xa38] ; "j"
00014490: mov       w9, #-0x40000000
00014494: stp       x8, x9, [sp]
00014498: fcmp      d2, #0.0
0001449c: adrp      x8, #0x14000
000144a0: add       x8, x8, #0x534
000144a4: adrp      x9, #0xa0000
000144a8: add       x9, x9, #0x5f0
000144ac: stp       x8, x9, [sp, #0x10]
000144b0: fcsel     d1, d2, d1, gt
000144b4: stp       d0, d1, [sp, #0x20]
000144b8: stp       d8, d9, [sp, #0x30]
000144bc: adrp      x8, #0x92000
000144c0: ldr       d0, [x8, #0xa68]
000144c4: mov       x2, sp
000144c8: bl        #0x85f80 ; ->[_OBJC_CLASS_$_UIView animateWithDuration:animations:]
000144cc: mov       x0, x19
000144d0: bl        #0x85d1c ; ->_objc_release
000144d4: ldp       x29, x30, [sp, #0xa0]
000144d8: ldp       x20, x19, [sp, #0x90]
000144dc: ldp       x22, x21, [sp, #0x80]
000144e0: ldp       x24, x23, [sp, #0x70]
000144e4: ldp       d9, d8, [sp, #0x60]
000144e8: ldp       d11, d10, [sp, #0x50]
000144ec: ldp       d13, d12, [sp, #0x40]
000144f0: add       sp, sp, #0xb0
000144f4: ret       
000144f8: b         #0x14508
000144fc: b         #0x14520
00014500: b         #0x14520
00014504: b         #0x14520
00014508: mov       x1, x20
0001450c: mov       x20, x0
00014510: mov       x0, x1
00014514: bl        #0x85d1c ; ->_objc_release
00014518: b         #0x14524
0001451c: b         #0x14520
00014520: mov       x20, x0
00014524: mov       x0, x19
00014528: bl        #0x85d1c ; ->_objc_release
0001452c: mov       x0, x20
00014530: bl        #0x85a94 ; ->__Unwind_Resume