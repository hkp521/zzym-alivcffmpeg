
; ===== FUNCTION 0x2b1b8 size=0x34 +[HDDylibLoader load] =====
0002b1b8: stp       x29, x30, [sp, #-0x10]!
0002b1bc: mov       x29, sp
0002b1c0: bl        #0x8447c
0002b1c4: mov       x0, #0
0002b1c8: mov       w1, #0xca00
0002b1cc: movk      w1, #0x3b9a, lsl #16
0002b1d0: bl        #0x85b84 ; ->_dispatch_time
0002b1d4: adrp      x1, #0xac000
0002b1d8: ldr       x1, [x1, #0xa60] ; "o"
0002b1dc: adrp      x2, #0xa1000
0002b1e0: add       x2, x2, #0xb70 ; GOT->__NSConcreteGlobalBlock
0002b1e4: ldp       x29, x30, [sp], #0x10
0002b1e8: b         #0x85b54 ; ->_dispatch_after