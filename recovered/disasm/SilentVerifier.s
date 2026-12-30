
; ===== FUNCTION 0x11698 size=0xe8 +[SilentVerifier start] =====
00011698: sub       sp, sp, #0x50
0001169c: stp       x20, x19, [sp, #0x30]
000116a0: stp       x29, x30, [sp, #0x40]
000116a4: add       x29, sp, #0x40
000116a8: mov       x19, x0
000116ac: mov       x1, #0xf200
000116b0: movk      x1, #0x2a05, lsl #16
000116b4: movk      x1, #1, lsl #32
000116b8: mov       x0, #0
000116bc: bl        #0x85b84 ; ->_dispatch_time
000116c0: adrp      x8, #0xac000
000116c4: ldr       x8, [x8, #0xa38] ; "j"
000116c8: mov       w9, #-0x40000000
000116cc: adrp      x10, #0x11000
000116d0: add       x10, x10, #0x708
000116d4: stp       x8, x9, [sp, #8]
000116d8: adrp      x8, #0xa0000
000116dc: add       x8, x8, #0x80
000116e0: stp       x10, x8, [sp, #0x18]
000116e4: str       x19, [sp, #0x28]
000116e8: adrp      x1, #0xac000
000116ec: ldr       x1, [x1, #0xa60] ; "o"
000116f0: add       x2, sp, #8
000116f4: bl        #0x85b54 ; ->_dispatch_after
000116f8: ldp       x29, x30, [sp, #0x40]
000116fc: ldp       x20, x19, [sp, #0x30]
00011700: add       sp, sp, #0x50
00011704: ret       
00011708: sub       sp, sp, #0x50
0001170c: stp       x20, x19, [sp, #0x30]
00011710: stp       x29, x30, [sp, #0x40]
00011714: add       x29, sp, #0x40
00011718: mov       x19, x0
0001171c: ldr       x0, [x0, #0x20]
00011720: bl        #0x87fe0 ; ->objc_msgSend$performSilentVerify
00011724: adrp      x8, #0xac000
00011728: ldr       x8, [x8, #0xa38] ; "j"
0001172c: mov       w9, #-0x40000000
00011730: stp       x8, x9, [sp, #8]
00011734: adrp      x8, #0x11000
00011738: add       x8, x8, #0x780
0001173c: adrp      x9, #0xa0000
00011740: add       x9, x9, #0x460
00011744: stp       x8, x9, [sp, #0x18]
00011748: ldr       x8, [x19, #0x20]
0001174c: str       x8, [sp, #0x28]
00011750: mov       x8, #0x800000000000
00011754: movk      x8, #0x4066, lsl #48
00011758: fmov      d0, x8
0001175c: add       x3, sp, #8
00011760: mov       w2, #1
00011764: bl        #0x868c0 ; ->[_OBJC_CLASS_$_NSTimer scheduledTimerWithTimeInterval:repeats:block:]
00011768: mov       x29, x29
0001176c: bl        #0x85dac ; ->_objc_unsafeClaimAutoreleasedReturnValue
00011770: ldp       x29, x30, [sp, #0x40]
00011774: ldp       x20, x19, [sp, #0x30]
00011778: add       sp, sp, #0x50
0001177c: ret       

; ===== FUNCTION 0x11788 size=0xc78 +[SilentVerifier performSilentVerify] =====
00011788: sub       sp, sp, #0x180
0001178c: stp       x28, x27, [sp, #0x120]
00011790: stp       x26, x25, [sp, #0x130]
00011794: stp       x24, x23, [sp, #0x140]
00011798: stp       x22, x21, [sp, #0x150]
0001179c: stp       x20, x19, [sp, #0x160]
000117a0: stp       x29, x30, [sp, #0x170]
000117a4: add       x29, sp, #0x170
000117a8: adrp      x8, #0xac000
000117ac: ldr       x8, [x8, #0xa58] ; "n"
000117b0: ldr       x8, [x8]
000117b4: stur      x8, [x29, #-0x60]
000117b8: bl        #0x86a00
000117bc: mov       x29, x29
000117c0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000117c4: mov       x19, x0
000117c8: bl        #0x87be0 ; ->objc_msgSend$isLicenseValid
000117cc: tbz       w0, #0, #0x121b4
000117d0: bl        #0x86a20
000117d4: mov       x29, x29
000117d8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000117dc: mov       x24, x0
000117e0: bl        #0x877e0 ; ->objc_msgSend$getRiderId
000117e4: mov       x29, x29
000117e8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000117ec: mov       x25, x0
000117f0: bl        #0x87ce0 ; ->objc_msgSend$length
000117f4: cbz       x0, #0x121a4
000117f8: mov       w0, #0xd
000117fc: mov       w1, #1
00011800: mov       w2, #1
00011804: bl        #0x859e0 ; ->_NSSearchPathForDirectoriesInDomains
00011808: mov       x29, x29
0001180c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011810: mov       x20, x0
00011814: bl        #0x876a0 ; ->objc_msgSend$firstObject
00011818: mov       x29, x29
0001181c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011820: mov       x21, x0
00011824: adrp      x2, #0xa7000
00011828: add       x2, x2, #0x6d8 ; @" dd_sevier_chach.dat"
0001182c: bl        #0x89020 ; ->objc_msgSend$stringByAppendingPathComponent:
00011830: mov       x29, x29
00011834: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011838: mov       x26, x0
0001183c: mov       x0, x21
00011840: bl        #0x85d1c ; ->_objc_release
00011844: mov       x0, x20
00011848: bl        #0x85d1c ; ->_objc_release
0001184c: mov       x2, x26
00011850: mov       w3, #4
00011854: mov       x4, #0
00011858: bl        #0x86b00 ; ->[_OBJC_CLASS_$_NSString stringWithContentsOfFile:encoding:error:]
0001185c: mov       x29, x29
00011860: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011864: mov       x20, x0
00011868: str       x0, [sp, #0x78]
0001186c: bl        #0x87ce0 ; ->objc_msgSend$length
00011870: cbz       x0, #0x12194
00011874: stp       x26, x24, [sp, #0x58]
00011878: str       x25, [sp, #0x70]
0001187c: mov       x0, x24
00011880: bl        #0x87800 ; ->objc_msgSend$getRiderInfo
00011884: mov       x29, x29
00011888: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001188c: mov       x24, x0
00011890: sub       x9, x29, #0x70
00011894: mov       w8, #0x218f
00011898: movk      w8, #0x4b43, lsl #16
0001189c: stur      w8, [x9, #7]
000118a0: adrp      x8, #0x92000
000118a4: add       x8, x8, #0xab0
000118a8: ldr       x28, [x8]
000118ac: stur      x28, [x29, #-0x70]
000118b0: sub       x0, x29, #0x70
000118b4: mov       w1, #0xb
000118b8: mov       w2, #0x67ba
000118bc: str       x24, [sp, #0x68]
000118c0: bl        #0x83820
000118c4: adrp      x8, #0x92000
000118c8: add       x9, x8, #0xc03
000118cc: adrp      x8, #0x92000
000118d0: ldr       q0, [x8, #0x8e0]
000118d4: stur      q0, [x29, #-0x80]
000118d8: adrp      x8, #0x5b000
000118dc: add       x8, x8, #0x5a0
000118e0: stp       x8, x9, [x29, #-0x90]
000118e4: sub       x0, x29, #0x70
000118e8: sub       x2, x29, #0x88
000118ec: sub       x4, x29, #0x90
000118f0: mov       w1, #0xb
000118f4: mov       w3, #3
000118f8: mov       w5, #1
000118fc: bl        #0x8387c
00011900: mov       x20, x0
00011904: adrp      x21, #0xa7000
00011908: add       x21, x21, #0x4b8 ; GOT->___CFConstantStringClassReference
0001190c: cbz       x0, #0x11948
00011910: mov       x2, x20
00011914: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
00011918: mov       x29, x29
0001191c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011920: cmp       x0, #0
00011924: csel      x22, x21, x0, eq
00011928: mov       x21, x0
0001192c: mov       x0, x22
00011930: bl        #0x85d28 ; ->_objc_retain
00011934: mov       x0, x21
00011938: mov       x21, x22
0001193c: bl        #0x85d1c ; ->_objc_release
00011940: mov       x0, x20
00011944: bl        #0x85ba8 ; ->_free
00011948: str       x21, [sp, #0x80]
0001194c: ldr       x8, [sp, #0x78]
00011950: str       x8, [sp, #0xb0]
00011954: stur      x28, [x29, #-0x70]
00011958: mov       w8, #0x218f
0001195c: movk      w8, #0x4b43, lsl #16
00011960: sub       x9, x29, #0x70
00011964: stur      w8, [x9, #7]
00011968: sub       x0, x29, #0x70
0001196c: mov       w1, #0xb
00011970: mov       w2, #0x67ba
00011974: str       x21, [sp, #0x50]
00011978: bl        #0x83820
0001197c: adrp      x8, #0x92000
00011980: add       x9, x8, #0xc11
00011984: adrp      x8, #0x92000
00011988: ldr       q0, [x8, #0x8f0] ; "	"
0001198c: stur      q0, [x29, #-0x80]
00011990: adrp      x8, #0x5b000
00011994: add       x8, x8, #0x5a0
00011998: stp       x8, x9, [x29, #-0x90]
0001199c: sub       x0, x29, #0x70
000119a0: sub       x2, x29, #0x88
000119a4: sub       x4, x29, #0x90
000119a8: mov       w1, #0xb
000119ac: mov       w3, #3
000119b0: mov       w5, #1
000119b4: bl        #0x8387c
000119b8: mov       x20, x0
000119bc: adrp      x22, #0xa7000
000119c0: add       x22, x22, #0x4b8 ; GOT->___CFConstantStringClassReference
000119c4: cbz       x0, #0x11a00
000119c8: mov       x2, x20
000119cc: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
000119d0: mov       x29, x29
000119d4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000119d8: cmp       x0, #0
000119dc: csel      x23, x22, x0, eq
000119e0: mov       x21, x0
000119e4: mov       x0, x23
000119e8: bl        #0x85d28 ; ->_objc_retain
000119ec: mov       x0, x21
000119f0: bl        #0x85d1c ; ->_objc_release
000119f4: mov       x0, x20
000119f8: bl        #0x85ba8 ; ->_free
000119fc: b         #0x11a04
00011a00: mov       x23, x22
00011a04: str       x23, [sp, #0x88]
00011a08: mov       x0, x19
00011a0c: str       x23, [sp, #0x48]
00011a10: bl        #0x875a0 ; ->objc_msgSend$deviceId
00011a14: mov       x29, x29
00011a18: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011a1c: mov       x21, x0
00011a20: cmp       x0, #0
00011a24: csel      x8, x22, x0, eq
00011a28: str       x8, [sp, #0xb8]
00011a2c: stur      x28, [x29, #-0x70]
00011a30: mov       w8, #0x218f
00011a34: movk      w8, #0x4b43, lsl #16
00011a38: sub       x9, x29, #0x70
00011a3c: stur      w8, [x9, #7]
00011a40: sub       x0, x29, #0x70
00011a44: mov       w1, #0xb
00011a48: mov       w2, #0x67ba
00011a4c: str       x21, [sp, #0x40]
00011a50: bl        #0x83820
00011a54: adrp      x8, #0x92000
00011a58: add       x9, x8, #0xc26
00011a5c: adrp      x8, #0x92000
00011a60: ldr       q0, [x8, #0x970]
00011a64: stur      q0, [x29, #-0x80]
00011a68: adrp      x8, #0x5b000
00011a6c: add       x8, x8, #0x5a0
00011a70: stp       x8, x9, [x29, #-0x90]
00011a74: sub       x0, x29, #0x70
00011a78: sub       x2, x29, #0x88
00011a7c: sub       x4, x29, #0x90
00011a80: mov       w1, #0xb
00011a84: mov       w3, #3
00011a88: mov       w5, #1
00011a8c: bl        #0x8387c
00011a90: mov       x20, x0
00011a94: cbz       x0, #0x11acc
00011a98: mov       x2, x20
00011a9c: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
00011aa0: mov       x29, x29
00011aa4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011aa8: cmp       x0, #0
00011aac: csel      x22, x22, x0, eq
00011ab0: mov       x21, x0
00011ab4: mov       x0, x22
00011ab8: bl        #0x85d28 ; ->_objc_retain
00011abc: mov       x0, x21
00011ac0: bl        #0x85d1c ; ->_objc_release
00011ac4: mov       x0, x20
00011ac8: bl        #0x85ba8 ; ->_free
00011acc: str       x22, [sp, #0x90]
00011ad0: ldr       x8, [sp, #0x70]
00011ad4: str       x8, [sp, #0xc0]
00011ad8: stur      x28, [x29, #-0x70]
00011adc: mov       w8, #0x218f
00011ae0: movk      w8, #0x4b43, lsl #16
00011ae4: sub       x9, x29, #0x70
00011ae8: stur      w8, [x9, #7]
00011aec: sub       x0, x29, #0x70
00011af0: mov       w1, #0xb
00011af4: mov       w2, #0x67ba
00011af8: str       x22, [sp, #0x38]
00011afc: bl        #0x83820
00011b00: adrp      x8, #0x92000
00011b04: add       x9, x8, #0xc2e
00011b08: adrp      x8, #0x92000
00011b0c: ldr       q0, [x8, #0x980] ; "
"
00011b10: stur      q0, [x29, #-0x80]
00011b14: adrp      x8, #0x5b000
00011b18: add       x8, x8, #0x5a0
00011b1c: stp       x8, x9, [x29, #-0x90]
00011b20: sub       x0, x29, #0x70
00011b24: sub       x2, x29, #0x88
00011b28: sub       x4, x29, #0x90
00011b2c: mov       w1, #0xb
00011b30: mov       w3, #3
00011b34: mov       w5, #1
00011b38: bl        #0x8387c
00011b3c: mov       x20, x0
00011b40: adrp      x22, #0xa7000
00011b44: add       x22, x22, #0x4b8 ; GOT->___CFConstantStringClassReference
00011b48: cbz       x0, #0x11b84
00011b4c: mov       x2, x20
00011b50: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
00011b54: mov       x29, x29
00011b58: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011b5c: cmp       x0, #0
00011b60: csel      x23, x22, x0, eq
00011b64: mov       x21, x0
00011b68: mov       x0, x23
00011b6c: bl        #0x85d28 ; ->_objc_retain
00011b70: mov       x0, x21
00011b74: bl        #0x85d1c ; ->_objc_release
00011b78: mov       x0, x20
00011b7c: bl        #0x85ba8 ; ->_free
00011b80: b         #0x11b88
00011b84: mov       x23, x22
00011b88: str       x23, [sp, #0x98]
00011b8c: adrp      x2, #0xa7000
00011b90: add       x2, x2, #0x4f8 ; @" riderName"
00011b94: mov       x0, x24
00011b98: str       x23, [sp, #0x30]
00011b9c: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00011ba0: mov       x29, x29
00011ba4: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011ba8: mov       x21, x0
00011bac: cmp       x0, #0
00011bb0: csel      x8, x22, x0, eq
00011bb4: str       x8, [sp, #0xc8]
00011bb8: stur      x28, [x29, #-0x70]
00011bbc: mov       w8, #0x218f
00011bc0: movk      w8, #0x4b43, lsl #16
00011bc4: sub       x9, x29, #0x70
00011bc8: stur      w8, [x9, #7]
00011bcc: sub       x0, x29, #0x70
00011bd0: mov       w1, #0xb
00011bd4: mov       w2, #0x67ba
00011bd8: str       x21, [sp, #0x28]
00011bdc: bl        #0x83820
00011be0: adrp      x22, #0x92000
00011be4: add       x22, x22, #0xc38
00011be8: adrp      x8, #0x92000
00011bec: ldr       q0, [x8, #0x940]
00011bf0: str       q0, [sp, #0x10]
00011bf4: stur      q0, [x29, #-0x80]
00011bf8: adrp      x8, #0x5b000
00011bfc: add       x8, x8, #0x5a0
00011c00: stp       x8, x22, [x29, #-0x90]
00011c04: sub       x0, x29, #0x70
00011c08: sub       x2, x29, #0x88
00011c0c: sub       x4, x29, #0x90
00011c10: mov       w1, #0xb
00011c14: mov       w3, #3
00011c18: mov       w5, #1
00011c1c: bl        #0x8387c
00011c20: mov       x20, x0
00011c24: adrp      x26, #0xa7000
00011c28: add       x26, x26, #0x4b8 ; GOT->___CFConstantStringClassReference
00011c2c: cbz       x0, #0x11c64
00011c30: mov       x2, x20
00011c34: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
00011c38: mov       x29, x29
00011c3c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011c40: cmp       x0, #0
00011c44: csel      x26, x26, x0, eq
00011c48: mov       x21, x0
00011c4c: mov       x0, x26
00011c50: bl        #0x85d28 ; ->_objc_retain
00011c54: mov       x0, x21
00011c58: bl        #0x85d1c ; ->_objc_release
00011c5c: mov       x0, x20
00011c60: bl        #0x85ba8 ; ->_free
00011c64: str       x26, [sp, #0xa0]
00011c68: stur      x28, [x29, #-0x70]
00011c6c: mov       w8, #0x218f
00011c70: movk      w8, #0x4b43, lsl #16
00011c74: sub       x9, x29, #0x70
00011c78: stur      w8, [x9, #7]
00011c7c: sub       x0, x29, #0x70
00011c80: mov       w1, #0xb
00011c84: mov       w2, #0x67ba
00011c88: bl        #0x83820
00011c8c: ldr       q0, [sp, #0x10]
00011c90: stur      q0, [x29, #-0x80]
00011c94: adrp      x8, #0x5b000
00011c98: add       x8, x8, #0x5a0
00011c9c: stp       x8, x22, [x29, #-0x90]
00011ca0: sub       x0, x29, #0x70
00011ca4: sub       x2, x29, #0x88
00011ca8: sub       x4, x29, #0x90
00011cac: mov       w1, #0xb
00011cb0: mov       w3, #3
00011cb4: mov       w5, #1
00011cb8: bl        #0x8387c
00011cbc: mov       x21, x0
00011cc0: adrp      x23, #0xa7000
00011cc4: add       x23, x23, #0x4b8 ; GOT->___CFConstantStringClassReference
00011cc8: cbz       x0, #0x11d04
00011ccc: mov       x2, x21
00011cd0: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
00011cd4: mov       x29, x29
00011cd8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011cdc: cmp       x0, #0
00011ce0: csel      x20, x23, x0, eq
00011ce4: mov       x22, x0
00011ce8: mov       x0, x20
00011cec: bl        #0x85d28 ; ->_objc_retain
00011cf0: mov       x0, x22
00011cf4: bl        #0x85d1c ; ->_objc_release
00011cf8: mov       x0, x21
00011cfc: bl        #0x85ba8 ; ->_free
00011d00: b         #0x11d08
00011d04: mov       x20, x23
00011d08: mov       x0, x24
00011d0c: mov       x2, x20
00011d10: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00011d14: mov       x29, x29
00011d18: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011d1c: mov       x27, x0
00011d20: cmp       x0, #0
00011d24: csel      x8, x23, x0, eq
00011d28: str       x8, [sp, #0xd0]
00011d2c: stur      x28, [x29, #-0x70]
00011d30: mov       w8, #0x218f
00011d34: movk      w8, #0x4b43, lsl #16
00011d38: sub       x9, x29, #0x70
00011d3c: stur      w8, [x9, #7]
00011d40: sub       x0, x29, #0x70
00011d44: mov       w1, #0xb
00011d48: mov       w2, #0x67ba
00011d4c: bl        #0x83820
00011d50: adrp      x23, #0x92000
00011d54: add       x23, x23, #0xc3d
00011d58: adrp      x8, #0x92000
00011d5c: ldr       q0, [x8, #0x930]
00011d60: str       q0, [sp, #0x10]
00011d64: stur      q0, [x29, #-0x80]
00011d68: adrp      x8, #0x5b000
00011d6c: add       x8, x8, #0x5a0
00011d70: stp       x8, x23, [x29, #-0x90]
00011d74: sub       x0, x29, #0x70
00011d78: sub       x2, x29, #0x88
00011d7c: sub       x4, x29, #0x90
00011d80: mov       w1, #0xb
00011d84: mov       w3, #3
00011d88: mov       w5, #1
00011d8c: bl        #0x8387c
00011d90: mov       x21, x0
00011d94: adrp      x25, #0xa7000
00011d98: add       x25, x25, #0x4b8 ; GOT->___CFConstantStringClassReference
00011d9c: cbz       x0, #0x11dd4
00011da0: mov       x2, x21
00011da4: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
00011da8: mov       x29, x29
00011dac: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011db0: cmp       x0, #0
00011db4: csel      x25, x25, x0, eq
00011db8: mov       x22, x0
00011dbc: mov       x0, x25
00011dc0: bl        #0x85d28 ; ->_objc_retain
00011dc4: mov       x0, x22
00011dc8: bl        #0x85d1c ; ->_objc_release
00011dcc: mov       x0, x21
00011dd0: bl        #0x85ba8 ; ->_free
00011dd4: str       x25, [sp, #0xa8]
00011dd8: stur      x28, [x29, #-0x70]
00011ddc: mov       w8, #0x218f
00011de0: movk      w8, #0x4b43, lsl #16
00011de4: sub       x9, x29, #0x70
00011de8: stur      w8, [x9, #7]
00011dec: sub       x0, x29, #0x70
00011df0: mov       w1, #0xb
00011df4: mov       w2, #0x67ba
00011df8: bl        #0x83820
00011dfc: ldr       q0, [sp, #0x10]
00011e00: stur      q0, [x29, #-0x80]
00011e04: adrp      x8, #0x5b000
00011e08: add       x8, x8, #0x5a0
00011e0c: stp       x8, x23, [x29, #-0x90]
00011e10: sub       x0, x29, #0x70
00011e14: sub       x2, x29, #0x88
00011e18: sub       x4, x29, #0x90
00011e1c: mov       w1, #0xb
00011e20: mov       w3, #3
00011e24: mov       w5, #1
00011e28: bl        #0x8387c
00011e2c: mov       x23, x0
00011e30: adrp      x24, #0xa7000
00011e34: add       x24, x24, #0x4b8 ; GOT->___CFConstantStringClassReference
00011e38: cbz       x0, #0x11e74
00011e3c: mov       x2, x23
00011e40: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
00011e44: mov       x29, x29
00011e48: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011e4c: mov       x22, x0
00011e50: cmp       x0, #0
00011e54: csel      x21, x24, x0, eq
00011e58: mov       x0, x21
00011e5c: bl        #0x85d28 ; ->_objc_retain
00011e60: mov       x0, x22
00011e64: bl        #0x85d1c ; ->_objc_release
00011e68: mov       x0, x23
00011e6c: bl        #0x85ba8 ; ->_free
00011e70: b         #0x11e78
00011e74: mov       x21, x24
00011e78: ldr       x0, [sp, #0x68]
00011e7c: mov       x2, x21
00011e80: bl        #0x87f40 ; ->objc_msgSend$objectForKeyedSubscript:
00011e84: mov       x29, x29
00011e88: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011e8c: mov       x23, x0
00011e90: cmp       x0, #0
00011e94: csel      x8, x24, x0, eq
00011e98: str       x8, [sp, #0xd8]
00011e9c: add       x2, sp, #0xb0
00011ea0: add       x3, sp, #0x80
00011ea4: mov       w4, #6
00011ea8: bl        #0x865c0 ; ->[_OBJC_CLASS_$_NSDictionary dictionaryWithObjects:forKeys:count:]
00011eac: mov       x29, x29
00011eb0: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011eb4: str       x0, [sp, #0x10]
00011eb8: mov       x0, x23
00011ebc: bl        #0x85d1c ; ->_objc_release
00011ec0: mov       x0, x21
00011ec4: bl        #0x85d1c ; ->_objc_release
00011ec8: mov       x0, x25
00011ecc: bl        #0x85d1c ; ->_objc_release
00011ed0: mov       x0, x27
00011ed4: bl        #0x85d1c ; ->_objc_release
00011ed8: mov       x0, x20
00011edc: bl        #0x85d1c ; ->_objc_release
00011ee0: mov       x0, x26
00011ee4: bl        #0x85d1c ; ->_objc_release
00011ee8: ldr       x0, [sp, #0x28]
00011eec: bl        #0x85d1c ; ->_objc_release
00011ef0: ldr       x0, [sp, #0x30]
00011ef4: bl        #0x85d1c ; ->_objc_release
00011ef8: ldr       x0, [sp, #0x38]
00011efc: bl        #0x85d1c ; ->_objc_release
00011f00: ldr       x0, [sp, #0x40]
00011f04: bl        #0x85d1c ; ->_objc_release
00011f08: ldr       x0, [sp, #0x48]
00011f0c: bl        #0x85d1c ; ->_objc_release
00011f10: ldr       x0, [sp, #0x50]
00011f14: bl        #0x85d1c ; ->_objc_release
00011f18: stur      x28, [x29, #-0x70]
00011f1c: mov       w8, #0x218f
00011f20: movk      w8, #0x4b43, lsl #16
00011f24: sub       x9, x29, #0x70
00011f28: stur      w8, [x9, #7]
00011f2c: sub       x0, x29, #0x70
00011f30: mov       w1, #0xb
00011f34: mov       w2, #0x67ba
00011f38: ldr       x27, [sp, #0x68]
00011f3c: bl        #0x83820
00011f40: adrp      x8, #0x92000
00011f44: add       x9, x8, #0xb52
00011f48: adrp      x8, #0x92000
00011f4c: ldr       q0, [x8, #0x900]
00011f50: stur      q0, [x29, #-0x80]
00011f54: adrp      x8, #0x5b000
00011f58: add       x8, x8, #0x5a0
00011f5c: stp       x8, x9, [x29, #-0x90]
00011f60: sub       x0, x29, #0x70
00011f64: sub       x2, x29, #0x88
00011f68: sub       x4, x29, #0x90
00011f6c: mov       w1, #0xb
00011f70: mov       w3, #3
00011f74: mov       w5, #1
00011f78: bl        #0x8387c
00011f7c: mov       x20, x0
00011f80: adrp      x22, #0xa7000
00011f84: add       x22, x22, #0x4b8 ; GOT->___CFConstantStringClassReference
00011f88: cbz       x0, #0x11fc0
00011f8c: mov       x2, x20
00011f90: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
00011f94: mov       x29, x29
00011f98: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00011f9c: cmp       x0, #0
00011fa0: csel      x22, x22, x0, eq
00011fa4: mov       x21, x0
00011fa8: mov       x0, x22
00011fac: bl        #0x85d28 ; ->_objc_retain
00011fb0: mov       x0, x21
00011fb4: bl        #0x85d1c ; ->_objc_release
00011fb8: mov       x0, x20
00011fbc: bl        #0x85ba8 ; ->_free
00011fc0: stur      x28, [x29, #-0x70]
00011fc4: mov       w8, #0x218f
00011fc8: movk      w8, #0x4b43, lsl #16
00011fcc: sub       x9, x29, #0x70
00011fd0: stur      w8, [x9, #7]
00011fd4: sub       x0, x29, #0x70
00011fd8: mov       w1, #0xb
00011fdc: mov       w2, #0x67ba
00011fe0: ldp       x26, x24, [sp, #0x58]
00011fe4: ldr       x25, [sp, #0x70]
00011fe8: ldr       x28, [sp, #0x10]
00011fec: bl        #0x83820
00011ff0: adrp      x8, #0x92000
00011ff4: add       x9, x8, #0xb92
00011ff8: adrp      x8, #0x92000
00011ffc: ldr       q0, [x8, #0x9e0]
00012000: stur      q0, [x29, #-0x80]
00012004: adrp      x8, #0x5b000
00012008: add       x8, x8, #0x5a0
0001200c: stp       x8, x9, [x29, #-0x90]
00012010: sub       x0, x29, #0x70
00012014: sub       x2, x29, #0x88
00012018: sub       x4, x29, #0x90
0001201c: mov       w1, #0xb
00012020: mov       w3, #3
00012024: mov       w5, #1
00012028: bl        #0x8387c
0001202c: mov       x20, x0
00012030: adrp      x21, #0xa7000
00012034: add       x21, x21, #0x4b8 ; GOT->___CFConstantStringClassReference
00012038: cbz       x0, #0x12070
0001203c: mov       x2, x20
00012040: bl        #0x86b60 ; ->[_OBJC_CLASS_$_NSString stringWithUTF8String:]
00012044: mov       x29, x29
00012048: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001204c: cmp       x0, #0
00012050: csel      x21, x21, x0, eq
00012054: mov       x23, x0
00012058: mov       x0, x21
0001205c: bl        #0x85d28 ; ->_objc_retain
00012060: mov       x0, x23
00012064: bl        #0x85d1c ; ->_objc_release
00012068: mov       x0, x20
0001206c: bl        #0x85ba8 ; ->_free
00012070: stp       x22, x21, [sp]
00012074: adrp      x2, #0xa7000
00012078: add       x2, x2, #0x7f8 ; @" %@%@"
0001207c: bl        #0x86b20 ; ->[_OBJC_CLASS_$_NSString stringWithFormat:]
00012080: mov       x29, x29
00012084: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00012088: mov       x20, x0
0001208c: mov       x0, x21
00012090: bl        #0x85d1c ; ->_objc_release
00012094: mov       x0, x22
00012098: bl        #0x85d1c ; ->_objc_release
0001209c: mov       x2, x20
000120a0: bl        #0x85f00 ; ->[_OBJC_CLASS_$_NSURL URLWithString:]
000120a4: mov       x29, x29
000120a8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000120ac: mov       x21, x0
000120b0: mov       x2, x0
000120b4: bl        #0x868a0 ; ->[_OBJC_CLASS_$_NSMutableURLRequest requestWithURL:]
000120b8: mov       x29, x29
000120bc: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
000120c0: mov       x22, x0
000120c4: mov       x0, x21
000120c8: bl        #0x85d1c ; ->_objc_release
000120cc: fmov      d0, #20.00000000
000120d0: mov       x0, x22
000120d4: bl        #0x88d40 ; ->objc_msgSend$setTimeoutInterval:
000120d8: adrp      x2, #0xa7000
000120dc: add       x2, x2, #0x818 ; @" POST"
000120e0: mov       x0, x22
000120e4: bl        #0x887a0 ; ->objc_msgSend$setHTTPMethod:
000120e8: adrp      x2, #0xa7000
000120ec: add       x2, x2, #0x838 ; @" application/json"
000120f0: adrp      x3, #0xa7000
000120f4: add       x3, x3, #0x858 ; @" Content-Type"
000120f8: mov       x0, x22
000120fc: bl        #0x88ea0 ; ->objc_msgSend$setValue:forHTTPHeaderField:
00012100: mov       x2, x28
00012104: mov       x3, #0
00012108: mov       x4, #0
0001210c: bl        #0x86500 ; ->[_OBJC_CLASS_$_NSJSONSerialization dataWithJSONObject:options:error:]
00012110: mov       x29, x29
00012114: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00012118: mov       x21, x0
0001211c: mov       x0, x22
00012120: mov       x2, x21
00012124: bl        #0x88780 ; ->objc_msgSend$setHTTPBody:
00012128: mov       x0, x21
0001212c: bl        #0x85d1c ; ->_objc_release
00012130: bl        #0x86a40 ; ->[_OBJC_CLASS_$_NSURLSession sharedSession]
00012134: mov       x29, x29
00012138: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
0001213c: mov       x21, x0
00012140: adrp      x3, #0xa0000
00012144: add       x3, x3, #0x480 ; GOT->__NSConcreteGlobalBlock
00012148: mov       x2, x22
0001214c: bl        #0x87460 ; ->objc_msgSend$dataTaskWithRequest:completionHandler:
00012150: mov       x29, x29
00012154: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00012158: mov       x23, x0
0001215c: bl        #0x88360 ; ->objc_msgSend$resume
00012160: mov       x0, x23
00012164: bl        #0x85d1c ; ->_objc_release
00012168: mov       x0, x21
0001216c: bl        #0x85d1c ; ->_objc_release
00012170: mov       x0, x22
00012174: bl        #0x85d1c ; ->_objc_release
00012178: mov       x0, x20
0001217c: bl        #0x85d1c ; ->_objc_release
00012180: mov       x0, x28
00012184: bl        #0x85d1c ; ->_objc_release
00012188: mov       x0, x27
0001218c: bl        #0x85d1c ; ->_objc_release
00012190: ldr       x20, [sp, #0x78]
00012194: mov       x0, x20
00012198: bl        #0x85d1c ; ->_objc_release
0001219c: mov       x0, x26
000121a0: bl        #0x85d1c ; ->_objc_release
000121a4: mov       x0, x25
000121a8: bl        #0x85d1c ; ->_objc_release
000121ac: mov       x0, x24
000121b0: bl        #0x85d1c ; ->_objc_release
000121b4: mov       x0, x19
000121b8: bl        #0x85d1c ; ->_objc_release
000121bc: ldur      x8, [x29, #-0x60]
000121c0: adrp      x9, #0xac000
000121c4: ldr       x9, [x9, #0xa58] ; "n"
000121c8: ldr       x9, [x9]
000121cc: cmp       x9, x8
000121d0: b.ne      #0x121f4
000121d4: ldp       x29, x30, [sp, #0x170]
000121d8: ldp       x20, x19, [sp, #0x160]
000121dc: ldp       x22, x21, [sp, #0x150]
000121e0: ldp       x24, x23, [sp, #0x140]
000121e4: ldp       x26, x25, [sp, #0x130]
000121e8: ldp       x28, x27, [sp, #0x120]
000121ec: add       sp, sp, #0x180
000121f0: ret       
000121f4: bl        #0x85aac ; ->___stack_chk_fail
000121f8: mov       x24, x0
000121fc: mov       x0, x23
00012200: bl        #0x85d1c ; ->_objc_release
00012204: b         #0x12214
00012208: b         #0x12210
0001220c: b         #0x123a4
00012210: mov       x24, x0
00012214: mov       x0, x21
00012218: bl        #0x85d1c ; ->_objc_release
0001221c: b         #0x123a8
00012220: mov       x24, x0
00012224: mov       x0, x21
00012228: b         #0x123ac
0001222c: mov       x24, x0
00012230: b         #0x123b0
00012234: mov       x24, x0
00012238: mov       x0, x21
0001223c: bl        #0x85d1c ; ->_objc_release
00012240: mov       x0, x22
00012244: b         #0x123b4
00012248: mov       x24, x0
0001224c: mov       x0, x23
00012250: bl        #0x85d1c ; ->_objc_release
00012254: b         #0x1225c
00012258: mov       x24, x0
0001225c: mov       x0, x21
00012260: bl        #0x85d1c ; ->_objc_release
00012264: b         #0x12318
00012268: mov       x24, x0
0001226c: b         #0x12330
00012270: mov       x24, x0
00012274: b         #0x12350
00012278: mov       x24, x0
0001227c: b         #0x12368
00012280: mov       x24, x0
00012284: b         #0x123c8
00012288: stp       x26, x24, [sp, #0x58]
0001228c: str       x25, [sp, #0x70]
00012290: mov       x24, x0
00012294: b         #0x123c8
00012298: stp       x26, x24, [sp, #0x58]
0001229c: str       x25, [sp, #0x70]
000122a0: mov       x24, x0
000122a4: b         #0x123d0
000122a8: str       x25, [sp, #0x70]
000122ac: str       x24, [sp, #0x60]
000122b0: mov       x24, x0
000122b4: mov       x0, x21
000122b8: bl        #0x85d1c ; ->_objc_release
000122bc: mov       x0, x20
000122c0: b         #0x123d4
000122c4: str       x25, [sp, #0x70]
000122c8: str       x24, [sp, #0x60]
000122cc: mov       x24, x0
000122d0: mov       x0, x20
000122d4: b         #0x123d4
000122d8: b         #0x122dc
000122dc: str       x25, [sp, #0x70]
000122e0: str       x24, [sp, #0x60]
000122e4: mov       x24, x0
000122e8: b         #0x123d8
000122ec: str       x24, [sp, #0x60]
000122f0: mov       x24, x0
000122f4: b         #0x123e0
000122f8: mov       x24, x0
000122fc: b         #0x123e8
00012300: mov       x24, x0
00012304: mov       x0, x22
00012308: b         #0x123b4
0001230c: mov       x24, x0
00012310: b         #0x123b8
00012314: mov       x24, x0
00012318: mov       x0, x25
0001231c: bl        #0x85d1c ; ->_objc_release
00012320: b         #0x12328
00012324: mov       x24, x0
00012328: mov       x0, x27
0001232c: bl        #0x85d1c ; ->_objc_release
00012330: mov       x0, x20
00012334: bl        #0x85d1c ; ->_objc_release
00012338: b         #0x12340
0001233c: mov       x24, x0
00012340: mov       x0, x26
00012344: bl        #0x85d1c ; ->_objc_release
00012348: ldr       x0, [sp, #0x28]
0001234c: bl        #0x85d1c ; ->_objc_release
00012350: ldr       x0, [sp, #0x30]
00012354: bl        #0x85d1c ; ->_objc_release
00012358: ldr       x0, [sp, #0x38]
0001235c: bl        #0x85d1c ; ->_objc_release
00012360: ldr       x0, [sp, #0x40]
00012364: bl        #0x85d1c ; ->_objc_release
00012368: ldr       x0, [sp, #0x48]
0001236c: bl        #0x85d1c ; ->_objc_release
00012370: ldr       x0, [sp, #0x50]
00012374: b         #0x123bc
00012378: mov       x24, x0
0001237c: b         #0x12348
00012380: mov       x24, x0
00012384: b         #0x12358
00012388: mov       x24, x0
0001238c: b         #0x12360
00012390: mov       x24, x0
00012394: ldr       x0, [sp, #0x50]
00012398: b         #0x123bc
0001239c: mov       x24, x0
000123a0: b         #0x123c0
000123a4: mov       x24, x0
000123a8: mov       x0, x22
000123ac: bl        #0x85d1c ; ->_objc_release
000123b0: mov       x0, x20
000123b4: bl        #0x85d1c ; ->_objc_release
000123b8: ldr       x0, [sp, #0x10]
000123bc: bl        #0x85d1c ; ->_objc_release
000123c0: ldr       x0, [sp, #0x68]
000123c4: bl        #0x85d1c ; ->_objc_release
000123c8: ldr       x0, [sp, #0x78]
000123cc: bl        #0x85d1c ; ->_objc_release
000123d0: ldr       x0, [sp, #0x58]
000123d4: bl        #0x85d1c ; ->_objc_release
000123d8: ldr       x0, [sp, #0x70]
000123dc: bl        #0x85d1c ; ->_objc_release
000123e0: ldr       x0, [sp, #0x60]
000123e4: bl        #0x85d1c ; ->_objc_release
000123e8: mov       x0, x19
000123ec: bl        #0x85d1c ; ->_objc_release
000123f0: mov       x0, x24
000123f4: bl        #0x85a94 ; ->__Unwind_Resume
000123f8: mov       x24, x0
000123fc: b         #0x123e8