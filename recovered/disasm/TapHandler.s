
; ===== FUNCTION 0x26af0 size=0x140 +[TapHandler showFloatWindow] =====
00026af0: stp       x20, x19, [sp, #-0x20]!
00026af4: stp       x29, x30, [sp, #0x10]
00026af8: add       x29, sp, #0x10
00026afc: bl        #0x86a00
00026b00: mov       x29, x29
00026b04: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00026b08: mov       x19, x0
00026b0c: bl        #0x87be0 ; ->objc_msgSend$isLicenseValid
00026b10: mov       x20, x0
00026b14: mov       x0, x19
00026b18: bl        #0x85d1c ; ->_objc_release
00026b1c: tbz       w20, #0, #0x26b54
00026b20: adrp      x20, #0x2d0000
00026b24: ldr       x0, [x20, #0x578]
00026b28: cbz       x0, #0x26be0
00026b2c: mov       w2, #0
00026b30: bl        #0x887c0 ; ->objc_msgSend$setHidden:
00026b34: ldr       x0, [x20, #0x578]
00026b38: bl        #0x89160 ; ->objc_msgSend$superview
00026b3c: mov       x29, x29
00026b40: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00026b44: mov       x19, x0
00026b48: ldr       x2, [x20, #0x578]
00026b4c: bl        #0x870a0 ; ->objc_msgSend$bringSubviewToFront:
00026b50: b         #0x26bd0
00026b54: adrp      x8, #0x2d0000
00026b58: ldrb      w8, [x8, #0x5d0]
00026b5c: cmp       w8, #1
00026b60: b.ne      #0x26b84
00026b64: adrp      x19, #0x2d0000
00026b68: ldr       x0, [x19, #0x4d0]
00026b6c: bl        #0x87ce0 ; ->objc_msgSend$length
00026b70: cbz       x0, #0x26b84
00026b74: ldr       x19, [x19, #0x4d0]
00026b78: mov       x0, x19
00026b7c: bl        #0x85d28 ; ->_objc_retain
00026b80: b         #0x26bb0
00026b84: bl        #0x86a20
00026b88: mov       x29, x29
00026b8c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00026b90: mov       x19, x0
00026b94: bl        #0x877e0 ; ->objc_msgSend$getRiderId
00026b98: mov       x29, x29
00026b9c: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00026ba0: mov       x20, x0
00026ba4: mov       x0, x19
00026ba8: bl        #0x85d1c ; ->_objc_release
00026bac: mov       x19, x20
00026bb0: bl        #0x86a00
00026bb4: mov       x29, x29
00026bb8: bl        #0x85d4c ; ->_objc_retainAutoreleasedReturnValue
00026bbc: mov       x20, x0
00026bc0: mov       x2, x19
00026bc4: bl        #0x88f40 ; ->objc_msgSend$showLicenseWindowWithRiderId:
00026bc8: mov       x0, x20
00026bcc: bl        #0x85d1c ; ->_objc_release
00026bd0: mov       x0, x19
00026bd4: ldp       x29, x30, [sp, #0x10]
00026bd8: ldp       x20, x19, [sp], #0x20
00026bdc: b         #0x85d1c ; ->_objc_release
00026be0: adrp      x0, #0xac000
00026be4: ldr       x0, [x0, #0xa60] ; "o"
00026be8: adrp      x1, #0xa1000
00026bec: add       x1, x1, #0xcd0 ; GOT->__NSConcreteGlobalBlock
00026bf0: ldp       x29, x30, [sp, #0x10]
00026bf4: ldp       x20, x19, [sp], #0x20
00026bf8: b         #0x85b60 ; ->_dispatch_async
00026bfc: b         #0x26c1c
00026c00: b         #0x26c1c
00026c04: mov       x1, x20
00026c08: mov       x20, x0
00026c0c: mov       x0, x1
00026c10: bl        #0x85d1c ; ->_objc_release
00026c14: b         #0x26c20
00026c18: b         #0x26c1c
00026c1c: mov       x20, x0
00026c20: mov       x0, x19
00026c24: bl        #0x85d1c ; ->_objc_release
00026c28: mov       x0, x20
00026c2c: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x26c30 size=0x58 +[TapHandler handleThreeFingerLongPress:] =====
00026c30: stp       x20, x19, [sp, #-0x20]!
00026c34: stp       x29, x30, [sp, #0x10]
00026c38: add       x29, sp, #0x10
00026c3c: mov       x19, x2
00026c40: mov       x20, x0
00026c44: mov       x0, x2
00026c48: bl        #0x85d28 ; ->_objc_retain
00026c4c: mov       x0, x19
00026c50: bl        #0x89000 ; ->objc_msgSend$state
00026c54: cmp       x0, #1
00026c58: b.ne      #0x26c64
00026c5c: mov       x0, x20
00026c60: bl        #0x88f00 ; ->objc_msgSend$showFloatWindow
00026c64: mov       x0, x19
00026c68: ldp       x29, x30, [sp, #0x10]
00026c6c: ldp       x20, x19, [sp], #0x20
00026c70: b         #0x85d1c ; ->_objc_release
00026c74: mov       x20, x0
00026c78: mov       x0, x19
00026c7c: bl        #0x85d1c ; ->_objc_release
00026c80: mov       x0, x20
00026c84: bl        #0x85a94 ; ->__Unwind_Resume

; ===== FUNCTION 0x26c88 size=0x30 +[TapHandler handleAcceptToolLabelTap] =====
00026c88: adrp      x8, #0x2d0000
00026c8c: ldr       x8, [x8, #0x638]
00026c90: cmp       x8, #2
00026c94: b.ne      #0x26c9c
00026c98: ret       
00026c9c: b         #0x88f00 ; ->objc_msgSend$showFloatWindow
00026ca0: adrp      x8, #0x2d0000
00026ca4: ldr       x8, [x8, #0x638]
00026ca8: cmp       x8, #2
00026cac: b.ne      #0x26cb4
00026cb0: b         #0x88f00 ; ->objc_msgSend$showFloatWindow
00026cb4: ret       