
fsbl.elf:     file format elf32-littlearm


Disassembly of section .text:

00000000 <_vector_table>:
       0:	ea000049 	b	12c <_boot>
       4:	ea000025 	b	a0 <Undefined>
       8:	ea00002b 	b	bc <SVCHandler>
       c:	ea00003b 	b	100 <PrefetchAbortHandler>
      10:	ea000032 	b	e0 <DataAbortHandler>
      14:	e320f000 	nop	{0}
      18:	ea000000 	b	20 <IRQHandler>
      1c:	ea00000f 	b	60 <FIQHandler>

00000020 <IRQHandler>:
      20:	e92d500f 	push	{r0, r1, r2, r3, ip, lr}
      24:	ed2d0b10 	vpush	{d0-d7}
      28:	ed6d0b20 	vpush	{d16-d31}
      2c:	eef11a10 	vmrs	r1, fpscr
      30:	e52d1004 	push	{r1}		@ (str r1, [sp, #-4]!)
      34:	eef81a10 	vmrs	r1, fpexc
      38:	e52d1004 	push	{r1}		@ (str r1, [sp, #-4]!)
      3c:	eb000b7d 	bl	2e38 <IRQInterrupt>
      40:	e49d1004 	pop	{r1}		@ (ldr r1, [sp], #4)
      44:	eee81a10 	vmsr	fpexc, r1
      48:	e49d1004 	pop	{r1}		@ (ldr r1, [sp], #4)
      4c:	eee11a10 	vmsr	fpscr, r1
      50:	ecfd0b20 	vpop	{d16-d31}
      54:	ecbd0b10 	vpop	{d0-d7}
      58:	e8bd500f 	pop	{r0, r1, r2, r3, ip, lr}
      5c:	e25ef004 	subs	pc, lr, #4

00000060 <FIQHandler>:
      60:	e92d500f 	push	{r0, r1, r2, r3, ip, lr}
      64:	ed2d0b10 	vpush	{d0-d7}
      68:	ed6d0b20 	vpush	{d16-d31}
      6c:	eef11a10 	vmrs	r1, fpscr
      70:	e52d1004 	push	{r1}		@ (str r1, [sp, #-4]!)
      74:	eef81a10 	vmrs	r1, fpexc
      78:	e52d1004 	push	{r1}		@ (str r1, [sp, #-4]!)

0000007c <FIQLoop>:
      7c:	eb000b68 	bl	2e24 <FIQInterrupt>
      80:	e49d1004 	pop	{r1}		@ (ldr r1, [sp], #4)
      84:	eee81a10 	vmsr	fpexc, r1
      88:	e49d1004 	pop	{r1}		@ (ldr r1, [sp], #4)
      8c:	eee11a10 	vmsr	fpscr, r1
      90:	ecfd0b20 	vpop	{d16-d31}
      94:	ecbd0b10 	vpop	{d0-d7}
      98:	e8bd500f 	pop	{r0, r1, r2, r3, ip, lr}
      9c:	e25ef004 	subs	pc, lr, #4

000000a0 <Undefined>:
      a0:	e92d500f 	push	{r0, r1, r2, r3, ip, lr}
      a4:	e59f0074 	ldr	r0, [pc, #116]	@ 120 <L2CCTAGLatency+0xf>
      a8:	e24e1004 	sub	r1, lr, #4
      ac:	e5801000 	str	r1, [r0]
      b0:	eb000b65 	bl	2e4c <UndefinedException>
      b4:	e8bd500f 	pop	{r0, r1, r2, r3, ip, lr}
      b8:	e1b0f00e 	movs	pc, lr

000000bc <SVCHandler>:
      bc:	e92d500f 	push	{r0, r1, r2, r3, ip, lr}
      c0:	e3100020 	tst	r0, #32
      c4:	115e00b2 	ldrhne	r0, [lr, #-2]
      c8:	13c00cff 	bicne	r0, r0, #65280	@ 0xff00
      cc:	051e0004 	ldreq	r0, [lr, #-4]
      d0:	03c004ff 	biceq	r0, r0, #-16777216	@ 0xff000000
      d4:	eb000b61 	bl	2e60 <SWInterrupt>
      d8:	e8bd500f 	pop	{r0, r1, r2, r3, ip, lr}
      dc:	e1b0f00e 	movs	pc, lr

000000e0 <DataAbortHandler>:
      e0:	f57ff04f 	dsb	sy
      e4:	e92d500f 	push	{r0, r1, r2, r3, ip, lr}
      e8:	e59f0034 	ldr	r0, [pc, #52]	@ 124 <L2CCDataLatency+0x3>
      ec:	e24e1008 	sub	r1, lr, #8
      f0:	e5801000 	str	r1, [r0]
      f4:	eb000b5e 	bl	2e74 <DataAbortInterrupt>
      f8:	e8bd500f 	pop	{r0, r1, r2, r3, ip, lr}
      fc:	e25ef008 	subs	pc, lr, #8

00000100 <PrefetchAbortHandler>:
     100:	f57ff04f 	dsb	sy
     104:	e92d500f 	push	{r0, r1, r2, r3, ip, lr}
     108:	e59f0018 	ldr	r0, [pc, #24]	@ 128 <L2CCDataLatency+0x7>
     10c:	e24e1004 	sub	r1, lr, #4
     110:	e5801000 	str	r1, [r0]
     114:	eb000b5b 	bl	2e88 <PrefetchAbortInterrupt>
     118:	e8bd500f 	pop	{r0, r1, r2, r3, ip, lr}
     11c:	e25ef004 	subs	pc, lr, #4
     120:	00011428 	.word	0x00011428
     124:	00011430 	.word	0x00011430
     128:	0001142c 	.word	0x0001142c

0000012c <_boot>:
     12c:	ee101fb0 	mrc	15, 0, r1, cr0, cr0, {5}
     130:	e201100f 	and	r1, r1, #15
     134:	e3510000 	cmp	r1, #0
     138:	0a000000 	beq	140 <CheckEFUSE>
     13c:	ea00000d 	b	178 <OKToRun>

00000140 <CheckEFUSE>:
     140:	e59f02ec 	ldr	r0, [pc, #748]	@ 434 <finished+0x14>
     144:	e5901000 	ldr	r1, [r0]
     148:	e2111080 	ands	r1, r1, #128	@ 0x80
     14c:	0a000009 	beq	178 <OKToRun>
     150:	e59f02e0 	ldr	r0, [pc, #736]	@ 438 <finished+0x18>
     154:	e59f12e0 	ldr	r1, [pc, #736]	@ 43c <finished+0x1c>
     158:	e5801000 	str	r1, [r0]
     15c:	e59f02dc 	ldr	r0, [pc, #732]	@ 440 <finished+0x20>
     160:	e5901000 	ldr	r1, [r0]
     164:	e3811022 	orr	r1, r1, #34	@ 0x22
     168:	e5801000 	str	r1, [r0]
     16c:	e59f02d0 	ldr	r0, [pc, #720]	@ 444 <finished+0x24>
     170:	e59f12d0 	ldr	r1, [pc, #720]	@ 448 <finished+0x28>
     174:	e5801000 	str	r1, [r0]

00000178 <OKToRun>:
     178:	ee100f10 	mrc	15, 0, r0, cr0, cr0, {0}
     17c:	e200560f 	and	r5, r0, #15728640	@ 0xf00000
     180:	e200600f 	and	r6, r0, #15
     184:	e1866825 	orr	r6, r6, r5, lsr #16
     188:	e59f02bc 	ldr	r0, [pc, #700]	@ 44c <finished+0x2c>
     18c:	ee0c0f10 	mcr	15, 0, r0, cr12, cr0, {0}
     190:	e59f72b8 	ldr	r7, [pc, #696]	@ 450 <finished+0x30>
     194:	e59f62b8 	ldr	r6, [pc, #696]	@ 454 <finished+0x34>
     198:	e5876000 	str	r6, [r7]
     19c:	e3a00000 	mov	r0, #0
     1a0:	ee080f17 	mcr	15, 0, r0, cr8, cr7, {0}
     1a4:	ee070f15 	mcr	15, 0, r0, cr7, cr5, {0}
     1a8:	ee070fd5 	mcr	15, 0, r0, cr7, cr5, {6}
     1ac:	eb00007c 	bl	3a4 <invalidate_dcache>
     1b0:	ee110f10 	mrc	15, 0, r0, cr1, cr0, {0}
     1b4:	e3c00001 	bic	r0, r0, #1
     1b8:	ee010f10 	mcr	15, 0, r0, cr1, cr0, {0}
     1bc:	e10f0000 	mrs	r0, CPSR
     1c0:	e3e0101f 	mvn	r1, #31
     1c4:	e0012000 	and	r2, r1, r0
     1c8:	e3822012 	orr	r2, r2, #18
     1cc:	e129f002 	msr	CPSR_fc, r2
     1d0:	e59fd280 	ldr	sp, [pc, #640]	@ 458 <finished+0x38>
     1d4:	e3c22c02 	bic	r2, r2, #512	@ 0x200
     1d8:	e16ff002 	msr	SPSR_fsxc, r2
     1dc:	e10f0000 	mrs	r0, CPSR
     1e0:	e3e0101f 	mvn	r1, #31
     1e4:	e0012000 	and	r2, r1, r0
     1e8:	e3822013 	orr	r2, r2, #19
     1ec:	e129f002 	msr	CPSR_fc, r2
     1f0:	e59fd264 	ldr	sp, [pc, #612]	@ 45c <finished+0x3c>
     1f4:	e3c22c02 	bic	r2, r2, #512	@ 0x200
     1f8:	e16ff002 	msr	SPSR_fsxc, r2
     1fc:	e10f0000 	mrs	r0, CPSR
     200:	e3e0101f 	mvn	r1, #31
     204:	e0012000 	and	r2, r1, r0
     208:	e3822017 	orr	r2, r2, #23
     20c:	e129f002 	msr	CPSR_fc, r2
     210:	e59fd248 	ldr	sp, [pc, #584]	@ 460 <finished+0x40>
     214:	e3c22c02 	bic	r2, r2, #512	@ 0x200
     218:	e16ff002 	msr	SPSR_fsxc, r2
     21c:	e10f0000 	mrs	r0, CPSR
     220:	e3e0101f 	mvn	r1, #31
     224:	e0012000 	and	r2, r1, r0
     228:	e3822011 	orr	r2, r2, #17
     22c:	e129f002 	msr	CPSR_fc, r2
     230:	e59fd22c 	ldr	sp, [pc, #556]	@ 464 <finished+0x44>
     234:	e3c22c02 	bic	r2, r2, #512	@ 0x200
     238:	e16ff002 	msr	SPSR_fsxc, r2
     23c:	e10f0000 	mrs	r0, CPSR
     240:	e3e0101f 	mvn	r1, #31
     244:	e0012000 	and	r2, r1, r0
     248:	e382201b 	orr	r2, r2, #27
     24c:	e129f002 	msr	CPSR_fc, r2
     250:	e59fd210 	ldr	sp, [pc, #528]	@ 468 <finished+0x48>
     254:	e3c22c02 	bic	r2, r2, #512	@ 0x200
     258:	e16ff002 	msr	SPSR_fsxc, r2
     25c:	e10f0000 	mrs	r0, CPSR
     260:	e3e0101f 	mvn	r1, #31
     264:	e0012000 	and	r2, r1, r0
     268:	e382201f 	orr	r2, r2, #31
     26c:	e129f002 	msr	CPSR_fc, r2
     270:	e59fd1f4 	ldr	sp, [pc, #500]	@ 46c <finished+0x4c>
     274:	e59f71f4 	ldr	r7, [pc, #500]	@ 470 <finished+0x50>
     278:	e5970000 	ldr	r0, [r7]
     27c:	e3800001 	orr	r0, r0, #1
     280:	e5870000 	str	r0, [r7]
     284:	e59f01e8 	ldr	r0, [pc, #488]	@ 474 <finished+0x54>
     288:	e380005b 	orr	r0, r0, #91	@ 0x5b
     28c:	ee020f10 	mcr	15, 0, r0, cr2, cr0, {0}
     290:	e3e00000 	mvn	r0, #0
     294:	ee030f10 	mcr	15, 0, r0, cr3, cr0, {0}
     298:	e59f01d8 	ldr	r0, [pc, #472]	@ 478 <finished+0x58>
     29c:	ee010f10 	mcr	15, 0, r0, cr1, cr0, {0}
     2a0:	f57ff04f 	dsb	sy
     2a4:	f57ff06f 	isb	sy
     2a8:	ee110f30 	mrc	15, 0, r0, cr1, cr0, {1}
     2ac:	e3800040 	orr	r0, r0, #64	@ 0x40
     2b0:	e3800001 	orr	r0, r0, #1
     2b4:	ee010f30 	mcr	15, 0, r0, cr1, cr0, {1}
     2b8:	e59f01bc 	ldr	r0, [pc, #444]	@ 47c <finished+0x5c>
     2bc:	e3a01000 	mov	r1, #0
     2c0:	e5801000 	str	r1, [r0]
     2c4:	e59f01b4 	ldr	r0, [pc, #436]	@ 480 <finished+0x60>
     2c8:	e5901000 	ldr	r1, [r0]
     2cc:	e59f21b0 	ldr	r2, [pc, #432]	@ 484 <finished+0x64>
     2d0:	e1811002 	orr	r1, r1, r2
     2d4:	e5801000 	str	r1, [r0]
     2d8:	e59f01a8 	ldr	r0, [pc, #424]	@ 488 <finished+0x68>
     2dc:	e59f11a8 	ldr	r1, [pc, #424]	@ 48c <finished+0x6c>
     2e0:	e5801000 	str	r1, [r0]
     2e4:	e59f01a4 	ldr	r0, [pc, #420]	@ 490 <finished+0x70>
     2e8:	e59f11a4 	ldr	r1, [pc, #420]	@ 494 <finished+0x74>
     2ec:	e5801000 	str	r1, [r0]
     2f0:	e59f01a0 	ldr	r0, [pc, #416]	@ 498 <finished+0x78>
     2f4:	e59f2158 	ldr	r2, [pc, #344]	@ 454 <finished+0x34>
     2f8:	e5802000 	str	r2, [r0]
     2fc:	e59f0198 	ldr	r0, [pc, #408]	@ 49c <finished+0x7c>

00000300 <Sync>:
     300:	e5901000 	ldr	r1, [r0]
     304:	e3510000 	cmp	r1, #0
     308:	1afffffc 	bne	300 <Sync>
     30c:	e59f018c 	ldr	r0, [pc, #396]	@ 4a0 <finished+0x80>
     310:	e5901000 	ldr	r1, [r0]
     314:	e59f0188 	ldr	r0, [pc, #392]	@ 4a4 <finished+0x84>
     318:	e5801000 	str	r1, [r0]
     31c:	e59f0114 	ldr	r0, [pc, #276]	@ 438 <finished+0x18>
     320:	e59f1114 	ldr	r1, [pc, #276]	@ 43c <finished+0x1c>
     324:	e5801000 	str	r1, [r0]
     328:	e59f0178 	ldr	r0, [pc, #376]	@ 4a8 <finished+0x88>
     32c:	e59f1178 	ldr	r1, [pc, #376]	@ 4ac <finished+0x8c>
     330:	e5801000 	str	r1, [r0]
     334:	e59f0108 	ldr	r0, [pc, #264]	@ 444 <finished+0x24>
     338:	e59f1108 	ldr	r1, [pc, #264]	@ 448 <finished+0x28>
     33c:	e5801000 	str	r1, [r0]
     340:	e59f0134 	ldr	r0, [pc, #308]	@ 47c <finished+0x5c>
     344:	e5901000 	ldr	r1, [r0]
     348:	e3a02001 	mov	r2, #1
     34c:	e1811002 	orr	r1, r1, r2
     350:	e5801000 	str	r1, [r0]
     354:	e1a00000 	nop			@ (mov r0, r0)
     358:	ee111f50 	mrc	15, 0, r1, cr1, cr0, {2}
     35c:	e381160f 	orr	r1, r1, #15728640	@ 0xf00000
     360:	ee011f50 	mcr	15, 0, r1, cr1, cr0, {2}
     364:	eef81a10 	vmrs	r1, fpexc
     368:	e3811101 	orr	r1, r1, #1073741824	@ 0x40000000
     36c:	eee81a10 	vmsr	fpexc, r1
     370:	ee110f10 	mrc	15, 0, r0, cr1, cr0, {0}
     374:	e3800b02 	orr	r0, r0, #2048	@ 0x800
     378:	ee010f10 	mcr	15, 0, r0, cr1, cr0, {0}
     37c:	ee110f30 	mrc	15, 0, r0, cr1, cr0, {1}
     380:	e3800004 	orr	r0, r0, #4
     384:	e3800002 	orr	r0, r0, #2
     388:	ee010f30 	mcr	15, 0, r0, cr1, cr0, {1}
     38c:	e10f0000 	mrs	r0, CPSR
     390:	e3c00c01 	bic	r0, r0, #256	@ 0x100
     394:	e12ef000 	msr	CPSR_fsx, r0
     398:	ea000ea0 	b	3e20 <_start>
     39c:	e0000000 	and	r0, r0, r0
     3a0:	eafffffe 	b	3a0 <Sync+0xa0>

000003a4 <invalidate_dcache>:
     3a4:	ee300f30 	mrc	15, 1, r0, cr0, cr0, {1}
     3a8:	e2103407 	ands	r3, r0, #117440512	@ 0x7000000
     3ac:	e1a03ba3 	lsr	r3, r3, #23
     3b0:	0a00001a 	beq	420 <finished>
     3b4:	e3a0a000 	mov	sl, #0

000003b8 <loop1>:
     3b8:	e08a20aa 	add	r2, sl, sl, lsr #1
     3bc:	e1a01230 	lsr	r1, r0, r2
     3c0:	e2011007 	and	r1, r1, #7
     3c4:	e3510002 	cmp	r1, #2
     3c8:	ba000011 	blt	414 <skip>
     3cc:	ee40af10 	mcr	15, 2, sl, cr0, cr0, {0}
     3d0:	f57ff06f 	isb	sy
     3d4:	ee301f10 	mrc	15, 1, r1, cr0, cr0, {0}
     3d8:	e2012007 	and	r2, r1, #7
     3dc:	e2822004 	add	r2, r2, #4
     3e0:	e59f40c8 	ldr	r4, [pc, #200]	@ 4b0 <finished+0x90>
     3e4:	e01441a1 	ands	r4, r4, r1, lsr #3
     3e8:	e16f5f14 	clz	r5, r4
     3ec:	e59f70c0 	ldr	r7, [pc, #192]	@ 4b4 <finished+0x94>
     3f0:	e01776a1 	ands	r7, r7, r1, lsr #13

000003f4 <loop2>:
     3f4:	e1a09004 	mov	r9, r4

000003f8 <loop3>:
     3f8:	e18ab519 	orr	fp, sl, r9, lsl r5
     3fc:	e18bb217 	orr	fp, fp, r7, lsl r2
     400:	ee07bf56 	mcr	15, 0, fp, cr7, cr6, {2}
     404:	e2599001 	subs	r9, r9, #1
     408:	aafffffa 	bge	3f8 <loop3>
     40c:	e2577001 	subs	r7, r7, #1
     410:	aafffff7 	bge	3f4 <loop2>

00000414 <skip>:
     414:	e28aa002 	add	sl, sl, #2
     418:	e153000a 	cmp	r3, sl
     41c:	caffffe5 	bgt	3b8 <loop1>

00000420 <finished>:
     420:	e3a0a000 	mov	sl, #0
     424:	ee40af10 	mcr	15, 2, sl, cr0, cr0, {0}
     428:	f57ff04f 	dsb	sy
     42c:	f57ff06f 	isb	sy
     430:	e12fff1e 	bx	lr
     434:	f800d010 	.word	0xf800d010
     438:	f8000008 	.word	0xf8000008
     43c:	0000df0d 	.word	0x0000df0d
     440:	f8000244 	.word	0xf8000244
     444:	f8000004 	.word	0xf8000004
     448:	0000767b 	.word	0x0000767b
     44c:	00000000 	.word	0x00000000
     450:	f8f0000c 	.word	0xf8f0000c
     454:	0000ffff 	.word	0x0000ffff
     458:	ffffc000 	.word	0xffffc000
     45c:	ffffc800 	.word	0xffffc800
     460:	ffffcc00 	.word	0xffffcc00
     464:	ffffd000 	.word	0xffffd000
     468:	ffffd400 	.word	0xffffd400
     46c:	ffff6000 	.word	0xffff6000
     470:	f8f00000 	.word	0xf8f00000
     474:	0000c000 	.word	0x0000c000
     478:	00001005 	.word	0x00001005
     47c:	f8f02100 	.word	0xf8f02100
     480:	f8f02104 	.word	0xf8f02104
     484:	72360000 	.word	0x72360000
     488:	f8f02108 	.word	0xf8f02108
     48c:	00000111 	.word	0x00000111
     490:	f8f0210c 	.word	0xf8f0210c
     494:	00000121 	.word	0x00000121
     498:	f8f0277c 	.word	0xf8f0277c
     49c:	f8f02730 	.word	0xf8f02730
     4a0:	f8f0221c 	.word	0xf8f0221c
     4a4:	f8f02220 	.word	0xf8f02220
     4a8:	f8000a1c 	.word	0xf8000a1c
     4ac:	00020202 	.word	0x00020202
     4b0:	000003ff 	.word	0x000003ff
     4b4:	00007fff 	.word	0x00007fff

000004b8 <deregister_tm_clones>:
     4b8:	f248 6030 	movw	r0, #34352	@ 0x8630
     4bc:	f2c0 0000 	movt	r0, #0
     4c0:	f248 6330 	movw	r3, #34352	@ 0x8630
     4c4:	f2c0 0300 	movt	r3, #0
     4c8:	4283      	cmp	r3, r0
     4ca:	d005      	beq.n	4d8 <deregister_tm_clones+0x20>
     4cc:	f240 0300 	movw	r3, #0
     4d0:	f2c0 0300 	movt	r3, #0
     4d4:	b103      	cbz	r3, 4d8 <deregister_tm_clones+0x20>
     4d6:	4718      	bx	r3
     4d8:	4770      	bx	lr
     4da:	bf00      	nop

000004dc <register_tm_clones>:
     4dc:	f248 6030 	movw	r0, #34352	@ 0x8630
     4e0:	f2c0 0000 	movt	r0, #0
     4e4:	f248 6330 	movw	r3, #34352	@ 0x8630
     4e8:	f2c0 0300 	movt	r3, #0
     4ec:	1a1b      	subs	r3, r3, r0
     4ee:	0fd9      	lsrs	r1, r3, #31
     4f0:	eb01 01a3 	add.w	r1, r1, r3, asr #2
     4f4:	1049      	asrs	r1, r1, #1
     4f6:	d005      	beq.n	504 <register_tm_clones+0x28>
     4f8:	f240 0300 	movw	r3, #0
     4fc:	f2c0 0300 	movt	r3, #0
     500:	b103      	cbz	r3, 504 <register_tm_clones+0x28>
     502:	4718      	bx	r3
     504:	4770      	bx	lr
     506:	bf00      	nop

00000508 <__do_global_dtors_aux>:
     508:	b510      	push	{r4, lr}
     50a:	f241 0440 	movw	r4, #4160	@ 0x1040
     50e:	f2c0 0401 	movt	r4, #1
     512:	7823      	ldrb	r3, [r4, #0]
     514:	b973      	cbnz	r3, 534 <__do_global_dtors_aux+0x2c>
     516:	f7ff ffcf 	bl	4b8 <deregister_tm_clones>
     51a:	f240 0300 	movw	r3, #0
     51e:	f2c0 0300 	movt	r3, #0
     522:	b12b      	cbz	r3, 530 <__do_global_dtors_aux+0x28>
     524:	f248 6030 	movw	r0, #34352	@ 0x8630
     528:	f2c0 0000 	movt	r0, #0
     52c:	f3af 8000 	nop.w
     530:	2301      	movs	r3, #1
     532:	7023      	strb	r3, [r4, #0]
     534:	bd10      	pop	{r4, pc}
     536:	bf00      	nop

00000538 <frame_dummy>:
     538:	b508      	push	{r3, lr}
     53a:	f240 0300 	movw	r3, #0
     53e:	f2c0 0300 	movt	r3, #0
     542:	b14b      	cbz	r3, 558 <frame_dummy+0x20>
     544:	f241 0144 	movw	r1, #4164	@ 0x1044
     548:	f2c0 0101 	movt	r1, #1
     54c:	f248 6030 	movw	r0, #34352	@ 0x8630
     550:	f2c0 0000 	movt	r0, #0
     554:	f3af 8000 	nop.w
     558:	e8bd 4008 	ldmia.w	sp!, {r3, lr}
     55c:	e7be      	b.n	4dc <register_tm_clones>
     55e:	bf00      	nop

00000560 <FsblHookBeforeBitstreamDload>:
     560:	e3a00000 	mov	r0, #0
     564:	e12fff1e 	bx	lr

00000568 <FsblHookAfterBitstreamDload>:
     568:	e3a00000 	mov	r0, #0
     56c:	e12fff1e 	bx	lr

00000570 <FsblHookBeforeHandoff>:
     570:	e3a00000 	mov	r0, #0
     574:	e12fff1e 	bx	lr

00000578 <FsblHookFallback>:
     578:	eafffffe 	b	578 <FsblHookFallback>

0000057c <GetPartitionHeaderInfo>:
     57c:	e92d4030 	push	{r4, r5, lr}
     580:	e301405c 	movw	r4, #4188	@ 0x105c
     584:	e3404001 	movt	r4, #1
     588:	e24dd00c 	sub	sp, sp, #12
     58c:	e1a05000 	mov	r5, r0
     590:	e3a02004 	mov	r2, #4
     594:	e5943004 	ldr	r3, [r4, #4]
     598:	e1a01004 	mov	r1, r4
     59c:	e2800040 	add	r0, r0, #64	@ 0x40
     5a0:	e12fff33 	blx	r3
     5a4:	e3500000 	cmp	r0, #0
     5a8:	1a00001f 	bne	62c <GetPartitionHeaderInfo+0xb0>
     5ac:	e3a02004 	mov	r2, #4
     5b0:	e5943004 	ldr	r3, [r4, #4]
     5b4:	e08d1002 	add	r1, sp, r2
     5b8:	e285009c 	add	r0, r5, #156	@ 0x9c
     5bc:	e12fff33 	blx	r3
     5c0:	e3500000 	cmp	r0, #0
     5c4:	1a000018 	bne	62c <GetPartitionHeaderInfo+0xb0>
     5c8:	e59d1004 	ldr	r1, [sp, #4]
     5cc:	e3a02d0e 	mov	r2, #896	@ 0x380
     5d0:	e5943004 	ldr	r3, [r4, #4]
     5d4:	e0850001 	add	r0, r5, r1
     5d8:	e2841008 	add	r1, r4, #8
     5dc:	e58d0004 	str	r0, [sp, #4]
     5e0:	e12fff33 	blx	r3
     5e4:	e250c000 	subs	ip, r0, #0
     5e8:	1a00000f 	bne	62c <GetPartitionHeaderInfo+0xb0>
     5ec:	e2841040 	add	r1, r4, #64	@ 0x40
     5f0:	e5913004 	ldr	r3, [r1, #4]
     5f4:	e3730001 	cmn	r3, #1
     5f8:	1a00000e 	bne	638 <GetPartitionHeaderInfo+0xbc>
     5fc:	e241303c 	sub	r3, r1, #60	@ 0x3c
     600:	e5b32004 	ldr	r2, [r3, #4]!
     604:	e3520000 	cmp	r2, #0
     608:	1a00000a 	bne	638 <GetPartitionHeaderInfo+0xbc>
     60c:	e1510003 	cmp	r1, r3
     610:	1afffffa 	bne	600 <GetPartitionHeaderInfo+0x84>
     614:	e35c0001 	cmp	ip, #1
     618:	83a00000 	movhi	r0, #0
     61c:	93a00001 	movls	r0, #1
     620:	e584c388 	str	ip, [r4, #904]	@ 0x388
     624:	e28dd00c 	add	sp, sp, #12
     628:	e8bd8030 	pop	{r4, r5, pc}
     62c:	e3a00001 	mov	r0, #1
     630:	e28dd00c 	add	sp, sp, #12
     634:	e8bd8030 	pop	{r4, r5, pc}
     638:	e28cc001 	add	ip, ip, #1
     63c:	e2811040 	add	r1, r1, #64	@ 0x40
     640:	e35c000e 	cmp	ip, #14
     644:	1affffe9 	bne	5f0 <GetPartitionHeaderInfo+0x74>
     648:	e3a00001 	mov	r0, #1
     64c:	eafffff3 	b	620 <GetPartitionHeaderInfo+0xa4>

00000650 <GetPartitionHeaderStartAddr>:
     650:	e301305c 	movw	r3, #4188	@ 0x105c
     654:	e3a02004 	mov	r2, #4
     658:	e3403001 	movt	r3, #1
     65c:	e92d4010 	push	{r4, lr}
     660:	e5933004 	ldr	r3, [r3, #4]
     664:	e280009c 	add	r0, r0, #156	@ 0x9c
     668:	e12fff33 	blx	r3
     66c:	e2500000 	subs	r0, r0, #0
     670:	13a00001 	movne	r0, #1
     674:	e8bd8010 	pop	{r4, pc}

00000678 <GetImageHeaderStartAddr>:
     678:	e301305c 	movw	r3, #4188	@ 0x105c
     67c:	e3a02004 	mov	r2, #4
     680:	e3403001 	movt	r3, #1
     684:	e92d4010 	push	{r4, lr}
     688:	e5933004 	ldr	r3, [r3, #4]
     68c:	e2800098 	add	r0, r0, #152	@ 0x98
     690:	e12fff33 	blx	r3
     694:	e2500000 	subs	r0, r0, #0
     698:	13a00001 	movne	r0, #1
     69c:	e8bd8010 	pop	{r4, pc}

000006a0 <GetFsblLength>:
     6a0:	e301305c 	movw	r3, #4188	@ 0x105c
     6a4:	e3a02004 	mov	r2, #4
     6a8:	e3403001 	movt	r3, #1
     6ac:	e92d4010 	push	{r4, lr}
     6b0:	e5933004 	ldr	r3, [r3, #4]
     6b4:	e2800040 	add	r0, r0, #64	@ 0x40
     6b8:	e12fff33 	blx	r3
     6bc:	e2500000 	subs	r0, r0, #0
     6c0:	13a00001 	movne	r0, #1
     6c4:	e8bd8010 	pop	{r4, pc}

000006c8 <LoadPartitionsHeaderInfo>:
     6c8:	e301305c 	movw	r3, #4188	@ 0x105c
     6cc:	e3a02d0e 	mov	r2, #896	@ 0x380
     6d0:	e3403001 	movt	r3, #1
     6d4:	e92d4010 	push	{r4, lr}
     6d8:	e5933004 	ldr	r3, [r3, #4]
     6dc:	e12fff33 	blx	r3
     6e0:	e2500000 	subs	r0, r0, #0
     6e4:	13a00001 	movne	r0, #1
     6e8:	e8bd8010 	pop	{r4, pc}

000006ec <HeaderDump>:
     6ec:	e12fff1e 	bx	lr

000006f0 <GetPartitionCount>:
     6f0:	e1a01000 	mov	r1, r0
     6f4:	e3a00000 	mov	r0, #0
     6f8:	e2811038 	add	r1, r1, #56	@ 0x38
     6fc:	e5913004 	ldr	r3, [r1, #4]
     700:	e3730001 	cmn	r3, #1
     704:	1a000006 	bne	724 <GetPartitionCount+0x34>
     708:	e241303c 	sub	r3, r1, #60	@ 0x3c
     70c:	ea000001 	b	718 <GetPartitionCount+0x28>
     710:	e1530001 	cmp	r3, r1
     714:	012fff1e 	bxeq	lr
     718:	e5b32004 	ldr	r2, [r3, #4]!
     71c:	e3520000 	cmp	r2, #0
     720:	0afffffa 	beq	710 <GetPartitionCount+0x20>
     724:	e2800001 	add	r0, r0, #1
     728:	e2811040 	add	r1, r1, #64	@ 0x40
     72c:	e350000e 	cmp	r0, #14
     730:	1afffff1 	bne	6fc <GetPartitionCount+0xc>
     734:	e12fff1e 	bx	lr

00000738 <IsLastPartition>:
     738:	e590303c 	ldr	r3, [r0, #60]	@ 0x3c
     73c:	e3730001 	cmn	r3, #1
     740:	1a000007 	bne	764 <IsLastPartition+0x2c>
     744:	e2403004 	sub	r3, r0, #4
     748:	e2802038 	add	r2, r0, #56	@ 0x38
     74c:	ea000001 	b	758 <IsLastPartition+0x20>
     750:	e1530002 	cmp	r3, r2
     754:	012fff1e 	bxeq	lr
     758:	e5b30004 	ldr	r0, [r3, #4]!
     75c:	e3500000 	cmp	r0, #0
     760:	0afffffa 	beq	750 <IsLastPartition+0x18>
     764:	e3a00001 	mov	r0, #1
     768:	e12fff1e 	bx	lr

0000076c <ValidateHeader>:
     76c:	e2403004 	sub	r3, r0, #4
     770:	e280c03c 	add	ip, r0, #60	@ 0x3c
     774:	e1a02003 	mov	r2, r3
     778:	e5b21004 	ldr	r1, [r2, #4]!
     77c:	e3510000 	cmp	r1, #0
     780:	1a000003 	bne	794 <ValidateHeader+0x28>
     784:	e152000c 	cmp	r2, ip
     788:	1afffffa 	bne	778 <ValidateHeader+0xc>
     78c:	e3a00001 	mov	r0, #1
     790:	e12fff1e 	bx	lr
     794:	e280c038 	add	ip, r0, #56	@ 0x38
     798:	e3a02000 	mov	r2, #0
     79c:	e5b31004 	ldr	r1, [r3, #4]!
     7a0:	e153000c 	cmp	r3, ip
     7a4:	e0822001 	add	r2, r2, r1
     7a8:	1afffffb 	bne	79c <ValidateHeader+0x30>
     7ac:	e590303c 	ldr	r3, [r0, #60]	@ 0x3c
     7b0:	e1e02002 	mvn	r2, r2
     7b4:	e1520003 	cmp	r2, r3
     7b8:	1afffff3 	bne	78c <ValidateHeader+0x20>
     7bc:	e5900000 	ldr	r0, [r0]
     7c0:	e3500101 	cmp	r0, #1073741824	@ 0x40000000
     7c4:	93a00000 	movls	r0, #0
     7c8:	83a00001 	movhi	r0, #1
     7cc:	e12fff1e 	bx	lr

000007d0 <IsEmptyHeader>:
     7d0:	e2403004 	sub	r3, r0, #4
     7d4:	e280203c 	add	r2, r0, #60	@ 0x3c
     7d8:	ea000001 	b	7e4 <IsEmptyHeader+0x14>
     7dc:	e1530002 	cmp	r3, r2
     7e0:	012fff1e 	bxeq	lr
     7e4:	e5b30004 	ldr	r0, [r3, #4]!
     7e8:	e3500000 	cmp	r0, #0
     7ec:	0afffffa 	beq	7dc <IsEmptyHeader+0xc>
     7f0:	e3a00001 	mov	r0, #1
     7f4:	e12fff1e 	bx	lr

000007f8 <ValidatePartitionHeaderChecksum>:
     7f8:	e3a02000 	mov	r2, #0
     7fc:	e2403004 	sub	r3, r0, #4
     800:	e280c038 	add	ip, r0, #56	@ 0x38
     804:	e5b31004 	ldr	r1, [r3, #4]!
     808:	e153000c 	cmp	r3, ip
     80c:	e0822001 	add	r2, r2, r1
     810:	1afffffb 	bne	804 <_SUPERVISOR_STACK_SIZE+0x4>
     814:	e590003c 	ldr	r0, [r0, #60]	@ 0x3c
     818:	e1e02002 	mvn	r2, r2
     81c:	e0500002 	subs	r0, r0, r2
     820:	13a00001 	movne	r0, #1
     824:	e12fff1e 	bx	lr

00000828 <PartitionMove>:
     828:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
     82c:	e3016401 	movw	r6, #5121	@ 0x1401
     830:	e3406001 	movt	r6, #1
     834:	e5913014 	ldr	r3, [r1, #20]
     838:	e301405c 	movw	r4, #4188	@ 0x105c
     83c:	e24dd008 	sub	sp, sp, #8
     840:	e5d62000 	ldrb	r2, [r6]
     844:	e3404001 	movt	r4, #1
     848:	e591800c 	ldr	r8, [r1, #12]
     84c:	e1a05001 	mov	r5, r1
     850:	e0800103 	add	r0, r0, r3, lsl #2
     854:	e5917000 	ldr	r7, [r1]
     858:	e3520000 	cmp	r2, #0
     85c:	e5919004 	ldr	r9, [r1, #4]
     860:	130133f8 	movwne	r3, #5112	@ 0x13f8
     864:	13403001 	movtne	r3, #1
     868:	15933000 	ldrne	r3, [r3]
     86c:	10800003 	addne	r0, r0, r3
     870:	e5d4338c 	ldrb	r3, [r4, #908]	@ 0x38c
     874:	e253a000 	subs	sl, r3, #0
     878:	e5d4338d 	ldrb	r3, [r4, #909]	@ 0x38d
     87c:	13a0a001 	movne	sl, #1
     880:	e3530000 	cmp	r3, #0
     884:	1a000010 	bne	8cc <PartitionMove+0xa4>
     888:	e5d4338e 	ldrb	r3, [r4, #910]	@ 0x38e
     88c:	e3530000 	cmp	r3, #0
     890:	1a00000d 	bne	8cc <PartitionMove+0xa4>
     894:	e3520000 	cmp	r2, #0
     898:	e5d43390 	ldrb	r3, [r4, #912]	@ 0x390
     89c:	0a000012 	beq	8ec <PartitionMove+0xc4>
     8a0:	e5d43390 	ldrb	r3, [r4, #912]	@ 0x390
     8a4:	e3530000 	cmp	r3, #0
     8a8:	0a00002a 	beq	958 <PartitionMove+0x130>
     8ac:	e5d4238d 	ldrb	r2, [r4, #909]	@ 0x38d
     8b0:	e5d4338e 	ldrb	r3, [r4, #910]	@ 0x38e
     8b4:	e1922003 	orrs	r2, r2, r3
     8b8:	0a00003e 	beq	9b8 <PartitionMove+0x190>
     8bc:	e3a08601 	mov	r8, #1048576	@ 0x100000
     8c0:	e3a02000 	mov	r2, #0
     8c4:	e1a01008 	mov	r1, r8
     8c8:	ea000027 	b	96c <PartitionMove+0x144>
     8cc:	e5d4338f 	ldrb	r3, [r4, #911]	@ 0x38f
     8d0:	e5957008 	ldr	r7, [r5, #8]
     8d4:	e3530000 	cmp	r3, #0
     8d8:	e5d43390 	ldrb	r3, [r4, #912]	@ 0x390
     8dc:	13a0a000 	movne	sl, #0
     8e0:	e3520000 	cmp	r2, #0
     8e4:	e1a09007 	mov	r9, r7
     8e8:	1affffec 	bne	8a0 <PartitionMove+0x78>
     8ec:	e3530000 	cmp	r3, #0
     8f0:	e1a02107 	lsl	r2, r7, #2
     8f4:	13a08601 	movne	r8, #1048576	@ 0x100000
     8f8:	e5943004 	ldr	r3, [r4, #4]
     8fc:	e1a01008 	mov	r1, r8
     900:	e12fff33 	blx	r3
     904:	e2502000 	subs	r2, r0, #0
     908:	1a00001e 	bne	988 <PartitionMove+0x160>
     90c:	e5d63000 	ldrb	r3, [r6]
     910:	e5d41390 	ldrb	r1, [r4, #912]	@ 0x390
     914:	e3530000 	cmp	r3, #0
     918:	1a000033 	bne	9ec <PartitionMove+0x1c4>
     91c:	e5d4038f 	ldrb	r0, [r4, #911]	@ 0x38f
     920:	e3500000 	cmp	r0, #0
     924:	03a03000 	moveq	r3, #0
     928:	120a3001 	andne	r3, sl, #1
     92c:	e3530000 	cmp	r3, #0
     930:	1a000027 	bne	9d4 <PartitionMove+0x1ac>
     934:	e3510000 	cmp	r1, #0
     938:	0a000003 	beq	94c <PartitionMove+0x124>
     93c:	e5d4338d 	ldrb	r3, [r4, #909]	@ 0x38d
     940:	e5d4238e 	ldrb	r2, [r4, #910]	@ 0x38e
     944:	e1933002 	orrs	r3, r3, r2
     948:	0a000011 	beq	994 <PartitionMove+0x16c>
     94c:	e3a00000 	mov	r0, #0
     950:	e28dd008 	add	sp, sp, #8
     954:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
     958:	e5d4338f 	ldrb	r3, [r4, #911]	@ 0x38f
     95c:	e3530000 	cmp	r3, #0
     960:	0afffff9 	beq	94c <PartitionMove+0x124>
     964:	e1a0200a 	mov	r2, sl
     968:	e1a01008 	mov	r1, r8
     96c:	e58d2000 	str	r2, [sp]
     970:	e1a03009 	mov	r3, r9
     974:	e1a02007 	mov	r2, r7
     978:	eb000797 	bl	27dc <PcapDataTransfer>
     97c:	e3500000 	cmp	r0, #0
     980:	05d41390 	ldrbeq	r1, [r4, #912]	@ 0x390
     984:	0affffea 	beq	934 <PartitionMove+0x10c>
     988:	e3a00001 	mov	r0, #1
     98c:	e28dd008 	add	sp, sp, #8
     990:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
     994:	e5d4c38c 	ldrb	ip, [r4, #908]	@ 0x38c
     998:	e1a00008 	mov	r0, r8
     99c:	e1c520d0 	ldrd	r2, [r5]
     9a0:	e595100c 	ldr	r1, [r5, #12]
     9a4:	e58dc000 	str	ip, [sp]
     9a8:	eb0007c3 	bl	28bc <PcapLoadPartition>
     9ac:	e2500000 	subs	r0, r0, #0
     9b0:	13a00001 	movne	r0, #1
     9b4:	eaffffe5 	b	950 <PartitionMove+0x128>
     9b8:	e5d4338f 	ldrb	r3, [r4, #911]	@ 0x38f
     9bc:	e3530000 	cmp	r3, #0
     9c0:	01a08000 	moveq	r8, r0
     9c4:	0affffdc 	beq	93c <PartitionMove+0x114>
     9c8:	e3a08601 	mov	r8, #1048576	@ 0x100000
     9cc:	e1a01008 	mov	r1, r8
     9d0:	eaffffe5 	b	96c <PartitionMove+0x144>
     9d4:	e3510000 	cmp	r1, #0
     9d8:	e1a00008 	mov	r0, r8
     9dc:	1afffff9 	bne	9c8 <PartitionMove+0x1a0>
     9e0:	e1a01008 	mov	r1, r8
     9e4:	e3a02001 	mov	r2, #1
     9e8:	eaffffdf 	b	96c <PartitionMove+0x144>
     9ec:	e1a00008 	mov	r0, r8
     9f0:	eaffffaa 	b	8a0 <PartitionMove+0x78>

000009f4 <DecryptPartition>:
     9f4:	e52de004 	push	{lr}		@ (str lr, [sp, #-4]!)
     9f8:	e3a0c001 	mov	ip, #1
     9fc:	e24dd00c 	sub	sp, sp, #12
     a00:	e1a03001 	mov	r3, r1
     a04:	e1a01000 	mov	r1, r0
     a08:	e58dc000 	str	ip, [sp]
     a0c:	eb000772 	bl	27dc <PcapDataTransfer>
     a10:	e2500000 	subs	r0, r0, #0
     a14:	13a00001 	movne	r0, #1
     a18:	e28dd00c 	add	sp, sp, #12
     a1c:	e49df004 	pop	{pc}		@ (ldr pc, [sp], #4)

00000a20 <ValidateParition>:
     a20:	e301305c 	movw	r3, #4188	@ 0x105c
     a24:	e92d40f0 	push	{r4, r5, r6, r7, lr}
     a28:	e3403001 	movt	r3, #1
     a2c:	e24dd024 	sub	sp, sp, #36	@ 0x24
     a30:	e1a06000 	mov	r6, r0
     a34:	e1a07001 	mov	r7, r1
     a38:	e1a00002 	mov	r0, r2
     a3c:	e5933004 	ldr	r3, [r3, #4]
     a40:	e3a02010 	mov	r2, #16
     a44:	e1a0100d 	mov	r1, sp
     a48:	e12fff33 	blx	r3
     a4c:	e2505000 	subs	r5, r0, #0
     a50:	1a000010 	bne	a98 <ValidateParition+0x78>
     a54:	e28d4010 	add	r4, sp, #16
     a58:	e1a01007 	mov	r1, r7
     a5c:	e1a00006 	mov	r0, r6
     a60:	e1a03005 	mov	r3, r5
     a64:	e1a02004 	mov	r2, r4
     a68:	eb0005f9 	bl	2254 <md5>
     a6c:	e1a0100d 	mov	r1, sp
     a70:	e1a0c004 	mov	ip, r4
     a74:	e4d10001 	ldrb	r0, [r1], #1
     a78:	e4dce001 	ldrb	lr, [ip], #1
     a7c:	e150000e 	cmp	r0, lr
     a80:	1a000004 	bne	a98 <ValidateParition+0x78>
     a84:	e1510004 	cmp	r1, r4
     a88:	1afffff9 	bne	a74 <ValidateParition+0x54>
     a8c:	e1a00005 	mov	r0, r5
     a90:	e28dd024 	add	sp, sp, #36	@ 0x24
     a94:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
     a98:	e3a05001 	mov	r5, #1
     a9c:	e1a00005 	mov	r0, r5
     aa0:	e28dd024 	add	sp, sp, #36	@ 0x24
     aa4:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

00000aa8 <LoadBootImage>:
     aa8:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
     aac:	e30153f4 	movw	r5, #5108	@ 0x13f4
     ab0:	e301405c 	movw	r4, #4188	@ 0x105c
     ab4:	e3a03000 	mov	r3, #0
     ab8:	e3404001 	movt	r4, #1
     abc:	e3405001 	movt	r5, #1
     ac0:	e24dd024 	sub	sp, sp, #36	@ 0x24
     ac4:	e5c43391 	strb	r3, [r4, #913]	@ 0x391
     ac8:	e5c43392 	strb	r3, [r4, #914]	@ 0x392
     acc:	e3a0233e 	mov	r2, #-134217728	@ 0xf8000000
     ad0:	e5953000 	ldr	r3, [r5]
     ad4:	e5921258 	ldr	r1, [r2, #600]	@ 0x258
     ad8:	e3530000 	cmp	r3, #0
     adc:	1a0000f2 	bne	eac <LoadBootImage+0x404>
     ae0:	e201320f 	and	r3, r1, #-268435456	@ 0xf0000000
     ae4:	e353020f 	cmp	r3, #-268435456	@ 0xf0000000
     ae8:	e3e03000 	mvn	r3, #0
     aec:	03c1120f 	biceq	r1, r1, #-268435456	@ 0xf0000000
     af0:	05821258 	streq	r1, [r2, #600]	@ 0x258
     af4:	e5133007 	ldr	r3, [r3, #-7]
     af8:	e58d3010 	str	r3, [sp, #16]
     afc:	e59d0010 	ldr	r0, [sp, #16]
     b00:	ebfffe9d 	bl	57c <GetPartitionHeaderInfo>
     b04:	e3500000 	cmp	r0, #0
     b08:	1a0000f3 	bne	edc <LoadBootImage+0x434>
     b0c:	e5953000 	ldr	r3, [r5]
     b10:	e3530001 	cmp	r3, #1
     b14:	9a000004 	bls	b2c <LoadBootImage+0x84>
     b18:	e3a03a0d 	mov	r3, #53248	@ 0xd000
     b1c:	e34f3800 	movt	r3, #63488	@ 0xf800
     b20:	e5933010 	ldr	r3, [r3, #16]
     b24:	e3130b01 	tst	r3, #1024	@ 0x400
     b28:	1a0000f8 	bne	f10 <LoadBootImage+0x468>
     b2c:	e5943388 	ldr	r3, [r4, #904]	@ 0x388
     b30:	e3530001 	cmp	r3, #1
     b34:	93a03000 	movls	r3, #0
     b38:	958d3008 	strls	r3, [sp, #8]
     b3c:	9a0000a3 	bls	dd0 <LoadBootImage+0x328>
     b40:	e3011404 	movw	r1, #5124	@ 0x1404
     b44:	e3a02000 	mov	r2, #0
     b48:	e3401001 	movt	r1, #1
     b4c:	e59f53cc 	ldr	r5, [pc, #972]	@ f20 <LoadBootImage+0x478>
     b50:	e3a0a002 	mov	sl, #2
     b54:	e58d2008 	str	r2, [sp, #8]
     b58:	e58d200c 	str	r2, [sp, #12]
     b5c:	e58d1018 	str	r1, [sp, #24]
     b60:	ea00006f 	b	d24 <LoadBootImage+0x27c>
     b64:	e599b058 	ldr	fp, [r9, #88]	@ 0x58
     b68:	e5997044 	ldr	r7, [r9, #68]	@ 0x44
     b6c:	e5998040 	ldr	r8, [r9, #64]	@ 0x40
     b70:	e21b1803 	ands	r1, fp, #196608	@ 0x30000
     b74:	e599604c 	ldr	r6, [r9, #76]	@ 0x4c
     b78:	1a000064 	bne	d10 <LoadBootImage+0x268>
     b7c:	e5992060 	ldr	r2, [r9, #96]	@ 0x60
     b80:	e31b0020 	tst	fp, #32
     b84:	e5993050 	ldr	r3, [r9, #80]	@ 0x50
     b88:	e58d2014 	str	r2, [sp, #20]
     b8c:	e5992048 	ldr	r2, [r9, #72]	@ 0x48
     b90:	e1a09002 	mov	r9, r2
     b94:	0a000006 	beq	bb4 <LoadBootImage+0x10c>
     b98:	e5d42392 	ldrb	r2, [r4, #914]	@ 0x392
     b9c:	e5c4138f 	strb	r1, [r4, #911]	@ 0x38f
     ba0:	e3520001 	cmp	r2, #1
     ba4:	e3a02001 	mov	r2, #1
     ba8:	e5c42390 	strb	r2, [r4, #912]	@ 0x390
     bac:	e5c42391 	strb	r2, [r4, #913]	@ 0x391
     bb0:	0a0000cd 	beq	eec <LoadBootImage+0x444>
     bb4:	e31b0010 	tst	fp, #16
     bb8:	13a02001 	movne	r2, #1
     bbc:	15c4238f 	strbne	r2, [r4, #911]	@ 0x38f
     bc0:	15c42392 	strbne	r2, [r4, #914]	@ 0x392
     bc4:	13a02000 	movne	r2, #0
     bc8:	15c42390 	strbne	r2, [r4, #912]	@ 0x390
     bcc:	e0571008 	subs	r1, r7, r8
     bd0:	e59d2018 	ldr	r2, [sp, #24]
     bd4:	13a01001 	movne	r1, #1
     bd8:	e5c4138c 	strb	r1, [r4, #908]	@ 0x38c
     bdc:	e5922000 	ldr	r2, [r2]
     be0:	e5922004 	ldr	r2, [r2, #4]
     be4:	e5922014 	ldr	r2, [r2, #20]
     be8:	e3120004 	tst	r2, #4
     bec:	0a000001 	beq	bf8 <LoadBootImage+0x150>
     bf0:	e1570008 	cmp	r7, r8
     bf4:	0a000095 	beq	e50 <LoadBootImage+0x3a8>
     bf8:	e31b0a07 	tst	fp, #28672	@ 0x7000
     bfc:	e5d4238f 	ldrb	r2, [r4, #911]	@ 0x38f
     c00:	13a01001 	movne	r1, #1
     c04:	03a01000 	moveq	r1, #0
     c08:	e5c4138e 	strb	r1, [r4, #910]	@ 0x38e
     c0c:	e3560601 	cmp	r6, #1048576	@ 0x100000
     c10:	e7e017db 	ubfx	r1, fp, #15, #1
     c14:	e20bb902 	and	fp, fp, #32768	@ 0x8000
     c18:	e5c4138d 	strb	r1, [r4, #909]	@ 0x38d
     c1c:	23a01000 	movcs	r1, #0
     c20:	33a01001 	movcc	r1, #1
     c24:	e3520001 	cmp	r2, #1
     c28:	13a01000 	movne	r1, #0
     c2c:	e3510000 	cmp	r1, #0
     c30:	1a000069 	bne	ddc <LoadBootImage+0x334>
     c34:	e2522000 	subs	r2, r2, #0
     c38:	13a02001 	movne	r2, #1
     c3c:	e376021e 	cmn	r6, #-536870911	@ 0xe0000001
     c40:	93a01000 	movls	r1, #0
     c44:	83a01001 	movhi	r1, #1
     c48:	e1120001 	tst	r2, r1
     c4c:	1a000067 	bne	df0 <LoadBootImage+0x348>
     c50:	e59d000c 	ldr	r0, [sp, #12]
     c54:	e2201001 	eor	r1, r0, #1
     c58:	e0022001 	and	r2, r2, r1
     c5c:	e3520000 	cmp	r2, #0
     c60:	e59d2008 	ldr	r2, [sp, #8]
     c64:	11a02003 	movne	r2, r3
     c68:	e5d43390 	ldrb	r3, [r4, #912]	@ 0x390
     c6c:	e58d2008 	str	r2, [sp, #8]
     c70:	01a02000 	moveq	r2, r0
     c74:	13a02001 	movne	r2, #1
     c78:	e3530000 	cmp	r3, #0
     c7c:	e58d200c 	str	r2, [sp, #12]
     c80:	1a000067 	bne	e24 <LoadBootImage+0x37c>
     c84:	e59d0010 	ldr	r0, [sp, #16]
     c88:	e1a01005 	mov	r1, r5
     c8c:	ebfffee5 	bl	828 <PartitionMove>
     c90:	e3500000 	cmp	r0, #0
     c94:	1a00005e 	bne	e14 <LoadBootImage+0x36c>
     c98:	e5d4338d 	ldrb	r3, [r4, #909]	@ 0x38d
     c9c:	e5d4238e 	ldrb	r2, [r4, #910]	@ 0x38e
     ca0:	e5d41390 	ldrb	r1, [r4, #912]	@ 0x390
     ca4:	e3530000 	cmp	r3, #0
     ca8:	1a000027 	bne	d4c <LoadBootImage+0x2a4>
     cac:	e3520000 	cmp	r2, #0
     cb0:	0a000039 	beq	d9c <LoadBootImage+0x2f4>
     cb4:	e3510000 	cmp	r1, #0
     cb8:	01a0b006 	moveq	fp, r6
     cbc:	13a0b601 	movne	fp, #1048576	@ 0x100000
     cc0:	e59d3010 	ldr	r3, [sp, #16]
     cc4:	e1a01109 	lsl	r1, r9, #2
     cc8:	e59d2014 	ldr	r2, [sp, #20]
     ccc:	e1a0000b 	mov	r0, fp
     cd0:	e0832102 	add	r2, r3, r2, lsl #2
     cd4:	ebffff51 	bl	a20 <ValidateParition>
     cd8:	e3500000 	cmp	r0, #0
     cdc:	1a00006e 	bne	e9c <LoadBootImage+0x3f4>
     ce0:	e5d4338d 	ldrb	r3, [r4, #909]	@ 0x38d
     ce4:	e3530001 	cmp	r3, #1
     ce8:	0a00001e 	beq	d68 <LoadBootImage+0x2c0>
     cec:	e5d4338c 	ldrb	r3, [r4, #908]	@ 0x38c
     cf0:	e3530000 	cmp	r3, #0
     cf4:	0a000002 	beq	d04 <LoadBootImage+0x25c>
     cf8:	e5d4338f 	ldrb	r3, [r4, #911]	@ 0x38f
     cfc:	e3530000 	cmp	r3, #0
     d00:	1a000058 	bne	e68 <LoadBootImage+0x3c0>
     d04:	e5d43390 	ldrb	r3, [r4, #912]	@ 0x390
     d08:	e3530000 	cmp	r3, #0
     d0c:	1a000019 	bne	d78 <LoadBootImage+0x2d0>
     d10:	e5943388 	ldr	r3, [r4, #904]	@ 0x388
     d14:	e28a2001 	add	r2, sl, #1
     d18:	e153000a 	cmp	r3, sl
     d1c:	9a00002b 	bls	dd0 <LoadBootImage+0x328>
     d20:	e1a0a002 	mov	sl, r2
     d24:	e1a09005 	mov	r9, r5
     d28:	e2855040 	add	r5, r5, #64	@ 0x40
     d2c:	e1a00005 	mov	r0, r5
     d30:	ebfffe8d 	bl	76c <ValidateHeader>
     d34:	e3500000 	cmp	r0, #0
     d38:	0affff89 	beq	b64 <LoadBootImage+0xbc>
     d3c:	e30a000d 	movw	r0, #40973	@ 0xa00d
     d40:	eb000085 	bl	f5c <OutputStatus>
     d44:	eb000117 	bl	11a8 <FsblFallback>
     d48:	eaffff85 	b	b64 <LoadBootImage+0xbc>
     d4c:	e3510000 	cmp	r1, #0
     d50:	01a0b006 	moveq	fp, r6
     d54:	13a0b601 	movne	fp, #1048576	@ 0x100000
     d58:	e3520000 	cmp	r2, #0
     d5c:	1affffd7 	bne	cc0 <LoadBootImage+0x218>
     d60:	e3530001 	cmp	r3, #1
     d64:	1affffe0 	bne	cec <LoadBootImage+0x244>
     d68:	e30a0011 	movw	r0, #40977	@ 0xa011
     d6c:	eb00007a 	bl	f5c <OutputStatus>
     d70:	eb00010c 	bl	11a8 <FsblFallback>
     d74:	eaffffdc 	b	cec <LoadBootImage+0x244>
     d78:	e5d4c38c 	ldrb	ip, [r4, #908]	@ 0x38c
     d7c:	e1a03007 	mov	r3, r7
     d80:	e1a02008 	mov	r2, r8
     d84:	e1a01006 	mov	r1, r6
     d88:	e1a0000b 	mov	r0, fp
     d8c:	e58dc000 	str	ip, [sp]
     d90:	eb0006c9 	bl	28bc <PcapLoadPartition>
     d94:	e3500000 	cmp	r0, #0
     d98:	1a000028 	bne	e40 <LoadBootImage+0x398>
     d9c:	e5d43390 	ldrb	r3, [r4, #912]	@ 0x390
     da0:	e3530000 	cmp	r3, #0
     da4:	0affffd9 	beq	d10 <LoadBootImage+0x268>
     da8:	ebfffdee 	bl	568 <FsblHookAfterBitstreamDload>
     dac:	e3500000 	cmp	r0, #0
     db0:	0affffd6 	beq	d10 <LoadBootImage+0x268>
     db4:	e30a0403 	movw	r0, #41987	@ 0xa403
     db8:	eb000067 	bl	f5c <OutputStatus>
     dbc:	eb0000f9 	bl	11a8 <FsblFallback>
     dc0:	e5943388 	ldr	r3, [r4, #904]	@ 0x388
     dc4:	e28a2001 	add	r2, sl, #1
     dc8:	e153000a 	cmp	r3, sl
     dcc:	8affffd3 	bhi	d20 <LoadBootImage+0x278>
     dd0:	e59d0008 	ldr	r0, [sp, #8]
     dd4:	e28dd024 	add	sp, sp, #36	@ 0x24
     dd8:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
     ddc:	e19bb006 	orrs	fp, fp, r6
     de0:	1a000002 	bne	df0 <LoadBootImage+0x348>
     de4:	e5d4238c 	ldrb	r2, [r4, #908]	@ 0x38c
     de8:	e3520001 	cmp	r2, #1
     dec:	1afffff7 	bne	dd0 <LoadBootImage+0x328>
     df0:	e30a000f 	movw	r0, #40975	@ 0xa00f
     df4:	e58d301c 	str	r3, [sp, #28]
     df8:	eb000057 	bl	f5c <OutputStatus>
     dfc:	eb0000e9 	bl	11a8 <FsblFallback>
     e00:	e5d4238f 	ldrb	r2, [r4, #911]	@ 0x38f
     e04:	e59d301c 	ldr	r3, [sp, #28]
     e08:	e2522000 	subs	r2, r2, #0
     e0c:	13a02001 	movne	r2, #1
     e10:	eaffff8e 	b	c50 <LoadBootImage+0x1a8>
     e14:	e30a000b 	movw	r0, #40971	@ 0xa00b
     e18:	eb00004f 	bl	f5c <OutputStatus>
     e1c:	eb0000e1 	bl	11a8 <FsblFallback>
     e20:	eaffff9c 	b	c98 <LoadBootImage+0x1f0>
     e24:	ebfffdcd 	bl	560 <FsblHookBeforeBitstreamDload>
     e28:	e3500000 	cmp	r0, #0
     e2c:	0affff94 	beq	c84 <LoadBootImage+0x1dc>
     e30:	e30a0402 	movw	r0, #41986	@ 0xa402
     e34:	eb000048 	bl	f5c <OutputStatus>
     e38:	eb0000da 	bl	11a8 <FsblFallback>
     e3c:	eaffff90 	b	c84 <LoadBootImage+0x1dc>
     e40:	e30a0004 	movw	r0, #40964	@ 0xa004
     e44:	eb000044 	bl	f5c <OutputStatus>
     e48:	eb0000d6 	bl	11a8 <FsblFallback>
     e4c:	eaffffd2 	b	d9c <LoadBootImage+0x2f4>
     e50:	e30a0013 	movw	r0, #40979	@ 0xa013
     e54:	e58d301c 	str	r3, [sp, #28]
     e58:	eb00003f 	bl	f5c <OutputStatus>
     e5c:	eb0000d1 	bl	11a8 <FsblFallback>
     e60:	e59d301c 	ldr	r3, [sp, #28]
     e64:	eaffff63 	b	bf8 <LoadBootImage+0x150>
     e68:	e3a03001 	mov	r3, #1
     e6c:	e1a02008 	mov	r2, r8
     e70:	e58d3000 	str	r3, [sp]
     e74:	e1a0100b 	mov	r1, fp
     e78:	e1a03007 	mov	r3, r7
     e7c:	e1a0000b 	mov	r0, fp
     e80:	eb000655 	bl	27dc <PcapDataTransfer>
     e84:	e3500000 	cmp	r0, #0
     e88:	0affff9d 	beq	d04 <LoadBootImage+0x25c>
     e8c:	e30a0003 	movw	r0, #40963	@ 0xa003
     e90:	eb000031 	bl	f5c <OutputStatus>
     e94:	eb0000c3 	bl	11a8 <FsblFallback>
     e98:	eaffff99 	b	d04 <LoadBootImage+0x25c>
     e9c:	e30a0010 	movw	r0, #40976	@ 0xa010
     ea0:	eb00002d 	bl	f5c <OutputStatus>
     ea4:	eb0000bf 	bl	11a8 <FsblFallback>
     ea8:	eaffff8c 	b	ce0 <LoadBootImage+0x238>
     eac:	e3013404 	movw	r3, #5124	@ 0x1404
     eb0:	e3403001 	movt	r3, #1
     eb4:	e5933000 	ldr	r3, [r3]
     eb8:	e5933004 	ldr	r3, [r3, #4]
     ebc:	e593302c 	ldr	r3, [r3, #44]	@ 0x2c
     ec0:	e7ec3053 	ubfx	r3, r3, #0, #13
     ec4:	e1a03783 	lsl	r3, r3, #15
     ec8:	e58d3010 	str	r3, [sp, #16]
     ecc:	e59d0010 	ldr	r0, [sp, #16]
     ed0:	ebfffda9 	bl	57c <GetPartitionHeaderInfo>
     ed4:	e3500000 	cmp	r0, #0
     ed8:	0affff0b 	beq	b0c <LoadBootImage+0x64>
     edc:	e30a000e 	movw	r0, #40974	@ 0xa00e
     ee0:	eb00001d 	bl	f5c <OutputStatus>
     ee4:	eb0000af 	bl	11a8 <FsblFallback>
     ee8:	eaffff07 	b	b0c <LoadBootImage+0x64>
     eec:	e306085c 	movw	r0, #26716	@ 0x685c
     ef0:	e3400000 	movt	r0, #0
     ef4:	eb0011ae 	bl	55b4 <xil_printf>
     ef8:	e3060890 	movw	r0, #26768	@ 0x6890
     efc:	e3400000 	movt	r0, #0
     f00:	eb0011ab 	bl	55b4 <xil_printf>
     f04:	e59d0008 	ldr	r0, [sp, #8]
     f08:	e28dd024 	add	sp, sp, #36	@ 0x24
     f0c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
     f10:	e30a0011 	movw	r0, #40977	@ 0xa011
     f14:	eb000010 	bl	f5c <OutputStatus>
     f18:	eb0000a2 	bl	11a8 <FsblFallback>
     f1c:	eaffff02 	b	b2c <LoadBootImage+0x84>
     f20:	00011064 	.word	0x00011064

00000f24 <GetPartitionChecksum>:
     f24:	e301305c 	movw	r3, #4188	@ 0x105c
     f28:	e3a02010 	mov	r2, #16
     f2c:	e3403001 	movt	r3, #1
     f30:	e92d4010 	push	{r4, lr}
     f34:	e5933004 	ldr	r3, [r3, #4]
     f38:	e12fff33 	blx	r3
     f3c:	e2500000 	subs	r0, r0, #0
     f40:	13a00001 	movne	r0, #1
     f44:	e8bd8010 	pop	{r4, pc}

00000f48 <CalcPartitionChecksum>:
     f48:	e3a03000 	mov	r3, #0
     f4c:	e92d4010 	push	{r4, lr}
     f50:	eb0004bf 	bl	2254 <md5>
     f54:	e3a00000 	mov	r0, #0
     f58:	e8bd8010 	pop	{r4, pc}

00000f5c <OutputStatus>:
     f5c:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
     f60:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
     f64:	e3130008 	tst	r3, #8
     f68:	0afffffc 	beq	f60 <OutputStatus+0x4>
     f6c:	e12fff1e 	bx	lr

00000f70 <memcpy_rom>:
     f70:	e3520000 	cmp	r2, #0
     f74:	012fff1e 	bxeq	lr
     f78:	e2403001 	sub	r3, r0, #1
     f7c:	e0812002 	add	r2, r1, r2
     f80:	e4d1c001 	ldrb	ip, [r1], #1
     f84:	e1510002 	cmp	r1, r2
     f88:	e5e3c001 	strb	ip, [r3, #1]!
     f8c:	1afffffb 	bne	f80 <memcpy_rom+0x10>
     f90:	e12fff1e 	bx	lr

00000f94 <strcpy_rom>:
     f94:	e5d13000 	ldrb	r3, [r1]
     f98:	e3530000 	cmp	r3, #0
     f9c:	0a000009 	beq	fc8 <strcpy_rom+0x34>
     fa0:	e2402001 	sub	r2, r0, #1
     fa4:	e1a0c002 	mov	ip, r2
     fa8:	e5e23001 	strb	r3, [r2, #1]!
     fac:	e5f13001 	ldrb	r3, [r1, #1]!
     fb0:	e3530000 	cmp	r3, #0
     fb4:	1afffffa 	bne	fa4 <strcpy_rom+0x10>
     fb8:	e28cc002 	add	ip, ip, #2
     fbc:	e3a03000 	mov	r3, #0
     fc0:	e5cc3000 	strb	r3, [ip]
     fc4:	e12fff1e 	bx	lr
     fc8:	e1a0c000 	mov	ip, r0
     fcc:	eafffffa 	b	fbc <strcpy_rom+0x28>

00000fd0 <MarkFSBLIn>:
     fd0:	e3a0233e 	mov	r2, #-134217728	@ 0xf8000000
     fd4:	e5923258 	ldr	r3, [r2, #600]	@ 0x258
     fd8:	e3833206 	orr	r3, r3, #1610612736	@ 0x60000000
     fdc:	e5823258 	str	r3, [r2, #600]	@ 0x258
     fe0:	e12fff1e 	bx	lr

00000fe4 <ClearFSBLIn>:
     fe4:	e3a0233e 	mov	r2, #-134217728	@ 0xf8000000
     fe8:	e5923258 	ldr	r3, [r2, #600]	@ 0x258
     fec:	e3c3320f 	bic	r3, r3, #-268435456	@ 0xf0000000
     ff0:	e5823258 	str	r3, [r2, #600]	@ 0x258
     ff4:	e12fff1e 	bx	lr

00000ff8 <GetResetReason>:
     ff8:	e3a0333e 	mov	r3, #-134217728	@ 0xf8000000
     ffc:	e5930258 	ldr	r0, [r3, #600]	@ 0x258
    1000:	e7e70850 	ubfx	r0, r0, #16, #8
    1004:	e12fff1e 	bx	lr

00001008 <GetSiliconVersion>:
    1008:	e3012404 	movw	r2, #5124	@ 0x1404
    100c:	e30133f4 	movw	r3, #5108	@ 0x13f4
    1010:	e3402001 	movt	r2, #1
    1014:	e3403001 	movt	r3, #1
    1018:	e5922000 	ldr	r2, [r2]
    101c:	e5922004 	ldr	r2, [r2, #4]
    1020:	e5922080 	ldr	r2, [r2, #128]	@ 0x80
    1024:	e1a02e22 	lsr	r2, r2, #28
    1028:	e5832000 	str	r2, [r3]
    102c:	e12fff1e 	bx	lr

00001030 <HeaderChecksum>:
    1030:	e92d40f0 	push	{r4, r5, r6, r7, lr}
    1034:	e3017060 	movw	r7, #4192	@ 0x1060
    1038:	e2804020 	add	r4, r0, #32
    103c:	e2806048 	add	r6, r0, #72	@ 0x48
    1040:	e3407001 	movt	r7, #1
    1044:	e24dd00c 	sub	sp, sp, #12
    1048:	e3a05000 	mov	r5, #0
    104c:	e58d5004 	str	r5, [sp, #4]
    1050:	e3a02004 	mov	r2, #4
    1054:	e5973000 	ldr	r3, [r7]
    1058:	e1a00004 	mov	r0, r4
    105c:	e08d1002 	add	r1, sp, r2
    1060:	e12fff33 	blx	r3
    1064:	e2844004 	add	r4, r4, #4
    1068:	e59d3004 	ldr	r3, [sp, #4]
    106c:	e1540006 	cmp	r4, r6
    1070:	e0855003 	add	r5, r5, r3
    1074:	1afffff5 	bne	1050 <HeaderChecksum+0x20>
    1078:	e3a02004 	mov	r2, #4
    107c:	e5973000 	ldr	r3, [r7]
    1080:	e08d1002 	add	r1, sp, r2
    1084:	e1a00004 	mov	r0, r4
    1088:	e12fff33 	blx	r3
    108c:	e59d0004 	ldr	r0, [sp, #4]
    1090:	e1e05005 	mvn	r5, r5
    1094:	e0500005 	subs	r0, r0, r5
    1098:	13a00001 	movne	r0, #1
    109c:	e28dd00c 	add	sp, sp, #12
    10a0:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}

000010a4 <ImageCheckID>:
    10a4:	e3013060 	movw	r3, #4192	@ 0x1060
    10a8:	e52de004 	push	{lr}		@ (str lr, [sp, #-4]!)
    10ac:	e3a02004 	mov	r2, #4
    10b0:	e24dd00c 	sub	sp, sp, #12
    10b4:	e3403001 	movt	r3, #1
    10b8:	e08d1002 	add	r1, sp, r2
    10bc:	e5933000 	ldr	r3, [r3]
    10c0:	e2800024 	add	r0, r0, #36	@ 0x24
    10c4:	e12fff33 	blx	r3
    10c8:	e59d0004 	ldr	r0, [sp, #4]
    10cc:	e3043e58 	movw	r3, #20056	@ 0x4e58
    10d0:	e345384c 	movt	r3, #22604	@ 0x584c
    10d4:	e0500003 	subs	r0, r0, r3
    10d8:	13a00001 	movne	r0, #1
    10dc:	e28dd00c 	add	sp, sp, #12
    10e0:	e49df004 	pop	{pc}		@ (ldr pc, [sp], #4)

000010e4 <NextValidImageCheck>:
    10e4:	e92d43f0 	push	{r4, r5, r6, r7, r8, r9, lr}
    10e8:	e30133f4 	movw	r3, #5108	@ 0x13f4
    10ec:	e3018404 	movw	r8, #5124	@ 0x1404
    10f0:	e3403001 	movt	r3, #1
    10f4:	e3408001 	movt	r8, #1
    10f8:	e24dd00c 	sub	sp, sp, #12
    10fc:	e5936004 	ldr	r6, [r3, #4]
    1100:	e5983000 	ldr	r3, [r8]
    1104:	e35604e1 	cmp	r6, #-520093696	@ 0xe1000000
    1108:	e5933004 	ldr	r3, [r3, #4]
    110c:	124664e2 	subne	r6, r6, #-503316480	@ 0xe2000000
    1110:	116f6f16 	clzne	r6, r6
    1114:	03a06302 	moveq	r6, #134217728	@ 0x8000000
    1118:	11a062a6 	lsrne	r6, r6, #5
    111c:	e593502c 	ldr	r5, [r3, #44]	@ 0x2c
    1120:	11a06c86 	lslne	r6, r6, #25
    1124:	e7ec4055 	ubfx	r4, r5, #0, #13
    1128:	e1a04784 	lsl	r4, r4, #15
    112c:	e1560004 	cmp	r6, r4
    1130:	83017060 	movwhi	r7, #4192	@ 0x1060
    1134:	83049e58 	movwhi	r9, #20056	@ 0x4e58
    1138:	83407001 	movthi	r7, #1
    113c:	8345984c 	movthi	r9, #22604	@ 0x584c
    1140:	9a000010 	bls	1188 <NextValidImageCheck+0xa4>
    1144:	e3a02004 	mov	r2, #4
    1148:	e5973000 	ldr	r3, [r7]
    114c:	e08d1002 	add	r1, sp, r2
    1150:	e2840024 	add	r0, r4, #36	@ 0x24
    1154:	e12fff33 	blx	r3
    1158:	e59d3004 	ldr	r3, [sp, #4]
    115c:	e1a00004 	mov	r0, r4
    1160:	e1530009 	cmp	r3, r9
    1164:	1a000002 	bne	1174 <NextValidImageCheck+0x90>
    1168:	ebffffb0 	bl	1030 <HeaderChecksum>
    116c:	e3500000 	cmp	r0, #0
    1170:	0a000007 	beq	1194 <NextValidImageCheck+0xb0>
    1174:	e2855001 	add	r5, r5, #1
    1178:	e7ec4055 	ubfx	r4, r5, #0, #13
    117c:	e1a04784 	lsl	r4, r4, #15
    1180:	e1560004 	cmp	r6, r4
    1184:	8affffee 	bhi	1144 <NextValidImageCheck+0x60>
    1188:	e3a00001 	mov	r0, #1
    118c:	e28dd00c 	add	sp, sp, #12
    1190:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}
    1194:	e5983000 	ldr	r3, [r8]
    1198:	e5933004 	ldr	r3, [r3, #4]
    119c:	e583502c 	str	r5, [r3, #44]	@ 0x2c
    11a0:	e28dd00c 	add	sp, sp, #12
    11a4:	e8bd83f0 	pop	{r4, r5, r6, r7, r8, r9, pc}

000011a8 <FsblFallback>:
    11a8:	e3a0233e 	mov	r2, #-134217728	@ 0xf8000000
    11ac:	e92d4010 	push	{r4, lr}
    11b0:	e592325c 	ldr	r3, [r2, #604]	@ 0x25c
    11b4:	e2033007 	and	r3, r3, #7
    11b8:	e2431001 	sub	r1, r3, #1
    11bc:	e3530004 	cmp	r3, #4
    11c0:	13510001 	cmpne	r1, #1
    11c4:	8a00001f 	bhi	1248 <FsblFallback+0xa0>
    11c8:	e30133f4 	movw	r3, #5108	@ 0x13f4
    11cc:	e3403001 	movt	r3, #1
    11d0:	e5932000 	ldr	r2, [r3]
    11d4:	e3520000 	cmp	r2, #0
    11d8:	0a000006 	beq	11f8 <FsblFallback+0x50>
    11dc:	e3012404 	movw	r2, #5124	@ 0x1404
    11e0:	e3402001 	movt	r2, #1
    11e4:	e5922000 	ldr	r2, [r2]
    11e8:	e5921004 	ldr	r1, [r2, #4]
    11ec:	e591202c 	ldr	r2, [r1, #44]	@ 0x2c
    11f0:	e2822001 	add	r2, r2, #1
    11f4:	e581202c 	str	r2, [r1, #44]	@ 0x2c
    11f8:	e3a0433e 	mov	r4, #-134217728	@ 0xf8000000
    11fc:	e5942258 	ldr	r2, [r4, #600]	@ 0x258
    1200:	e382220f 	orr	r2, r2, #-268435456	@ 0xf0000000
    1204:	e5842258 	str	r2, [r4, #600]	@ 0x258
    1208:	f57ff04f 	dsb	sy
    120c:	f57ff06f 	isb	sy
    1210:	e5932008 	ldr	r2, [r3, #8]
    1214:	e3120a01 	tst	r2, #4096	@ 0x1000
    1218:	0a000006 	beq	1238 <FsblFallback+0x90>
    121c:	e5d3300c 	ldrb	r3, [r3, #12]
    1220:	e3530001 	cmp	r3, #1
    1224:	0a00000c 	beq	125c <FsblFallback+0xb4>
    1228:	e5943258 	ldr	r3, [r4, #600]	@ 0x258
    122c:	e3c3320f 	bic	r3, r3, #-268435456	@ 0xf0000000
    1230:	e5843258 	str	r3, [r4, #600]	@ 0x258
    1234:	ebfffccf 	bl	578 <FsblHookFallback>
    1238:	e3a0333e 	mov	r3, #-134217728	@ 0xf8000000
    123c:	e3a02001 	mov	r2, #1
    1240:	e5832200 	str	r2, [r3, #512]	@ 0x200
    1244:	e8bd8010 	pop	{r4, pc}
    1248:	e5923258 	ldr	r3, [r2, #600]	@ 0x258
    124c:	e3c3320f 	bic	r3, r3, #-268435456	@ 0xf0000000
    1250:	e5823258 	str	r3, [r2, #600]	@ 0x258
    1254:	ebfffcc7 	bl	578 <FsblHookFallback>
    1258:	eaffffda 	b	11c8 <FsblFallback+0x20>
    125c:	eb0004cb 	bl	2590 <FabricInit>
    1260:	e3500000 	cmp	r0, #0
    1264:	1a000005 	bne	1280 <FsblFallback+0xd8>
    1268:	ebffff9d 	bl	10e4 <NextValidImageCheck>
    126c:	e3500000 	cmp	r0, #0
    1270:	1a000007 	bne	1294 <FsblFallback+0xec>
    1274:	ebfffe0b 	bl	aa8 <LoadBootImage>
    1278:	eb00000b 	bl	12ac <FsblHandoff>
    127c:	eaffffed 	b	1238 <FsblFallback+0x90>
    1280:	e5943258 	ldr	r3, [r4, #600]	@ 0x258
    1284:	e3c3320f 	bic	r3, r3, #-268435456	@ 0xf0000000
    1288:	e5843258 	str	r3, [r4, #600]	@ 0x258
    128c:	ebfffcb9 	bl	578 <FsblHookFallback>
    1290:	eafffff4 	b	1268 <FsblFallback+0xc0>
    1294:	e3a0233e 	mov	r2, #-134217728	@ 0xf8000000
    1298:	e5923258 	ldr	r3, [r2, #600]	@ 0x258
    129c:	e3c3320f 	bic	r3, r3, #-268435456	@ 0xf0000000
    12a0:	e5823258 	str	r3, [r2, #600]	@ 0x258
    12a4:	ebfffcb3 	bl	578 <FsblHookFallback>
    12a8:	eafffff1 	b	1274 <FsblFallback+0xcc>

000012ac <FsblHandoff>:
    12ac:	e30133ed 	movw	r3, #5101	@ 0x13ed
    12b0:	e92d4010 	push	{r4, lr}
    12b4:	e3403001 	movt	r3, #1
    12b8:	e1a04000 	mov	r4, r0
    12bc:	e5d33000 	ldrb	r3, [r3]
    12c0:	e3530000 	cmp	r3, #0
    12c4:	1a000019 	bne	1330 <FsblHandoff+0x84>
    12c8:	ebfffca8 	bl	570 <FsblHookBeforeHandoff>
    12cc:	e3500000 	cmp	r0, #0
    12d0:	0a000004 	beq	12e8 <FsblHandoff+0x3c>
    12d4:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    12d8:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    12dc:	e3130008 	tst	r3, #8
    12e0:	0afffffc 	beq	12d8 <FsblHandoff+0x2c>
    12e4:	ebffffaf 	bl	11a8 <FsblFallback>
    12e8:	e3a0233e 	mov	r2, #-134217728	@ 0xf8000000
    12ec:	e3540000 	cmp	r4, #0
    12f0:	e5923258 	ldr	r3, [r2, #600]	@ 0x258
    12f4:	e3c3320f 	bic	r3, r3, #-268435456	@ 0xf0000000
    12f8:	e5823258 	str	r3, [r2, #600]	@ 0x258
    12fc:	13a0220e 	movne	r2, #-536870912	@ 0xe0000000
    1300:	0a000010 	beq	1348 <FsblHandoff+0x9c>
    1304:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    1308:	e3130008 	tst	r3, #8
    130c:	0afffffc 	beq	1304 <FsblHandoff+0x58>
    1310:	e1a00004 	mov	r0, r4
    1314:	eb0014f9 	bl	6700 <FsblHandoffExit>
    1318:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    131c:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    1320:	e3130008 	tst	r3, #8
    1324:	0afffffc 	beq	131c <FsblHandoff+0x70>
    1328:	e8bd4010 	pop	{r4, lr}
    132c:	eaffff9d 	b	11a8 <FsblFallback>
    1330:	eb00063e 	bl	2c30 <ps7_post_config>
    1334:	e30d3f0d 	movw	r3, #57101	@ 0xdf0d
    1338:	e3a0233e 	mov	r2, #-134217728	@ 0xf8000000
    133c:	e34d3f0d 	movt	r3, #57101	@ 0xdf0d
    1340:	e5823008 	str	r3, [r2, #8]
    1344:	eaffffdf 	b	12c8 <FsblHandoff+0x1c>
    1348:	e307367b 	movw	r3, #30331	@ 0x767b
    134c:	e347367b 	movt	r3, #30331	@ 0x767b
    1350:	e5823004 	str	r3, [r2, #4]
    1354:	eb0014e0 	bl	66dc <FsblHandoffJtagExit>
    1358:	eaffffee 	b	1318 <FsblHandoff+0x6c>

0000135c <ErrorLockdown>:
    135c:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    1360:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    1364:	e3130008 	tst	r3, #8
    1368:	0afffffc 	beq	1360 <ErrorLockdown+0x4>
    136c:	eaffff8d 	b	11a8 <FsblFallback>

00001370 <IRQ_Handler>:
    1370:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    1374:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    1378:	e3130008 	tst	r3, #8
    137c:	0afffffc 	beq	1374 <IRQ_Handler+0x4>
    1380:	eaffff88 	b	11a8 <FsblFallback>

00001384 <FIQ_Handler>:
    1384:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    1388:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    138c:	e3130008 	tst	r3, #8
    1390:	0afffffc 	beq	1388 <FIQ_Handler+0x4>
    1394:	eaffff83 	b	11a8 <FsblFallback>

00001398 <Undef_Handler>:
    1398:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    139c:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    13a0:	e3130008 	tst	r3, #8
    13a4:	0afffffc 	beq	139c <Undef_Handler+0x4>
    13a8:	eaffff7e 	b	11a8 <FsblFallback>

000013ac <SVC_Handler>:
    13ac:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    13b0:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    13b4:	e3130008 	tst	r3, #8
    13b8:	0afffffc 	beq	13b0 <SVC_Handler+0x4>
    13bc:	eaffff79 	b	11a8 <FsblFallback>

000013c0 <PreFetch_Abort_Handler>:
    13c0:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    13c4:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    13c8:	e3130008 	tst	r3, #8
    13cc:	0afffffc 	beq	13c4 <PreFetch_Abort_Handler+0x4>
    13d0:	eaffff74 	b	11a8 <FsblFallback>

000013d4 <Data_Abort_Handler>:
    13d4:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    13d8:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    13dc:	e3130008 	tst	r3, #8
    13e0:	0afffffc 	beq	13d8 <Data_Abort_Handler+0x4>
    13e4:	eaffff6f 	b	11a8 <FsblFallback>

000013e8 <DDRInitCheck>:
    13e8:	e30a3a55 	movw	r3, #43605	@ 0xaa55
    13ec:	e3a02601 	mov	r2, #1048576	@ 0x100000
    13f0:	e34a3a55 	movt	r3, #43605	@ 0xaa55
    13f4:	e5823000 	str	r3, [r2]
    13f8:	e5922000 	ldr	r2, [r2]
    13fc:	e1520003 	cmp	r2, r3
    1400:	1a000005 	bne	141c <DDRInitCheck+0x34>
    1404:	e3a03602 	mov	r3, #2097152	@ 0x200000
    1408:	e5832000 	str	r2, [r3]
    140c:	e5930000 	ldr	r0, [r3]
    1410:	e0500002 	subs	r0, r0, r2
    1414:	13a00001 	movne	r0, #1
    1418:	e12fff1e 	bx	lr
    141c:	e3a00001 	mov	r0, #1
    1420:	e12fff1e 	bx	lr

00001424 <MD5Memset>:
    1424:	e3520000 	cmp	r2, #0
    1428:	e92d4010 	push	{r4, lr}
    142c:	e1a04000 	mov	r4, r0
    1430:	0a000001 	beq	143c <MD5Memset+0x18>
    1434:	e6ef1071 	uxtb	r1, r1
    1438:	fa0011d1 	blx	5b84 <memset>
    143c:	e1a00004 	mov	r0, r4
    1440:	e8bd8010 	pop	{r4, pc}

00001444 <MD5Memcpy>:
    1444:	e3530000 	cmp	r3, #0
    1448:	1a000008 	bne	1470 <MD5Memcpy+0x2c>
    144c:	e3520000 	cmp	r2, #0
    1450:	012fff1e 	bxeq	lr
    1454:	e2403001 	sub	r3, r0, #1
    1458:	e0812002 	add	r2, r1, r2
    145c:	e4d1c001 	ldrb	ip, [r1], #1
    1460:	e1520001 	cmp	r2, r1
    1464:	e5e3c001 	strb	ip, [r3, #1]!
    1468:	1afffffb 	bne	145c <MD5Memcpy+0x18>
    146c:	e12fff1e 	bx	lr
    1470:	e1b02122 	lsrs	r2, r2, #2
    1474:	012fff1e 	bxeq	lr
    1478:	e2822001 	add	r2, r2, #1
    147c:	e2803004 	add	r3, r0, #4
    1480:	e0802102 	add	r2, r0, r2, lsl #2
    1484:	e2811004 	add	r1, r1, #4
    1488:	e551c001 	ldrb	ip, [r1, #-1]
    148c:	e2811004 	add	r1, r1, #4
    1490:	e2833004 	add	r3, r3, #4
    1494:	e1530002 	cmp	r3, r2
    1498:	e543c008 	strb	ip, [r3, #-8]
    149c:	e551c006 	ldrb	ip, [r1, #-6]
    14a0:	e543c007 	strb	ip, [r3, #-7]
    14a4:	e551c007 	ldrb	ip, [r1, #-7]
    14a8:	e543c006 	strb	ip, [r3, #-6]
    14ac:	e551c008 	ldrb	ip, [r1, #-8]
    14b0:	e543c005 	strb	ip, [r3, #-5]
    14b4:	1afffff3 	bne	1488 <MD5Memcpy+0x44>
    14b8:	e12fff1e 	bx	lr

000014bc <MD5Transform>:
    14bc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
    14c0:	e30a3478 	movw	r3, #42104	@ 0xa478
    14c4:	e591a000 	ldr	sl, [r1]
    14c8:	e34d376a 	movt	r3, #55146	@ 0xd76a
    14cc:	e24dd034 	sub	sp, sp, #52	@ 0x34
    14d0:	e5902000 	ldr	r2, [r0]
    14d4:	e08a3003 	add	r3, sl, r3
    14d8:	e590c00c 	ldr	ip, [r0, #12]
    14dc:	e5905004 	ldr	r5, [r0, #4]
    14e0:	e0832002 	add	r2, r3, r2
    14e4:	e5903008 	ldr	r3, [r0, #8]
    14e8:	e591b004 	ldr	fp, [r1, #4]
    14ec:	e590e008 	ldr	lr, [r0, #8]
    14f0:	e023300c 	eor	r3, r3, ip
    14f4:	e5904008 	ldr	r4, [r0, #8]
    14f8:	e0033005 	and	r3, r3, r5
    14fc:	e591600c 	ldr	r6, [r1, #12]
    1500:	e023300c 	eor	r3, r3, ip
    1504:	e58d502c 	str	r5, [sp, #44]	@ 0x2c
    1508:	e0833002 	add	r3, r3, r2
    150c:	e30b2756 	movw	r2, #46934	@ 0xb756
    1510:	e34e28c7 	movt	r2, #59591	@ 0xe8c7
    1514:	e0853ce3 	add	r3, r5, r3, ror #25
    1518:	e08b2002 	add	r2, fp, r2
    151c:	e5917014 	ldr	r7, [r1, #20]
    1520:	e082c00c 	add	ip, r2, ip
    1524:	e5902008 	ldr	r2, [r0, #8]
    1528:	e5918018 	ldr	r8, [r1, #24]
    152c:	e591901c 	ldr	r9, [r1, #28]
    1530:	e0222005 	eor	r2, r2, r5
    1534:	e58d7008 	str	r7, [sp, #8]
    1538:	e0022003 	and	r2, r2, r3
    153c:	e58d8024 	str	r8, [sp, #36]	@ 0x24
    1540:	e022200e 	eor	r2, r2, lr
    1544:	e082200c 	add	r2, r2, ip
    1548:	e591c008 	ldr	ip, [r1, #8]
    154c:	e0832a62 	add	r2, r3, r2, ror #20
    1550:	e1a0e00c 	mov	lr, ip
    1554:	e307c0db 	movw	ip, #28891	@ 0x70db
    1558:	e342c420 	movt	ip, #9248	@ 0x2420
    155c:	e58de020 	str	lr, [sp, #32]
    1560:	e08ec00c 	add	ip, lr, ip
    1564:	e025e003 	eor	lr, r5, r3
    1568:	e00ee002 	and	lr, lr, r2
    156c:	e08cc004 	add	ip, ip, r4
    1570:	e02ee005 	eor	lr, lr, r5
    1574:	e30c4eee 	movw	r4, #52974	@ 0xceee
    1578:	e08ee00c 	add	lr, lr, ip
    157c:	e34c41bd 	movt	r4, #49597	@ 0xc1bd
    1580:	e082e7ee 	add	lr, r2, lr, ror #15
    1584:	e023c002 	eor	ip, r3, r2
    1588:	e0864004 	add	r4, r6, r4
    158c:	e00cc00e 	and	ip, ip, lr
    1590:	e0844005 	add	r4, r4, r5
    1594:	e02cc003 	eor	ip, ip, r3
    1598:	e08cc004 	add	ip, ip, r4
    159c:	e5914010 	ldr	r4, [r1, #16]
    15a0:	e08ec56c 	add	ip, lr, ip, ror #10
    15a4:	e1a05004 	mov	r5, r4
    15a8:	e3004faf 	movw	r4, #4015	@ 0xfaf
    15ac:	e34f457c 	movt	r4, #62844	@ 0xf57c
    15b0:	e58d5004 	str	r5, [sp, #4]
    15b4:	e0854004 	add	r4, r5, r4
    15b8:	e0844003 	add	r4, r4, r3
    15bc:	e022300e 	eor	r3, r2, lr
    15c0:	e003300c 	and	r3, r3, ip
    15c4:	e0233002 	eor	r3, r3, r2
    15c8:	e0833004 	add	r3, r3, r4
    15cc:	e30c462a 	movw	r4, #50730	@ 0xc62a
    15d0:	e3444787 	movt	r4, #18311	@ 0x4787
    15d4:	e08c3ce3 	add	r3, ip, r3, ror #25
    15d8:	e0874004 	add	r4, r7, r4
    15dc:	e0844002 	add	r4, r4, r2
    15e0:	e02e200c 	eor	r2, lr, ip
    15e4:	e0022003 	and	r2, r2, r3
    15e8:	e022200e 	eor	r2, r2, lr
    15ec:	e0822004 	add	r2, r2, r4
    15f0:	e3044613 	movw	r4, #17939	@ 0x4613
    15f4:	e34a4830 	movt	r4, #43056	@ 0xa830
    15f8:	e0832a62 	add	r2, r3, r2, ror #20
    15fc:	e0884004 	add	r4, r8, r4
    1600:	e084e00e 	add	lr, r4, lr
    1604:	e02c4003 	eor	r4, ip, r3
    1608:	e0044002 	and	r4, r4, r2
    160c:	e024400c 	eor	r4, r4, ip
    1610:	e084400e 	add	r4, r4, lr
    1614:	e309e501 	movw	lr, #38145	@ 0x9501
    1618:	e34fed46 	movt	lr, #64838	@ 0xfd46
    161c:	e08247e4 	add	r4, r2, r4, ror #15
    1620:	e089e00e 	add	lr, r9, lr
    1624:	e08ec00c 	add	ip, lr, ip
    1628:	e023e002 	eor	lr, r3, r2
    162c:	e00ee004 	and	lr, lr, r4
    1630:	e02ee003 	eor	lr, lr, r3
    1634:	e08ee00c 	add	lr, lr, ip
    1638:	e591c020 	ldr	ip, [r1, #32]
    163c:	e084e56e 	add	lr, r4, lr, ror #10
    1640:	e1a0500c 	mov	r5, ip
    1644:	e309c8d8 	movw	ip, #39128	@ 0x98d8
    1648:	e346c980 	movt	ip, #27008	@ 0x6980
    164c:	e58d500c 	str	r5, [sp, #12]
    1650:	e085c00c 	add	ip, r5, ip
    1654:	e08cc003 	add	ip, ip, r3
    1658:	e0223004 	eor	r3, r2, r4
    165c:	e003300e 	and	r3, r3, lr
    1660:	e0233002 	eor	r3, r3, r2
    1664:	e083300c 	add	r3, r3, ip
    1668:	e591c024 	ldr	ip, [r1, #36]	@ 0x24
    166c:	e08e3ce3 	add	r3, lr, r3, ror #25
    1670:	e1a0700c 	mov	r7, ip
    1674:	e30fc7af 	movw	ip, #63407	@ 0xf7af
    1678:	e348cb44 	movt	ip, #35652	@ 0x8b44
    167c:	e58d7010 	str	r7, [sp, #16]
    1680:	e087c00c 	add	ip, r7, ip
    1684:	e5917030 	ldr	r7, [r1, #48]	@ 0x30
    1688:	e08cc002 	add	ip, ip, r2
    168c:	e024200e 	eor	r2, r4, lr
    1690:	e0022003 	and	r2, r2, r3
    1694:	e0222004 	eor	r2, r2, r4
    1698:	e082200c 	add	r2, r2, ip
    169c:	e591c028 	ldr	ip, [r1, #40]	@ 0x28
    16a0:	e0832a62 	add	r2, r3, r2, ror #20
    16a4:	e1a0800c 	mov	r8, ip
    16a8:	e02ec003 	eor	ip, lr, r3
    16ac:	e2485b29 	sub	r5, r8, #41984	@ 0xa400
    16b0:	e00cc002 	and	ip, ip, r2
    16b4:	e245504f 	sub	r5, r5, #79	@ 0x4f
    16b8:	e02cc00e 	eor	ip, ip, lr
    16bc:	e0855004 	add	r5, r5, r4
    16c0:	e591402c 	ldr	r4, [r1, #44]	@ 0x2c
    16c4:	e08cc005 	add	ip, ip, r5
    16c8:	e58d8014 	str	r8, [sp, #20]
    16cc:	e082c7ec 	add	ip, r2, ip, ror #15
    16d0:	e1a05004 	mov	r5, r4
    16d4:	e30d47be 	movw	r4, #55230	@ 0xd7be
    16d8:	e58d5018 	str	r5, [sp, #24]
    16dc:	e348495c 	movt	r4, #35164	@ 0x895c
    16e0:	e0854004 	add	r4, r5, r4
    16e4:	e3075193 	movw	r5, #29075	@ 0x7193
    16e8:	e084400e 	add	r4, r4, lr
    16ec:	e023e002 	eor	lr, r3, r2
    16f0:	e00ee00c 	and	lr, lr, ip
    16f4:	e34f5d98 	movt	r5, #64920	@ 0xfd98
    16f8:	e02ee003 	eor	lr, lr, r3
    16fc:	e08ee004 	add	lr, lr, r4
    1700:	e3014122 	movw	r4, #4386	@ 0x1122
    1704:	e3464b90 	movt	r4, #27536	@ 0x6b90
    1708:	e08ce56e 	add	lr, ip, lr, ror #10
    170c:	e0874004 	add	r4, r7, r4
    1710:	e0844003 	add	r4, r4, r3
    1714:	e022300c 	eor	r3, r2, ip
    1718:	e003300e 	and	r3, r3, lr
    171c:	e0233002 	eor	r3, r3, r2
    1720:	e0833004 	add	r3, r3, r4
    1724:	e5914034 	ldr	r4, [r1, #52]	@ 0x34
    1728:	e08e3ce3 	add	r3, lr, r3, ror #25
    172c:	e5918038 	ldr	r8, [r1, #56]	@ 0x38
    1730:	e58db028 	str	fp, [sp, #40]	@ 0x28
    1734:	e0845005 	add	r5, r4, r5
    1738:	e58d401c 	str	r4, [sp, #28]
    173c:	e0855002 	add	r5, r5, r2
    1740:	e02c200e 	eor	r2, ip, lr
    1744:	e0022003 	and	r2, r2, r3
    1748:	e59d4024 	ldr	r4, [sp, #36]	@ 0x24
    174c:	e022200c 	eor	r2, r2, ip
    1750:	e0822005 	add	r2, r2, r5
    1754:	e591503c 	ldr	r5, [r1, #60]	@ 0x3c
    1758:	e304138e 	movw	r1, #17294	@ 0x438e
    175c:	e0832a62 	add	r2, r3, r2, ror #20
    1760:	e34a1679 	movt	r1, #42617	@ 0xa679
    1764:	e0881001 	add	r1, r8, r1
    1768:	e081100c 	add	r1, r1, ip
    176c:	e02ec003 	eor	ip, lr, r3
    1770:	e00cc002 	and	ip, ip, r2
    1774:	e02cc00e 	eor	ip, ip, lr
    1778:	e08cc001 	add	ip, ip, r1
    177c:	e3001821 	movw	r1, #2081	@ 0x821
    1780:	e34419b4 	movt	r1, #18868	@ 0x49b4
    1784:	e082c7ec 	add	ip, r2, ip, ror #15
    1788:	e0851001 	add	r1, r5, r1
    178c:	e081e00e 	add	lr, r1, lr
    1790:	e0231002 	eor	r1, r3, r2
    1794:	e001100c 	and	r1, r1, ip
    1798:	e0211003 	eor	r1, r1, r3
    179c:	e081100e 	add	r1, r1, lr
    17a0:	e302e562 	movw	lr, #9570	@ 0x2562
    17a4:	e08c1561 	add	r1, ip, r1, ror #10
    17a8:	e34fe61e 	movt	lr, #63006	@ 0xf61e
    17ac:	e08be00e 	add	lr, fp, lr
    17b0:	e59db018 	ldr	fp, [sp, #24]
    17b4:	e08ee003 	add	lr, lr, r3
    17b8:	e02c3001 	eor	r3, ip, r1
    17bc:	e0033002 	and	r3, r3, r2
    17c0:	e023300c 	eor	r3, r3, ip
    17c4:	e083300e 	add	r3, r3, lr
    17c8:	e30be340 	movw	lr, #45888	@ 0xb340
    17cc:	e0813de3 	add	r3, r1, r3, ror #27
    17d0:	e34ce040 	movt	lr, #49216	@ 0xc040
    17d4:	e084e00e 	add	lr, r4, lr
    17d8:	e59d4008 	ldr	r4, [sp, #8]
    17dc:	e08ee002 	add	lr, lr, r2
    17e0:	e0212003 	eor	r2, r1, r3
    17e4:	e002200c 	and	r2, r2, ip
    17e8:	e0222001 	eor	r2, r2, r1
    17ec:	e082200e 	add	r2, r2, lr
    17f0:	e305ea51 	movw	lr, #23121	@ 0x5a51
    17f4:	e0832be2 	add	r2, r3, r2, ror #23
    17f8:	e342e65e 	movt	lr, #9822	@ 0x265e
    17fc:	e08be00e 	add	lr, fp, lr
    1800:	e59db014 	ldr	fp, [sp, #20]
    1804:	e08ee00c 	add	lr, lr, ip
    1808:	e023c002 	eor	ip, r3, r2
    180c:	e00cc001 	and	ip, ip, r1
    1810:	e02cc003 	eor	ip, ip, r3
    1814:	e08cc00e 	add	ip, ip, lr
    1818:	e30ce7aa 	movw	lr, #51114	@ 0xc7aa
    181c:	e082c96c 	add	ip, r2, ip, ror #18
    1820:	e34ee9b6 	movt	lr, #59830	@ 0xe9b6
    1824:	e08ae00e 	add	lr, sl, lr
    1828:	e08ee001 	add	lr, lr, r1
    182c:	e022100c 	eor	r1, r2, ip
    1830:	e0011003 	and	r1, r1, r3
    1834:	e0211002 	eor	r1, r1, r2
    1838:	e081100e 	add	r1, r1, lr
    183c:	e301e05d 	movw	lr, #4189	@ 0x105d
    1840:	e08c1661 	add	r1, ip, r1, ror #12
    1844:	e34de62f 	movt	lr, #54831	@ 0xd62f
    1848:	e084e00e 	add	lr, r4, lr
    184c:	e08ee003 	add	lr, lr, r3
    1850:	e02c3001 	eor	r3, ip, r1
    1854:	e0033002 	and	r3, r3, r2
    1858:	e023300c 	eor	r3, r3, ip
    185c:	e083300e 	add	r3, r3, lr
    1860:	e301e453 	movw	lr, #5203	@ 0x1453
    1864:	e0813de3 	add	r3, r1, r3, ror #27
    1868:	e340e244 	movt	lr, #580	@ 0x244
    186c:	e08be00e 	add	lr, fp, lr
    1870:	e59db004 	ldr	fp, [sp, #4]
    1874:	e08ee002 	add	lr, lr, r2
    1878:	e0212003 	eor	r2, r1, r3
    187c:	e002200c 	and	r2, r2, ip
    1880:	e0222001 	eor	r2, r2, r1
    1884:	e082200e 	add	r2, r2, lr
    1888:	e30ee681 	movw	lr, #59009	@ 0xe681
    188c:	e0832be2 	add	r2, r3, r2, ror #23
    1890:	e34de8a1 	movt	lr, #55457	@ 0xd8a1
    1894:	e085e00e 	add	lr, r5, lr
    1898:	e08ee00c 	add	lr, lr, ip
    189c:	e023c002 	eor	ip, r3, r2
    18a0:	e00cc001 	and	ip, ip, r1
    18a4:	e02cc003 	eor	ip, ip, r3
    18a8:	e08cc00e 	add	ip, ip, lr
    18ac:	e30febc8 	movw	lr, #64456	@ 0xfbc8
    18b0:	e082c96c 	add	ip, r2, ip, ror #18
    18b4:	e34ee7d3 	movt	lr, #59347	@ 0xe7d3
    18b8:	e08be00e 	add	lr, fp, lr
    18bc:	e59db010 	ldr	fp, [sp, #16]
    18c0:	e08ee001 	add	lr, lr, r1
    18c4:	e022100c 	eor	r1, r2, ip
    18c8:	e0011003 	and	r1, r1, r3
    18cc:	e0211002 	eor	r1, r1, r2
    18d0:	e081100e 	add	r1, r1, lr
    18d4:	e30cede6 	movw	lr, #52710	@ 0xcde6
    18d8:	e08c1661 	add	r1, ip, r1, ror #12
    18dc:	e342e1e1 	movt	lr, #8673	@ 0x21e1
    18e0:	e08be00e 	add	lr, fp, lr
    18e4:	e59db00c 	ldr	fp, [sp, #12]
    18e8:	e08ee003 	add	lr, lr, r3
    18ec:	e02c3001 	eor	r3, ip, r1
    18f0:	e0033002 	and	r3, r3, r2
    18f4:	e023300c 	eor	r3, r3, ip
    18f8:	e083300e 	add	r3, r3, lr
    18fc:	e300e7d6 	movw	lr, #2006	@ 0x7d6
    1900:	e0813de3 	add	r3, r1, r3, ror #27
    1904:	e34ce337 	movt	lr, #49975	@ 0xc337
    1908:	e088e00e 	add	lr, r8, lr
    190c:	e08ee002 	add	lr, lr, r2
    1910:	e0212003 	eor	r2, r1, r3
    1914:	e002200c 	and	r2, r2, ip
    1918:	e0222001 	eor	r2, r2, r1
    191c:	e082200e 	add	r2, r2, lr
    1920:	e300ed87 	movw	lr, #3463	@ 0xd87
    1924:	e0832be2 	add	r2, r3, r2, ror #23
    1928:	e34fe4d5 	movt	lr, #62677	@ 0xf4d5
    192c:	e086e00e 	add	lr, r6, lr
    1930:	e08ee00c 	add	lr, lr, ip
    1934:	e023c002 	eor	ip, r3, r2
    1938:	e00cc001 	and	ip, ip, r1
    193c:	e02cc003 	eor	ip, ip, r3
    1940:	e08cc00e 	add	ip, ip, lr
    1944:	e301e4ed 	movw	lr, #5357	@ 0x14ed
    1948:	e082c96c 	add	ip, r2, ip, ror #18
    194c:	e344e55a 	movt	lr, #17754	@ 0x455a
    1950:	e08be00e 	add	lr, fp, lr
    1954:	e59db01c 	ldr	fp, [sp, #28]
    1958:	e08ee001 	add	lr, lr, r1
    195c:	e022100c 	eor	r1, r2, ip
    1960:	e0011003 	and	r1, r1, r3
    1964:	e0211002 	eor	r1, r1, r2
    1968:	e081100e 	add	r1, r1, lr
    196c:	e30ee905 	movw	lr, #59653	@ 0xe905
    1970:	e08c1661 	add	r1, ip, r1, ror #12
    1974:	e34ae9e3 	movt	lr, #43491	@ 0xa9e3
    1978:	e08be00e 	add	lr, fp, lr
    197c:	e59db020 	ldr	fp, [sp, #32]
    1980:	e08ee003 	add	lr, lr, r3
    1984:	e02c3001 	eor	r3, ip, r1
    1988:	e0033002 	and	r3, r3, r2
    198c:	e023300c 	eor	r3, r3, ip
    1990:	e083300e 	add	r3, r3, lr
    1994:	e30ae3f8 	movw	lr, #41976	@ 0xa3f8
    1998:	e0813de3 	add	r3, r1, r3, ror #27
    199c:	e34fecef 	movt	lr, #64751	@ 0xfcef
    19a0:	e08be00e 	add	lr, fp, lr
    19a4:	e08ee002 	add	lr, lr, r2
    19a8:	e0212003 	eor	r2, r1, r3
    19ac:	e002200c 	and	r2, r2, ip
    19b0:	e304bc8a 	movw	fp, #19594	@ 0x4c8a
    19b4:	e0222001 	eor	r2, r2, r1
    19b8:	e348bd2a 	movt	fp, #36138	@ 0x8d2a
    19bc:	e082200e 	add	r2, r2, lr
    19c0:	e300e2d9 	movw	lr, #729	@ 0x2d9
    19c4:	e0832be2 	add	r2, r3, r2, ror #23
    19c8:	e346e76f 	movt	lr, #26479	@ 0x676f
    19cc:	e089e00e 	add	lr, r9, lr
    19d0:	e08ee00c 	add	lr, lr, ip
    19d4:	e023c002 	eor	ip, r3, r2
    19d8:	e00cc001 	and	ip, ip, r1
    19dc:	e087b00b 	add	fp, r7, fp
    19e0:	e02cc003 	eor	ip, ip, r3
    19e4:	e08bb001 	add	fp, fp, r1
    19e8:	e08cc00e 	add	ip, ip, lr
    19ec:	e082c96c 	add	ip, r2, ip, ror #18
    19f0:	e022100c 	eor	r1, r2, ip
    19f4:	e001e003 	and	lr, r1, r3
    19f8:	e02ee002 	eor	lr, lr, r2
    19fc:	e08ee00b 	add	lr, lr, fp
    1a00:	e303b942 	movw	fp, #14658	@ 0x3942
    1a04:	e08ce66e 	add	lr, ip, lr, ror #12
    1a08:	e34fbffa 	movt	fp, #65530	@ 0xfffa
    1a0c:	e084b00b 	add	fp, r4, fp
    1a10:	e59d400c 	ldr	r4, [sp, #12]
    1a14:	e08bb003 	add	fp, fp, r3
    1a18:	e021100e 	eor	r1, r1, lr
    1a1c:	e30f3681 	movw	r3, #63105	@ 0xf681
    1a20:	e081100b 	add	r1, r1, fp
    1a24:	e3483771 	movt	r3, #34673	@ 0x8771
    1a28:	e08e1e61 	add	r1, lr, r1, ror #28
    1a2c:	e0843003 	add	r3, r4, r3
    1a30:	e59d4018 	ldr	r4, [sp, #24]
    1a34:	e0833002 	add	r3, r3, r2
    1a38:	e02c200e 	eor	r2, ip, lr
    1a3c:	e0222001 	eor	r2, r2, r1
    1a40:	e59db028 	ldr	fp, [sp, #40]	@ 0x28
    1a44:	e0822003 	add	r2, r2, r3
    1a48:	e3063122 	movw	r3, #24866	@ 0x6122
    1a4c:	e3463d9d 	movt	r3, #28061	@ 0x6d9d
    1a50:	e0812ae2 	add	r2, r1, r2, ror #21
    1a54:	e0843003 	add	r3, r4, r3
    1a58:	e59d4004 	ldr	r4, [sp, #4]
    1a5c:	e083300c 	add	r3, r3, ip
    1a60:	e02ec001 	eor	ip, lr, r1
    1a64:	e02cc002 	eor	ip, ip, r2
    1a68:	e58d6028 	str	r6, [sp, #40]	@ 0x28
    1a6c:	e08cc003 	add	ip, ip, r3
    1a70:	e303380c 	movw	r3, #14348	@ 0x380c
    1a74:	e34f3de5 	movt	r3, #64997	@ 0xfde5
    1a78:	e082c86c 	add	ip, r2, ip, ror #16
    1a7c:	e0883003 	add	r3, r8, r3
    1a80:	e083e00e 	add	lr, r3, lr
    1a84:	e0213002 	eor	r3, r1, r2
    1a88:	e023300c 	eor	r3, r3, ip
    1a8c:	e083300e 	add	r3, r3, lr
    1a90:	e30eea44 	movw	lr, #59972	@ 0xea44
    1a94:	e34ae4be 	movt	lr, #42174	@ 0xa4be
    1a98:	e08c34e3 	add	r3, ip, r3, ror #9
    1a9c:	e08be00e 	add	lr, fp, lr
    1aa0:	e08ee001 	add	lr, lr, r1
    1aa4:	e022100c 	eor	r1, r2, ip
    1aa8:	e0211003 	eor	r1, r1, r3
    1aac:	e081100e 	add	r1, r1, lr
    1ab0:	e30cefa9 	movw	lr, #53161	@ 0xcfa9
    1ab4:	e344ebde 	movt	lr, #19422	@ 0x4bde
    1ab8:	e0831e61 	add	r1, r3, r1, ror #28
    1abc:	e084e00e 	add	lr, r4, lr
    1ac0:	e59d4014 	ldr	r4, [sp, #20]
    1ac4:	e08e2002 	add	r2, lr, r2
    1ac8:	e02ce003 	eor	lr, ip, r3
    1acc:	e02ee001 	eor	lr, lr, r1
    1ad0:	e08ee002 	add	lr, lr, r2
    1ad4:	e3042b60 	movw	r2, #19296	@ 0x4b60
    1ad8:	e34f26bb 	movt	r2, #63163	@ 0xf6bb
    1adc:	e081eaee 	add	lr, r1, lr, ror #21
    1ae0:	e0892002 	add	r2, r9, r2
    1ae4:	e082c00c 	add	ip, r2, ip
    1ae8:	e0232001 	eor	r2, r3, r1
    1aec:	e022200e 	eor	r2, r2, lr
    1af0:	e082200c 	add	r2, r2, ip
    1af4:	e30bcc70 	movw	ip, #48240	@ 0xbc70
    1af8:	e34bcebf 	movt	ip, #48831	@ 0xbebf
    1afc:	e08e2862 	add	r2, lr, r2, ror #16
    1b00:	e084c00c 	add	ip, r4, ip
    1b04:	e59d401c 	ldr	r4, [sp, #28]
    1b08:	e08c3003 	add	r3, ip, r3
    1b0c:	e021c00e 	eor	ip, r1, lr
    1b10:	e02cc002 	eor	ip, ip, r2
    1b14:	e08cc003 	add	ip, ip, r3
    1b18:	e3073ec6 	movw	r3, #32454	@ 0x7ec6
    1b1c:	e342389b 	movt	r3, #10395	@ 0x289b
    1b20:	e082c4ec 	add	ip, r2, ip, ror #9
    1b24:	e0843003 	add	r3, r4, r3
    1b28:	e59d4024 	ldr	r4, [sp, #36]	@ 0x24
    1b2c:	e0833001 	add	r3, r3, r1
    1b30:	e02e1002 	eor	r1, lr, r2
    1b34:	e021100c 	eor	r1, r1, ip
    1b38:	e0811003 	add	r1, r1, r3
    1b3c:	e30237fa 	movw	r3, #10234	@ 0x27fa
    1b40:	e34e3aa1 	movt	r3, #60065	@ 0xeaa1
    1b44:	e08c1e61 	add	r1, ip, r1, ror #28
    1b48:	e08a3003 	add	r3, sl, r3
    1b4c:	e083e00e 	add	lr, r3, lr
    1b50:	e022300c 	eor	r3, r2, ip
    1b54:	e0233001 	eor	r3, r3, r1
    1b58:	e083300e 	add	r3, r3, lr
    1b5c:	e303e085 	movw	lr, #12421	@ 0x3085
    1b60:	e34de4ef 	movt	lr, #54511	@ 0xd4ef
    1b64:	e0813ae3 	add	r3, r1, r3, ror #21
    1b68:	e086e00e 	add	lr, r6, lr
    1b6c:	e59d6010 	ldr	r6, [sp, #16]
    1b70:	e08e2002 	add	r2, lr, r2
    1b74:	e02ce001 	eor	lr, ip, r1
    1b78:	e02ee003 	eor	lr, lr, r3
    1b7c:	e08ee002 	add	lr, lr, r2
    1b80:	e3012d05 	movw	r2, #7429	@ 0x1d05
    1b84:	e3402488 	movt	r2, #1160	@ 0x488
    1b88:	e083e86e 	add	lr, r3, lr, ror #16
    1b8c:	e0842002 	add	r2, r4, r2
    1b90:	e082200c 	add	r2, r2, ip
    1b94:	e021c003 	eor	ip, r1, r3
    1b98:	e02cc00e 	eor	ip, ip, lr
    1b9c:	e08cc002 	add	ip, ip, r2
    1ba0:	e30d2039 	movw	r2, #53305	@ 0xd039
    1ba4:	e34d29d4 	movt	r2, #55764	@ 0xd9d4
    1ba8:	e08ec4ec 	add	ip, lr, ip, ror #9
    1bac:	e0862002 	add	r2, r6, r2
    1bb0:	e59d6020 	ldr	r6, [sp, #32]
    1bb4:	e0821001 	add	r1, r2, r1
    1bb8:	e023200e 	eor	r2, r3, lr
    1bbc:	e022200c 	eor	r2, r2, ip
    1bc0:	e0822001 	add	r2, r2, r1
    1bc4:	e30919e5 	movw	r1, #39397	@ 0x99e5
    1bc8:	e34e16db 	movt	r1, #59099	@ 0xe6db
    1bcc:	e08c2e62 	add	r2, ip, r2, ror #28
    1bd0:	e0871001 	add	r1, r7, r1
    1bd4:	e0813003 	add	r3, r1, r3
    1bd8:	e02e100c 	eor	r1, lr, ip
    1bdc:	e0211002 	eor	r1, r1, r2
    1be0:	e0811003 	add	r1, r1, r3
    1be4:	e3073cf8 	movw	r3, #31992	@ 0x7cf8
    1be8:	e3413fa2 	movt	r3, #8098	@ 0x1fa2
    1bec:	e0821ae1 	add	r1, r2, r1, ror #21
    1bf0:	e0853003 	add	r3, r5, r3
    1bf4:	e083300e 	add	r3, r3, lr
    1bf8:	e02ce002 	eor	lr, ip, r2
    1bfc:	e02ee001 	eor	lr, lr, r1
    1c00:	e08ee003 	add	lr, lr, r3
    1c04:	e3053665 	movw	r3, #22117	@ 0x5665
    1c08:	e34c34ac 	movt	r3, #50348	@ 0xc4ac
    1c0c:	e081e86e 	add	lr, r1, lr, ror #16
    1c10:	e0863003 	add	r3, r6, r3
    1c14:	e083c00c 	add	ip, r3, ip
    1c18:	e0223001 	eor	r3, r2, r1
    1c1c:	e023300e 	eor	r3, r3, lr
    1c20:	e083300c 	add	r3, r3, ip
    1c24:	e302c244 	movw	ip, #8772	@ 0x2244
    1c28:	e34fc429 	movt	ip, #62505	@ 0xf429
    1c2c:	e08e34e3 	add	r3, lr, r3, ror #9
    1c30:	e08ac00c 	add	ip, sl, ip
    1c34:	e08cc002 	add	ip, ip, r2
    1c38:	e1e02001 	mvn	r2, r1
    1c3c:	e1822003 	orr	r2, r2, r3
    1c40:	e022200e 	eor	r2, r2, lr
    1c44:	e082200c 	add	r2, r2, ip
    1c48:	e30fcf97 	movw	ip, #65431	@ 0xff97
    1c4c:	e344c32a 	movt	ip, #17194	@ 0x432a
    1c50:	e0832d62 	add	r2, r3, r2, ror #26
    1c54:	e089c00c 	add	ip, r9, ip
    1c58:	e08cc001 	add	ip, ip, r1
    1c5c:	e1e0100e 	mvn	r1, lr
    1c60:	e1811002 	orr	r1, r1, r2
    1c64:	e0211003 	eor	r1, r1, r3
    1c68:	e081100c 	add	r1, r1, ip
    1c6c:	e302c3a7 	movw	ip, #9127	@ 0x23a7
    1c70:	e34acb94 	movt	ip, #43924	@ 0xab94
    1c74:	e0821b61 	add	r1, r2, r1, ror #22
    1c78:	e088c00c 	add	ip, r8, ip
    1c7c:	e59d8008 	ldr	r8, [sp, #8]
    1c80:	e08cc00e 	add	ip, ip, lr
    1c84:	e1e0e003 	mvn	lr, r3
    1c88:	e18ee001 	orr	lr, lr, r1
    1c8c:	e02ee002 	eor	lr, lr, r2
    1c90:	e08ec00c 	add	ip, lr, ip
    1c94:	e30ae039 	movw	lr, #41017	@ 0xa039
    1c98:	e34fec93 	movt	lr, #64659	@ 0xfc93
    1c9c:	e081c8ec 	add	ip, r1, ip, ror #17
    1ca0:	e088e00e 	add	lr, r8, lr
    1ca4:	e59d8014 	ldr	r8, [sp, #20]
    1ca8:	e08ee003 	add	lr, lr, r3
    1cac:	e1e03002 	mvn	r3, r2
    1cb0:	e183300c 	orr	r3, r3, ip
    1cb4:	e0233001 	eor	r3, r3, r1
    1cb8:	e083300e 	add	r3, r3, lr
    1cbc:	e305e9c3 	movw	lr, #22979	@ 0x59c3
    1cc0:	e346e55b 	movt	lr, #25947	@ 0x655b
    1cc4:	e08c35e3 	add	r3, ip, r3, ror #11
    1cc8:	e087e00e 	add	lr, r7, lr
    1ccc:	e59d7028 	ldr	r7, [sp, #40]	@ 0x28
    1cd0:	e08ee002 	add	lr, lr, r2
    1cd4:	e1e02001 	mvn	r2, r1
    1cd8:	e1822003 	orr	r2, r2, r3
    1cdc:	e022200c 	eor	r2, r2, ip
    1ce0:	e082200e 	add	r2, r2, lr
    1ce4:	e30cec92 	movw	lr, #52370	@ 0xcc92
    1ce8:	e348ef0c 	movt	lr, #36620	@ 0x8f0c
    1cec:	e0832d62 	add	r2, r3, r2, ror #26
    1cf0:	e087e00e 	add	lr, r7, lr
    1cf4:	e59d700c 	ldr	r7, [sp, #12]
    1cf8:	e08ee001 	add	lr, lr, r1
    1cfc:	e1e0100c 	mvn	r1, ip
    1d00:	e1811002 	orr	r1, r1, r2
    1d04:	e0211003 	eor	r1, r1, r3
    1d08:	e081100e 	add	r1, r1, lr
    1d0c:	e30fe47d 	movw	lr, #62589	@ 0xf47d
    1d10:	e34fefef 	movt	lr, #65519	@ 0xffef
    1d14:	e0821b61 	add	r1, r2, r1, ror #22
    1d18:	e088e00e 	add	lr, r8, lr
    1d1c:	e08ee00c 	add	lr, lr, ip
    1d20:	e1e0c003 	mvn	ip, r3
    1d24:	e18cc001 	orr	ip, ip, r1
    1d28:	e02cc002 	eor	ip, ip, r2
    1d2c:	e08cc00e 	add	ip, ip, lr
    1d30:	e305edd1 	movw	lr, #24017	@ 0x5dd1
    1d34:	e348e584 	movt	lr, #34180	@ 0x8584
    1d38:	e081c8ec 	add	ip, r1, ip, ror #17
    1d3c:	e08be00e 	add	lr, fp, lr
    1d40:	e08ee003 	add	lr, lr, r3
    1d44:	e1e03002 	mvn	r3, r2
    1d48:	e183300c 	orr	r3, r3, ip
    1d4c:	e0233001 	eor	r3, r3, r1
    1d50:	e083300e 	add	r3, r3, lr
    1d54:	e307ee4f 	movw	lr, #32335	@ 0x7e4f
    1d58:	e346efa8 	movt	lr, #28584	@ 0x6fa8
    1d5c:	e08c35e3 	add	r3, ip, r3, ror #11
    1d60:	e087e00e 	add	lr, r7, lr
    1d64:	e08ee002 	add	lr, lr, r2
    1d68:	e1e02001 	mvn	r2, r1
    1d6c:	e1822003 	orr	r2, r2, r3
    1d70:	e022200c 	eor	r2, r2, ip
    1d74:	e082200e 	add	r2, r2, lr
    1d78:	e30ee6e0 	movw	lr, #59104	@ 0xe6e0
    1d7c:	e34fee2c 	movt	lr, #65068	@ 0xfe2c
    1d80:	e0832d62 	add	r2, r3, r2, ror #26
    1d84:	e085e00e 	add	lr, r5, lr
    1d88:	e08ee001 	add	lr, lr, r1
    1d8c:	e1e0100c 	mvn	r1, ip
    1d90:	e1811002 	orr	r1, r1, r2
    1d94:	e0211003 	eor	r1, r1, r3
    1d98:	e081100e 	add	r1, r1, lr
    1d9c:	e304e314 	movw	lr, #17172	@ 0x4314
    1da0:	e34ae301 	movt	lr, #41729	@ 0xa301
    1da4:	e0821b61 	add	r1, r2, r1, ror #22
    1da8:	e084e00e 	add	lr, r4, lr
    1dac:	e59d401c 	ldr	r4, [sp, #28]
    1db0:	e08ee00c 	add	lr, lr, ip
    1db4:	e1e0c003 	mvn	ip, r3
    1db8:	e18cc001 	orr	ip, ip, r1
    1dbc:	e02cc002 	eor	ip, ip, r2
    1dc0:	e08cc00e 	add	ip, ip, lr
    1dc4:	e301e1a1 	movw	lr, #4513	@ 0x11a1
    1dc8:	e344ee08 	movt	lr, #19976	@ 0x4e08
    1dcc:	e081c8ec 	add	ip, r1, ip, ror #17
    1dd0:	e084e00e 	add	lr, r4, lr
    1dd4:	e59d4004 	ldr	r4, [sp, #4]
    1dd8:	e08e3003 	add	r3, lr, r3
    1ddc:	e1e0e002 	mvn	lr, r2
    1de0:	e18ee00c 	orr	lr, lr, ip
    1de4:	e02ee001 	eor	lr, lr, r1
    1de8:	e08ee003 	add	lr, lr, r3
    1dec:	e3073e82 	movw	r3, #32386	@ 0x7e82
    1df0:	e34f3753 	movt	r3, #63315	@ 0xf753
    1df4:	e08ce5ee 	add	lr, ip, lr, ror #11
    1df8:	e0843003 	add	r3, r4, r3
    1dfc:	e0832002 	add	r2, r3, r2
    1e00:	e1e03001 	mvn	r3, r1
    1e04:	e183300e 	orr	r3, r3, lr
    1e08:	e023300c 	eor	r3, r3, ip
    1e0c:	e0833002 	add	r3, r3, r2
    1e10:	e5902000 	ldr	r2, [r0]
    1e14:	e08e3d63 	add	r3, lr, r3, ror #26
    1e18:	e0822003 	add	r2, r2, r3
    1e1c:	e5802000 	str	r2, [r0]
    1e20:	e30f2235 	movw	r2, #62005	@ 0xf235
    1e24:	e59d4018 	ldr	r4, [sp, #24]
    1e28:	e34b2d3a 	movt	r2, #48442	@ 0xbd3a
    1e2c:	e59d502c 	ldr	r5, [sp, #44]	@ 0x2c
    1e30:	e0842002 	add	r2, r4, r2
    1e34:	e0821001 	add	r1, r2, r1
    1e38:	e1e0200c 	mvn	r2, ip
    1e3c:	e1822003 	orr	r2, r2, r3
    1e40:	e022200e 	eor	r2, r2, lr
    1e44:	e0822001 	add	r2, r2, r1
    1e48:	e590100c 	ldr	r1, [r0, #12]
    1e4c:	e0832b62 	add	r2, r3, r2, ror #22
    1e50:	e0811002 	add	r1, r1, r2
    1e54:	e580100c 	str	r1, [r0, #12]
    1e58:	e30d12bb 	movw	r1, #53947	@ 0xd2bb
    1e5c:	e3421ad7 	movt	r1, #10967	@ 0x2ad7
    1e60:	e0861001 	add	r1, r6, r1
    1e64:	e59d6010 	ldr	r6, [sp, #16]
    1e68:	e081c00c 	add	ip, r1, ip
    1e6c:	e1e0100e 	mvn	r1, lr
    1e70:	e1811002 	orr	r1, r1, r2
    1e74:	e0211003 	eor	r1, r1, r3
    1e78:	e1e03003 	mvn	r3, r3
    1e7c:	e081100c 	add	r1, r1, ip
    1e80:	e590c008 	ldr	ip, [r0, #8]
    1e84:	e08218e1 	add	r1, r2, r1, ror #17
    1e88:	e1833001 	orr	r3, r3, r1
    1e8c:	e0233002 	eor	r3, r3, r2
    1e90:	e0852001 	add	r2, r5, r1
    1e94:	e08c1001 	add	r1, ip, r1
    1e98:	e5801008 	str	r1, [r0, #8]
    1e9c:	e30d1391 	movw	r1, #54161	@ 0xd391
    1ea0:	e34e1b86 	movt	r1, #60294	@ 0xeb86
    1ea4:	e0861001 	add	r1, r6, r1
    1ea8:	e081100e 	add	r1, r1, lr
    1eac:	e0833001 	add	r3, r3, r1
    1eb0:	e08235e3 	add	r3, r2, r3, ror #11
    1eb4:	e5803004 	str	r3, [r0, #4]
    1eb8:	e28dd034 	add	sp, sp, #52	@ 0x34
    1ebc:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

00001ec0 <MD5Init>:
    1ec0:	e30a3b89 	movw	r3, #43913	@ 0xab89
    1ec4:	e302c301 	movw	ip, #8961	@ 0x2301
    1ec8:	e34e3fcd 	movt	r3, #61389	@ 0xefcd
    1ecc:	e30d1cfe 	movw	r1, #56574	@ 0xdcfe
    1ed0:	e3052476 	movw	r2, #21622	@ 0x5476
    1ed4:	e346c745 	movt	ip, #26437	@ 0x6745
    1ed8:	e34918ba 	movt	r1, #39098	@ 0x98ba
    1edc:	e3412032 	movt	r2, #4146	@ 0x1032
    1ee0:	e5803004 	str	r3, [r0, #4]
    1ee4:	e3a03000 	mov	r3, #0
    1ee8:	e580c000 	str	ip, [r0]
    1eec:	e5801008 	str	r1, [r0, #8]
    1ef0:	e1c020fc 	strd	r2, [r0, #12]
    1ef4:	e5803014 	str	r3, [r0, #20]
    1ef8:	e12fff1e 	bx	lr

00001efc <MD5Update>:
    1efc:	e92d4ff8 	push	{r3, r4, r5, r6, r7, r8, r9, sl, fp, lr}
    1f00:	e1a06003 	mov	r6, r3
    1f04:	e5904010 	ldr	r4, [r0, #16]
    1f08:	e1a03182 	lsl	r3, r2, #3
    1f0c:	e1a05002 	mov	r5, r2
    1f10:	e1a0a001 	mov	sl, r1
    1f14:	e0933004 	adds	r3, r3, r4
    1f18:	e7e541d4 	ubfx	r4, r4, #3, #6
    1f1c:	e5803010 	str	r3, [r0, #16]
    1f20:	e5903014 	ldr	r3, [r0, #20]
    1f24:	22833001 	addcs	r3, r3, #1
    1f28:	e3540000 	cmp	r4, #0
    1f2c:	e0833ea2 	add	r3, r3, r2, lsr #29
    1f30:	e5803014 	str	r3, [r0, #20]
    1f34:	0a000011 	beq	1f80 <MD5Update+0x84>
    1f38:	e2641040 	rsb	r1, r4, #64	@ 0x40
    1f3c:	e2808018 	add	r8, r0, #24
    1f40:	e1520001 	cmp	r2, r1
    1f44:	e0883004 	add	r3, r8, r4
    1f48:	3a000051 	bcc	2094 <_HEAP_SIZE+0x94>
    1f4c:	e3560000 	cmp	r6, #0
    1f50:	1a00005a 	bne	20c0 <_HEAP_SIZE+0xc0>
    1f54:	e2433001 	sub	r3, r3, #1
    1f58:	e08a7001 	add	r7, sl, r1
    1f5c:	e4da2001 	ldrb	r2, [sl], #1
    1f60:	e15a0007 	cmp	sl, r7
    1f64:	e5e32001 	strb	r2, [r3, #1]!
    1f68:	1afffffb 	bne	1f5c <MD5Update+0x60>
    1f6c:	e2455040 	sub	r5, r5, #64	@ 0x40
    1f70:	e1a0a007 	mov	sl, r7
    1f74:	e0845005 	add	r5, r4, r5
    1f78:	e1a01008 	mov	r1, r8
    1f7c:	ebfffd4e 	bl	14bc <MD5Transform>
    1f80:	e355003f 	cmp	r5, #63	@ 0x3f
    1f84:	9a000017 	bls	1fe8 <MD5Update+0xec>
    1f88:	e2459040 	sub	r9, r5, #64	@ 0x40
    1f8c:	e28a7080 	add	r7, sl, #128	@ 0x80
    1f90:	e3c9303f 	bic	r3, r9, #63	@ 0x3f
    1f94:	e1a09329 	lsr	r9, r9, #6
    1f98:	e28a4040 	add	r4, sl, #64	@ 0x40
    1f9c:	e0877003 	add	r7, r7, r3
    1fa0:	e2808018 	add	r8, r0, #24
    1fa4:	e280b05c 	add	fp, r0, #92	@ 0x5c
    1fa8:	e3560000 	cmp	r6, #0
    1fac:	1a000018 	bne	2014 <_HEAP_SIZE+0x14>
    1fb0:	e2443040 	sub	r3, r4, #64	@ 0x40
    1fb4:	e2802017 	add	r2, r0, #23
    1fb8:	e4d31001 	ldrb	r1, [r3], #1
    1fbc:	e1530004 	cmp	r3, r4
    1fc0:	e5e21001 	strb	r1, [r2, #1]!
    1fc4:	1afffffb 	bne	1fb8 <MD5Update+0xbc>
    1fc8:	e1a01008 	mov	r1, r8
    1fcc:	e2844040 	add	r4, r4, #64	@ 0x40
    1fd0:	ebfffd39 	bl	14bc <MD5Transform>
    1fd4:	e1540007 	cmp	r4, r7
    1fd8:	1afffff2 	bne	1fa8 <MD5Update+0xac>
    1fdc:	e2899001 	add	r9, r9, #1
    1fe0:	e205503f 	and	r5, r5, #63	@ 0x3f
    1fe4:	e08aa309 	add	sl, sl, r9, lsl #6
    1fe8:	e3560000 	cmp	r6, #0
    1fec:	1a000017 	bne	2050 <_HEAP_SIZE+0x50>
    1ff0:	e3550000 	cmp	r5, #0
    1ff4:	08bd8ff8 	popeq	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
    1ff8:	e2800017 	add	r0, r0, #23
    1ffc:	e08a5005 	add	r5, sl, r5
    2000:	e4da3001 	ldrb	r3, [sl], #1
    2004:	e155000a 	cmp	r5, sl
    2008:	e5e03001 	strb	r3, [r0, #1]!
    200c:	1afffffb 	bne	2000 <_HEAP_SIZE>
    2010:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
    2014:	e280c01c 	add	ip, r0, #28
    2018:	e244303c 	sub	r3, r4, #60	@ 0x3c
    201c:	e5532001 	ldrb	r2, [r3, #-1]
    2020:	e2833004 	add	r3, r3, #4
    2024:	e28cc004 	add	ip, ip, #4
    2028:	e15c000b 	cmp	ip, fp
    202c:	e54c2008 	strb	r2, [ip, #-8]
    2030:	e5532006 	ldrb	r2, [r3, #-6]
    2034:	e54c2007 	strb	r2, [ip, #-7]
    2038:	e5532007 	ldrb	r2, [r3, #-7]
    203c:	e54c2006 	strb	r2, [ip, #-6]
    2040:	e5532008 	ldrb	r2, [r3, #-8]
    2044:	e54c2005 	strb	r2, [ip, #-5]
    2048:	1afffff3 	bne	201c <_HEAP_SIZE+0x1c>
    204c:	eaffffdd 	b	1fc8 <MD5Update+0xcc>
    2050:	e1b03125 	lsrs	r3, r5, #2
    2054:	08bd8ff8 	popeq	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
    2058:	e0803103 	add	r3, r0, r3, lsl #2
    205c:	e28aa004 	add	sl, sl, #4
    2060:	e55a2001 	ldrb	r2, [sl, #-1]
    2064:	e28aa004 	add	sl, sl, #4
    2068:	e2800004 	add	r0, r0, #4
    206c:	e1530000 	cmp	r3, r0
    2070:	e5c02014 	strb	r2, [r0, #20]
    2074:	e55a2006 	ldrb	r2, [sl, #-6]
    2078:	e5c02015 	strb	r2, [r0, #21]
    207c:	e55a2007 	ldrb	r2, [sl, #-7]
    2080:	e5c02016 	strb	r2, [r0, #22]
    2084:	e55a2008 	ldrb	r2, [sl, #-8]
    2088:	e5c02017 	strb	r2, [r0, #23]
    208c:	1afffff3 	bne	2060 <_HEAP_SIZE+0x60>
    2090:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
    2094:	e3560000 	cmp	r6, #0
    2098:	1a00001b 	bne	210c <_HEAP_SIZE+0x10c>
    209c:	e3520000 	cmp	r2, #0
    20a0:	08bd8ff8 	popeq	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
    20a4:	e2433001 	sub	r3, r3, #1
    20a8:	e08a5002 	add	r5, sl, r2
    20ac:	e4da2001 	ldrb	r2, [sl], #1
    20b0:	e15a0005 	cmp	sl, r5
    20b4:	e5e32001 	strb	r2, [r3, #1]!
    20b8:	1afffffb 	bne	20ac <_HEAP_SIZE+0xac>
    20bc:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
    20c0:	e1b0e121 	lsrs	lr, r1, #2
    20c4:	12833004 	addne	r3, r3, #4
    20c8:	128a2004 	addne	r2, sl, #4
    20cc:	1083e10e 	addne	lr, r3, lr, lsl #2
    20d0:	0a00000b 	beq	2104 <_HEAP_SIZE+0x104>
    20d4:	e552c001 	ldrb	ip, [r2, #-1]
    20d8:	e2833004 	add	r3, r3, #4
    20dc:	e2822004 	add	r2, r2, #4
    20e0:	e543c008 	strb	ip, [r3, #-8]
    20e4:	e552c006 	ldrb	ip, [r2, #-6]
    20e8:	e543c007 	strb	ip, [r3, #-7]
    20ec:	e552c007 	ldrb	ip, [r2, #-7]
    20f0:	e543c006 	strb	ip, [r3, #-6]
    20f4:	e552c008 	ldrb	ip, [r2, #-8]
    20f8:	e543c005 	strb	ip, [r3, #-5]
    20fc:	e153000e 	cmp	r3, lr
    2100:	1afffff3 	bne	20d4 <_HEAP_SIZE+0xd4>
    2104:	e08a7001 	add	r7, sl, r1
    2108:	eaffff97 	b	1f6c <MD5Update+0x70>
    210c:	e1b01122 	lsrs	r1, r2, #2
    2110:	08bd8ff8 	popeq	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}
    2114:	e2811001 	add	r1, r1, #1
    2118:	e2832004 	add	r2, r3, #4
    211c:	e0833101 	add	r3, r3, r1, lsl #2
    2120:	e28aa004 	add	sl, sl, #4
    2124:	e55a1001 	ldrb	r1, [sl, #-1]
    2128:	e28aa004 	add	sl, sl, #4
    212c:	e2822004 	add	r2, r2, #4
    2130:	e1530002 	cmp	r3, r2
    2134:	e5421008 	strb	r1, [r2, #-8]
    2138:	e55a1006 	ldrb	r1, [sl, #-6]
    213c:	e5421007 	strb	r1, [r2, #-7]
    2140:	e55a1007 	ldrb	r1, [sl, #-7]
    2144:	e5421006 	strb	r1, [r2, #-6]
    2148:	e55a1008 	ldrb	r1, [sl, #-8]
    214c:	e5421005 	strb	r1, [r2, #-5]
    2150:	1afffff3 	bne	2124 <_HEAP_SIZE+0x124>
    2154:	e8bd8ff8 	pop	{r3, r4, r5, r6, r7, r8, r9, sl, fp, pc}

00002158 <MD5Final>:
    2158:	e5903010 	ldr	r3, [r0, #16]
    215c:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
    2160:	e2806018 	add	r6, r0, #24
    2164:	e1a07002 	mov	r7, r2
    2168:	e3e0207f 	mvn	r2, #127	@ 0x7f
    216c:	e7e531d3 	ubfx	r3, r3, #3, #6
    2170:	e1a04000 	mov	r4, r0
    2174:	e7c62003 	strb	r2, [r6, r3]
    2178:	e263203f 	rsb	r2, r3, #63	@ 0x3f
    217c:	e3520007 	cmp	r2, #7
    2180:	e0860003 	add	r0, r6, r3
    2184:	e1a05001 	mov	r5, r1
    2188:	e2800001 	add	r0, r0, #1
    218c:	8a00001a 	bhi	21fc <MD5Final+0xa4>
    2190:	e3520000 	cmp	r2, #0
    2194:	0a000001 	beq	21a0 <MD5Final+0x48>
    2198:	e3a01000 	mov	r1, #0
    219c:	fa000e78 	blx	5b84 <memset>
    21a0:	e1a01006 	mov	r1, r6
    21a4:	e1a00004 	mov	r0, r4
    21a8:	ebfffcc3 	bl	14bc <MD5Transform>
    21ac:	e3a02038 	mov	r2, #56	@ 0x38
    21b0:	e3a01000 	mov	r1, #0
    21b4:	e1a00006 	mov	r0, r6
    21b8:	fa000e71 	blx	5b84 <memset>
    21bc:	e5943014 	ldr	r3, [r4, #20]
    21c0:	e1a00004 	mov	r0, r4
    21c4:	e1a01006 	mov	r1, r6
    21c8:	e5843054 	str	r3, [r4, #84]	@ 0x54
    21cc:	e5943010 	ldr	r3, [r4, #16]
    21d0:	e5843050 	str	r3, [r4, #80]	@ 0x50
    21d4:	ebfffcb8 	bl	14bc <MD5Transform>
    21d8:	e3570000 	cmp	r7, #0
    21dc:	1a00000c 	bne	2214 <MD5Final+0xbc>
    21e0:	e2842010 	add	r2, r4, #16
    21e4:	e2451001 	sub	r1, r5, #1
    21e8:	e4d03001 	ldrb	r3, [r0], #1
    21ec:	e1500002 	cmp	r0, r2
    21f0:	e5e13001 	strb	r3, [r1, #1]!
    21f4:	1afffffb 	bne	21e8 <MD5Final+0x90>
    21f8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
    21fc:	e3530037 	cmp	r3, #55	@ 0x37
    2200:	0affffed 	beq	21bc <MD5Final+0x64>
    2204:	e2632037 	rsb	r2, r3, #55	@ 0x37
    2208:	e3a01000 	mov	r1, #0
    220c:	fa000e5c 	blx	5b84 <memset>
    2210:	eaffffe9 	b	21bc <MD5Final+0x64>
    2214:	e2852004 	add	r2, r5, #4
    2218:	e2843004 	add	r3, r4, #4
    221c:	e2851014 	add	r1, r5, #20
    2220:	e5530001 	ldrb	r0, [r3, #-1]
    2224:	e2833004 	add	r3, r3, #4
    2228:	e2822004 	add	r2, r2, #4
    222c:	e1510002 	cmp	r1, r2
    2230:	e5420008 	strb	r0, [r2, #-8]
    2234:	e5530006 	ldrb	r0, [r3, #-6]
    2238:	e5420007 	strb	r0, [r2, #-7]
    223c:	e5530007 	ldrb	r0, [r3, #-7]
    2240:	e5420006 	strb	r0, [r2, #-6]
    2244:	e5530008 	ldrb	r0, [r3, #-8]
    2248:	e5420005 	strb	r0, [r2, #-5]
    224c:	1afffff3 	bne	2220 <MD5Final+0xc8>
    2250:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

00002254 <md5>:
    2254:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
    2258:	e1a07003 	mov	r7, r3
    225c:	e30a3b89 	movw	r3, #43913	@ 0xab89
    2260:	e24dd06c 	sub	sp, sp, #108	@ 0x6c
    2264:	e34e3fcd 	movt	r3, #61389	@ 0xefcd
    2268:	e351003f 	cmp	r1, #63	@ 0x3f
    226c:	e58d3014 	str	r3, [sp, #20]
    2270:	e30d3cfe 	movw	r3, #56574	@ 0xdcfe
    2274:	e34938ba 	movt	r3, #39098	@ 0x98ba
    2278:	e302c301 	movw	ip, #8961	@ 0x2301
    227c:	e58d3018 	str	r3, [sp, #24]
    2280:	e3053476 	movw	r3, #21622	@ 0x5476
    2284:	e3413032 	movt	r3, #4146	@ 0x1032
    2288:	e346c745 	movt	ip, #26437	@ 0x6745
    228c:	e58d301c 	str	r3, [sp, #28]
    2290:	e1a03181 	lsl	r3, r1, #3
    2294:	e1a09001 	mov	r9, r1
    2298:	e58dc010 	str	ip, [sp, #16]
    229c:	e58d3020 	str	r3, [sp, #32]
    22a0:	e1a03ea1 	lsr	r3, r1, #29
    22a4:	e1a0a000 	mov	sl, r0
    22a8:	e1a05002 	mov	r5, r2
    22ac:	928d4028 	addls	r4, sp, #40	@ 0x28
    22b0:	928d6010 	addls	r6, sp, #16
    22b4:	e58d3024 	str	r3, [sp, #36]	@ 0x24
    22b8:	9a000027 	bls	235c <md5+0x108>
    22bc:	e2413040 	sub	r3, r1, #64	@ 0x40
    22c0:	e280b004 	add	fp, r0, #4
    22c4:	e3c3803f 	bic	r8, r3, #63	@ 0x3f
    22c8:	e1a03323 	lsr	r3, r3, #6
    22cc:	e2802044 	add	r2, r0, #68	@ 0x44
    22d0:	e58d500c 	str	r5, [sp, #12]
    22d4:	e28d6010 	add	r6, sp, #16
    22d8:	e98d0208 	stmib	sp, {r3, r9}
    22dc:	e0888002 	add	r8, r8, r2
    22e0:	e28d4028 	add	r4, sp, #40	@ 0x28
    22e4:	e1a0500b 	mov	r5, fp
    22e8:	e1a09006 	mov	r9, r6
    22ec:	e3570000 	cmp	r7, #0
    22f0:	1a000045 	bne	240c <md5+0x1b8>
    22f4:	e245c004 	sub	ip, r5, #4
    22f8:	e1a0b004 	mov	fp, r4
    22fc:	e285603c 	add	r6, r5, #60	@ 0x3c
    2300:	e59c0000 	ldr	r0, [ip]
    2304:	e28cc010 	add	ip, ip, #16
    2308:	e51c100c 	ldr	r1, [ip, #-12]
    230c:	e1a0e00b 	mov	lr, fp
    2310:	e51c2008 	ldr	r2, [ip, #-8]
    2314:	e28bb010 	add	fp, fp, #16
    2318:	e51c3004 	ldr	r3, [ip, #-4]
    231c:	e15c0006 	cmp	ip, r6
    2320:	e8ae000f 	stmia	lr!, {r0, r1, r2, r3}
    2324:	1afffff5 	bne	2300 <md5+0xac>
    2328:	e1a01004 	mov	r1, r4
    232c:	e1a00009 	mov	r0, r9
    2330:	e2855040 	add	r5, r5, #64	@ 0x40
    2334:	ebfffc60 	bl	14bc <MD5Transform>
    2338:	e1550008 	cmp	r5, r8
    233c:	1affffea 	bne	22ec <md5+0x98>
    2340:	e59d3004 	ldr	r3, [sp, #4]
    2344:	e1a06009 	mov	r6, r9
    2348:	e59d9008 	ldr	r9, [sp, #8]
    234c:	e59d500c 	ldr	r5, [sp, #12]
    2350:	e2833001 	add	r3, r3, #1
    2354:	e08aa303 	add	sl, sl, r3, lsl #6
    2358:	e209903f 	and	r9, r9, #63	@ 0x3f
    235c:	e3570000 	cmp	r7, #0
    2360:	1a000040 	bne	2468 <md5+0x214>
    2364:	e3590000 	cmp	r9, #0
    2368:	0a000003 	beq	237c <md5+0x128>
    236c:	e1a02009 	mov	r2, r9
    2370:	e1a0100a 	mov	r1, sl
    2374:	e1a00004 	mov	r0, r4
    2378:	eb000e50 	bl	5cc0 <memcpy>
    237c:	e59d3020 	ldr	r3, [sp, #32]
    2380:	e3e0207f 	mvn	r2, #127	@ 0x7f
    2384:	e7e531d3 	ubfx	r3, r3, #3, #6
    2388:	e7c42003 	strb	r2, [r4, r3]
    238c:	e263203f 	rsb	r2, r3, #63	@ 0x3f
    2390:	e3520007 	cmp	r2, #7
    2394:	e0840003 	add	r0, r4, r3
    2398:	e2800001 	add	r0, r0, #1
    239c:	8a00002b 	bhi	2450 <md5+0x1fc>
    23a0:	e3520000 	cmp	r2, #0
    23a4:	0a000001 	beq	23b0 <md5+0x15c>
    23a8:	e3a01000 	mov	r1, #0
    23ac:	fa000df4 	blx	5b84 <memset>
    23b0:	e1a01004 	mov	r1, r4
    23b4:	e1a00006 	mov	r0, r6
    23b8:	ebfffc3f 	bl	14bc <MD5Transform>
    23bc:	e3a02038 	mov	r2, #56	@ 0x38
    23c0:	e3a01000 	mov	r1, #0
    23c4:	e1a00004 	mov	r0, r4
    23c8:	fa000ded 	blx	5b84 <memset>
    23cc:	e59d3024 	ldr	r3, [sp, #36]	@ 0x24
    23d0:	e1a01004 	mov	r1, r4
    23d4:	e1a00006 	mov	r0, r6
    23d8:	e58d3064 	str	r3, [sp, #100]	@ 0x64
    23dc:	e59d3020 	ldr	r3, [sp, #32]
    23e0:	e58d3060 	str	r3, [sp, #96]	@ 0x60
    23e4:	ebfffc34 	bl	14bc <MD5Transform>
    23e8:	e3570000 	cmp	r7, #0
    23ec:	1a000030 	bne	24b4 <md5+0x260>
    23f0:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
    23f4:	e5850000 	str	r0, [r5]
    23f8:	e5851004 	str	r1, [r5, #4]
    23fc:	e5852008 	str	r2, [r5, #8]
    2400:	e585300c 	str	r3, [r5, #12]
    2404:	e28dd06c 	add	sp, sp, #108	@ 0x6c
    2408:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
    240c:	e1a02005 	mov	r2, r5
    2410:	e1a0c004 	mov	ip, r4
    2414:	e5520001 	ldrb	r0, [r2, #-1]
    2418:	e3a03000 	mov	r3, #0
    241c:	e5521002 	ldrb	r1, [r2, #-2]
    2420:	e2822004 	add	r2, r2, #4
    2424:	e7c73010 	bfi	r3, r0, #0, #8
    2428:	e7cf3411 	bfi	r3, r1, #8, #8
    242c:	e5521007 	ldrb	r1, [r2, #-7]
    2430:	e7d73811 	bfi	r3, r1, #16, #8
    2434:	e5521008 	ldrb	r1, [r2, #-8]
    2438:	e7df3c11 	bfi	r3, r1, #24, #8
    243c:	e48c3004 	str	r3, [ip], #4
    2440:	e28d3068 	add	r3, sp, #104	@ 0x68
    2444:	e15c0003 	cmp	ip, r3
    2448:	1afffff1 	bne	2414 <md5+0x1c0>
    244c:	eaffffb5 	b	2328 <md5+0xd4>
    2450:	e3530037 	cmp	r3, #55	@ 0x37
    2454:	0affffdc 	beq	23cc <md5+0x178>
    2458:	e2632037 	rsb	r2, r3, #55	@ 0x37
    245c:	e3a01000 	mov	r1, #0
    2460:	fa000dc7 	blx	5b84 <memset>
    2464:	eaffffd8 	b	23cc <md5+0x178>
    2468:	e1b02129 	lsrs	r2, r9, #2
    246c:	0affffc2 	beq	237c <md5+0x128>
    2470:	e28aa004 	add	sl, sl, #4
    2474:	e1a01004 	mov	r1, r4
    2478:	e08a2102 	add	r2, sl, r2, lsl #2
    247c:	e55a8001 	ldrb	r8, [sl, #-1]
    2480:	e3a03000 	mov	r3, #0
    2484:	e55ae002 	ldrb	lr, [sl, #-2]
    2488:	e28aa004 	add	sl, sl, #4
    248c:	e55ac007 	ldrb	ip, [sl, #-7]
    2490:	e55a0008 	ldrb	r0, [sl, #-8]
    2494:	e7c73018 	bfi	r3, r8, #0, #8
    2498:	e7cf341e 	bfi	r3, lr, #8, #8
    249c:	e152000a 	cmp	r2, sl
    24a0:	e7d7381c 	bfi	r3, ip, #16, #8
    24a4:	e7df3c10 	bfi	r3, r0, #24, #8
    24a8:	e4813004 	str	r3, [r1], #4
    24ac:	1afffff2 	bne	247c <md5+0x228>
    24b0:	eaffffb1 	b	237c <md5+0x128>
    24b4:	e28d3014 	add	r3, sp, #20
    24b8:	e2854010 	add	r4, r5, #16
    24bc:	e553e001 	ldrb	lr, [r3, #-1]
    24c0:	e3a02000 	mov	r2, #0
    24c4:	e553c002 	ldrb	ip, [r3, #-2]
    24c8:	e2833004 	add	r3, r3, #4
    24cc:	e5530007 	ldrb	r0, [r3, #-7]
    24d0:	e5531008 	ldrb	r1, [r3, #-8]
    24d4:	e7c7201e 	bfi	r2, lr, #0, #8
    24d8:	e7cf241c 	bfi	r2, ip, #8, #8
    24dc:	e7d72810 	bfi	r2, r0, #16, #8
    24e0:	e7df2c11 	bfi	r2, r1, #24, #8
    24e4:	e4852004 	str	r2, [r5], #4
    24e8:	e1550004 	cmp	r5, r4
    24ec:	1afffff2 	bne	24bc <md5+0x268>
    24f0:	e28dd06c 	add	sp, sp, #108	@ 0x6c
    24f4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}

000024f8 <InitNor>:
    24f8:	e30133f8 	movw	r3, #5112	@ 0x13f8
    24fc:	e3a024e2 	mov	r2, #-503316480	@ 0xe2000000
    2500:	e3403001 	movt	r3, #1
    2504:	e5832000 	str	r2, [r3]
    2508:	e12fff1e 	bx	lr

0000250c <NorAccess>:
    250c:	e3120003 	tst	r2, #3
    2510:	e30133f8 	movw	r3, #5112	@ 0x13f8
    2514:	13c22003 	bicne	r2, r2, #3
    2518:	e3403001 	movt	r3, #1
    251c:	12822004 	addne	r2, r2, #4
    2520:	e5933000 	ldr	r3, [r3]
    2524:	e1b02122 	lsrs	r2, r2, #2
    2528:	e0800003 	add	r0, r0, r3
    252c:	0a000007 	beq	2550 <NorAccess+0x44>
    2530:	e0803102 	add	r3, r0, r2, lsl #2
    2534:	e0411000 	sub	r1, r1, r0
    2538:	e590c000 	ldr	ip, [r0]
    253c:	e0802001 	add	r2, r0, r1
    2540:	e2800004 	add	r0, r0, #4
    2544:	e1500003 	cmp	r0, r3
    2548:	e582c000 	str	ip, [r2]
    254c:	1afffff9 	bne	2538 <NorAccess+0x2c>
    2550:	e3a00000 	mov	r0, #0
    2554:	e12fff1e 	bx	lr

00002558 <InitPcap>:
    2558:	e92d4010 	push	{r4, lr}
    255c:	e3014404 	movw	r4, #5124	@ 0x1404
    2560:	e3404001 	movt	r4, #1
    2564:	e3a00000 	mov	r0, #0
    2568:	e2843004 	add	r3, r4, #4
    256c:	e5843000 	str	r3, [r4]
    2570:	eb00061e 	bl	3df0 <XDcfg_LookupConfig>
    2574:	e1a01000 	mov	r1, r0
    2578:	e5940000 	ldr	r0, [r4]
    257c:	e5912004 	ldr	r2, [r1, #4]
    2580:	eb000245 	bl	2e9c <XDcfg_CfgInitialize>
    2584:	e2500000 	subs	r0, r0, #0
    2588:	13a00001 	movne	r0, #1
    258c:	e8bd8010 	pop	{r4, pc}

00002590 <FabricInit>:
    2590:	e92d40f0 	push	{r4, r5, r6, r7, lr}
    2594:	e3014404 	movw	r4, #5124	@ 0x1404
    2598:	e24dd014 	sub	sp, sp, #20
    259c:	e3a00000 	mov	r0, #0
    25a0:	e3a01000 	mov	r1, #0
    25a4:	e30133f4 	movw	r3, #5108	@ 0x13f4
    25a8:	e3404001 	movt	r4, #1
    25ac:	e1cd00f0 	strd	r0, [sp]
    25b0:	e1cd00f8 	strd	r0, [sp, #8]
    25b4:	e3a0233e 	mov	r2, #-134217728	@ 0xf8000000
    25b8:	e5940000 	ldr	r0, [r4]
    25bc:	e3403001 	movt	r3, #1
    25c0:	e3a0100a 	mov	r1, #10
    25c4:	e5821900 	str	r1, [r2, #2304]	@ 0x900
    25c8:	e5932000 	ldr	r2, [r3]
    25cc:	e5903004 	ldr	r3, [r0, #4]
    25d0:	e3520001 	cmp	r2, #1
    25d4:	e5936000 	ldr	r6, [r3]
    25d8:	9a000004 	bls	25f0 <FabricInit+0x60>
    25dc:	eb00041b 	bl	3650 <XDcfg_GetMiscControlRegister>
    25e0:	e3100c01 	tst	r0, #256	@ 0x100
    25e4:	0a000039 	beq	26d0 <FabricInit+0x140>
    25e8:	e5940000 	ldr	r0, [r4]
    25ec:	e5903004 	ldr	r3, [r0, #4]
    25f0:	e3867101 	orr	r7, r6, #1073741824	@ 0x40000000
    25f4:	e3c66101 	bic	r6, r6, #1073741824	@ 0x40000000
    25f8:	e5837000 	str	r7, [r3]
    25fc:	eb0002d6 	bl	315c <XDcfg_GetControlRegister>
    2600:	e3100a01 	tst	r0, #4096	@ 0x1000
    2604:	1a00003f 	bne	2708 <FabricInit+0x178>
    2608:	e5943000 	ldr	r3, [r4]
    260c:	e5933004 	ldr	r3, [r3, #4]
    2610:	e5836000 	str	r6, [r3]
    2614:	e30c55f0 	movw	r5, #50672	@ 0xc5f0
    2618:	e1a0000d 	mov	r0, sp
    261c:	e3405094 	movt	r5, #148	@ 0x94
    2620:	eb000bf9 	bl	560c <XTime_GetTime>
    2624:	e5940000 	ldr	r0, [r4]
    2628:	eb000388 	bl	3450 <XDcfg_GetStatusRegister>
    262c:	e1a03000 	mov	r3, r0
    2630:	e28d0008 	add	r0, sp, #8
    2634:	e3130010 	tst	r3, #16
    2638:	0a000027 	beq	26dc <FabricInit+0x14c>
    263c:	eb000bf2 	bl	560c <XTime_GetTime>
    2640:	e59d3000 	ldr	r3, [sp]
    2644:	e1cd00d8 	ldrd	r0, [sp, #8]
    2648:	e59d2004 	ldr	r2, [sp, #4]
    264c:	e0933005 	adds	r3, r3, r5
    2650:	e2a22000 	adc	r2, r2, #0
    2654:	e1500003 	cmp	r0, r3
    2658:	e0d11002 	sbcs	r1, r1, r2
    265c:	2afffff0 	bcs	2624 <FabricInit+0x94>
    2660:	e5940000 	ldr	r0, [r4]
    2664:	e5903004 	ldr	r3, [r0, #4]
    2668:	e5837000 	str	r7, [r3]
    266c:	eb0002ba 	bl	315c <XDcfg_GetControlRegister>
    2670:	e3100a01 	tst	r0, #4096	@ 0x1000
    2674:	1a00002b 	bne	2728 <FabricInit+0x198>
    2678:	e5943000 	ldr	r3, [r4]
    267c:	e5933004 	ldr	r3, [r3, #4]
    2680:	e5836000 	str	r6, [r3]
    2684:	e30c55f0 	movw	r5, #50672	@ 0xc5f0
    2688:	e1a0000d 	mov	r0, sp
    268c:	e3405094 	movt	r5, #148	@ 0x94
    2690:	eb000bdd 	bl	560c <XTime_GetTime>
    2694:	e5940000 	ldr	r0, [r4]
    2698:	eb00036c 	bl	3450 <XDcfg_GetStatusRegister>
    269c:	e1a03000 	mov	r3, r0
    26a0:	e28d0008 	add	r0, sp, #8
    26a4:	e3130010 	tst	r3, #16
    26a8:	0a00000b 	beq	26dc <FabricInit+0x14c>
    26ac:	eb000bd6 	bl	560c <XTime_GetTime>
    26b0:	e59d3000 	ldr	r3, [sp]
    26b4:	e1cd00d8 	ldrd	r0, [sp, #8]
    26b8:	e59d2004 	ldr	r2, [sp, #4]
    26bc:	e0933005 	adds	r3, r3, r5
    26c0:	e2a22000 	adc	r2, r2, #0
    26c4:	e1500003 	cmp	r0, r3
    26c8:	e0d11002 	sbcs	r1, r1, r2
    26cc:	2afffff0 	bcs	2694 <FabricInit+0x104>
    26d0:	e3a00001 	mov	r0, #1
    26d4:	e28dd014 	add	sp, sp, #20
    26d8:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
    26dc:	e5940000 	ldr	r0, [r4]
    26e0:	e5903004 	ldr	r3, [r0, #4]
    26e4:	e5837000 	str	r7, [r3]
    26e8:	eb000358 	bl	3450 <XDcfg_GetStatusRegister>
    26ec:	e3100010 	tst	r0, #16
    26f0:	e5940000 	ldr	r0, [r4]
    26f4:	0afffffb 	beq	26e8 <FabricInit+0x158>
    26f8:	eb000354 	bl	3450 <XDcfg_GetStatusRegister>
    26fc:	e3a00000 	mov	r0, #0
    2700:	e28dd014 	add	sp, sp, #20
    2704:	e8bd80f0 	pop	{r4, r5, r6, r7, pc}
    2708:	e3010388 	movw	r0, #5000	@ 0x1388
    270c:	eb000bb4 	bl	55e4 <usleep>
    2710:	e5943000 	ldr	r3, [r4]
    2714:	e3010388 	movw	r0, #5000	@ 0x1388
    2718:	e5933004 	ldr	r3, [r3, #4]
    271c:	e5836000 	str	r6, [r3]
    2720:	eb000baf 	bl	55e4 <usleep>
    2724:	eaffffba 	b	2614 <FabricInit+0x84>
    2728:	e3010388 	movw	r0, #5000	@ 0x1388
    272c:	eb000bac 	bl	55e4 <usleep>
    2730:	e5943000 	ldr	r3, [r4]
    2734:	e3010388 	movw	r0, #5000	@ 0x1388
    2738:	e5933004 	ldr	r3, [r3, #4]
    273c:	e5836000 	str	r6, [r3]
    2740:	eb000ba7 	bl	55e4 <usleep>
    2744:	eaffffce 	b	2684 <FabricInit+0xf4>

00002748 <ClearPcapStatus>:
    2748:	e92d4070 	push	{r4, r5, r6, lr}
    274c:	e3014404 	movw	r4, #5124	@ 0x1404
    2750:	e3404001 	movt	r4, #1
    2754:	e3e01000 	mvn	r1, #0
    2758:	e5940000 	ldr	r0, [r4]
    275c:	eb000539 	bl	3c48 <XDcfg_IntrClear>
    2760:	e5940000 	ldr	r0, [r4]
    2764:	eb000517 	bl	3bc8 <XDcfg_IntrGetStatus>
    2768:	e30c3840 	movw	r3, #51264	@ 0xc840
    276c:	e3403074 	movt	r3, #116	@ 0x74
    2770:	e0105003 	ands	r5, r0, r3
    2774:	0a000002 	beq	2784 <ClearPcapStatus+0x3c>
    2778:	e3a05001 	mov	r5, #1
    277c:	e1a00005 	mov	r0, r5
    2780:	e8bd8070 	pop	{r4, r5, r6, pc}
    2784:	e5940000 	ldr	r0, [r4]
    2788:	eb000330 	bl	3450 <XDcfg_GetStatusRegister>
    278c:	e2506000 	subs	r6, r0, #0
    2790:	b3a05015 	movlt	r5, #21
    2794:	bafffff8 	blt	277c <ClearPcapStatus+0x34>
    2798:	e3160101 	tst	r6, #1073741824	@ 0x40000000
    279c:	0a000006 	beq	27bc <ClearPcapStatus+0x74>
    27a0:	e3160203 	tst	r6, #805306368	@ 0x30000000
    27a4:	0afffff4 	beq	277c <ClearPcapStatus+0x34>
    27a8:	e5940000 	ldr	r0, [r4]
    27ac:	e3861203 	orr	r1, r6, #805306368	@ 0x30000000
    27b0:	eb000307 	bl	33d4 <XDcfg_SetStatusRegister>
    27b4:	e1a00005 	mov	r0, r5
    27b8:	e8bd8070 	pop	{r4, r5, r6, pc}
    27bc:	e5940000 	ldr	r0, [r4]
    27c0:	eb000500 	bl	3bc8 <XDcfg_IntrGetStatus>
    27c4:	e3100a02 	tst	r0, #8192	@ 0x2000
    27c8:	0affffea 	beq	2778 <ClearPcapStatus+0x30>
    27cc:	e5940000 	ldr	r0, [r4]
    27d0:	e3a01a02 	mov	r1, #8192	@ 0x2000
    27d4:	eb00051b 	bl	3c48 <XDcfg_IntrClear>
    27d8:	eafffff0 	b	27a0 <ClearPcapStatus+0x58>

000027dc <PcapDataTransfer>:
    27dc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
    27e0:	e24dd008 	sub	sp, sp, #8
    27e4:	e59dc020 	ldr	ip, [sp, #32]
    27e8:	e1a05000 	mov	r5, r0
    27ec:	e1a07001 	mov	r7, r1
    27f0:	e1a06002 	mov	r6, r2
    27f4:	e1a04003 	mov	r4, r3
    27f8:	e35c0000 	cmp	ip, #0
    27fc:	13a08004 	movne	r8, #4
    2800:	03a08005 	moveq	r8, #5
    2804:	ebffffcf 	bl	2748 <ClearPcapStatus>
    2808:	e3500000 	cmp	r0, #0
    280c:	0a000002 	beq	281c <PcapDataTransfer+0x40>
    2810:	e3a00001 	mov	r0, #1
    2814:	e28dd008 	add	sp, sp, #8
    2818:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
    281c:	e3851001 	orr	r1, r5, #1
    2820:	e3015404 	movw	r5, #5124	@ 0x1404
    2824:	e3405001 	movt	r5, #1
    2828:	e58d8004 	str	r8, [sp, #4]
    282c:	e58d4000 	str	r4, [sp]
    2830:	e3873001 	orr	r3, r7, #1
    2834:	e5950000 	ldr	r0, [r5]
    2838:	e1a02006 	mov	r2, r6
    283c:	eb0003d0 	bl	3784 <XDcfg_Transfer>
    2840:	e3500000 	cmp	r0, #0
    2844:	1afffff1 	bne	2810 <PcapDataTransfer+0x34>
    2848:	e5950000 	ldr	r0, [r5]
    284c:	e3a04cca 	mov	r4, #51712	@ 0xca00
    2850:	e30c6840 	movw	r6, #51264	@ 0xc840
    2854:	e3434b9a 	movt	r4, #15258	@ 0x3b9a
    2858:	e3406074 	movt	r6, #116	@ 0x74
    285c:	eb0004d9 	bl	3bc8 <XDcfg_IntrGetStatus>
    2860:	ea000007 	b	2884 <PcapDataTransfer+0xa8>
    2864:	eb0004d7 	bl	3bc8 <XDcfg_IntrGetStatus>
    2868:	e1100006 	tst	r0, r6
    286c:	13a03001 	movne	r3, #1
    2870:	03a03000 	moveq	r3, #0
    2874:	e2544001 	subs	r4, r4, #1
    2878:	03833001 	orreq	r3, r3, #1
    287c:	e3530000 	cmp	r3, #0
    2880:	1affffe2 	bne	2810 <PcapDataTransfer+0x34>
    2884:	e3100a02 	tst	r0, #8192	@ 0x2000
    2888:	e5950000 	ldr	r0, [r5]
    288c:	0afffff4 	beq	2864 <PcapDataTransfer+0x88>
    2890:	e3a01a02 	mov	r1, #8192	@ 0x2000
    2894:	eb0004eb 	bl	3c48 <XDcfg_IntrClear>
    2898:	e5950000 	ldr	r0, [r5]
    289c:	eb0004c9 	bl	3bc8 <XDcfg_IntrGetStatus>
    28a0:	e30c3840 	movw	r3, #51264	@ 0xc840
    28a4:	e3403074 	movt	r3, #116	@ 0x74
    28a8:	e1100003 	tst	r0, r3
    28ac:	13a00001 	movne	r0, #1
    28b0:	03a00000 	moveq	r0, #0
    28b4:	e28dd008 	add	sp, sp, #8
    28b8:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

000028bc <PcapLoadPartition>:
    28bc:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
    28c0:	e24dd008 	sub	sp, sp, #8
    28c4:	e59dc020 	ldr	ip, [sp, #32]
    28c8:	e1a07000 	mov	r7, r0
    28cc:	e1a06002 	mov	r6, r2
    28d0:	e1a04003 	mov	r4, r3
    28d4:	e35c0000 	cmp	ip, #0
    28d8:	13a08002 	movne	r8, #2
    28dc:	03a08001 	moveq	r8, #1
    28e0:	ebffff98 	bl	2748 <ClearPcapStatus>
    28e4:	e3500000 	cmp	r0, #0
    28e8:	0a000002 	beq	28f8 <PcapLoadPartition+0x3c>
    28ec:	e3a00001 	mov	r0, #1
    28f0:	e28dd008 	add	sp, sp, #8
    28f4:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
    28f8:	ebffff24 	bl	2590 <FabricInit>
    28fc:	e3500000 	cmp	r0, #0
    2900:	1afffff9 	bne	28ec <PcapLoadPartition+0x30>
    2904:	e3015404 	movw	r5, #5124	@ 0x1404
    2908:	e58d8004 	str	r8, [sp, #4]
    290c:	e3405001 	movt	r5, #1
    2910:	e1a02006 	mov	r2, r6
    2914:	e5950000 	ldr	r0, [r5]
    2918:	e3871001 	orr	r1, r7, #1
    291c:	e3e03000 	mvn	r3, #0
    2920:	e58d4000 	str	r4, [sp]
    2924:	eb000396 	bl	3784 <XDcfg_Transfer>
    2928:	e3500000 	cmp	r0, #0
    292c:	1affffee 	bne	28ec <PcapLoadPartition+0x30>
    2930:	e5950000 	ldr	r0, [r5]
    2934:	e3a04cca 	mov	r4, #51712	@ 0xca00
    2938:	e30c6840 	movw	r6, #51264	@ 0xc840
    293c:	e3434b9a 	movt	r4, #15258	@ 0x3b9a
    2940:	e3406074 	movt	r6, #116	@ 0x74
    2944:	eb00049f 	bl	3bc8 <XDcfg_IntrGetStatus>
    2948:	ea000007 	b	296c <PcapLoadPartition+0xb0>
    294c:	eb00049d 	bl	3bc8 <XDcfg_IntrGetStatus>
    2950:	e1100006 	tst	r0, r6
    2954:	13a03001 	movne	r3, #1
    2958:	03a03000 	moveq	r3, #0
    295c:	e2544001 	subs	r4, r4, #1
    2960:	03833001 	orreq	r3, r3, #1
    2964:	e3530000 	cmp	r3, #0
    2968:	1affffdf 	bne	28ec <PcapLoadPartition+0x30>
    296c:	e3100a02 	tst	r0, #8192	@ 0x2000
    2970:	e5950000 	ldr	r0, [r5]
    2974:	0afffff4 	beq	294c <PcapLoadPartition+0x90>
    2978:	e3a01a02 	mov	r1, #8192	@ 0x2000
    297c:	e3a04cca 	mov	r4, #51712	@ 0xca00
    2980:	eb0004b0 	bl	3c48 <XDcfg_IntrClear>
    2984:	e30c6840 	movw	r6, #51264	@ 0xc840
    2988:	e5950000 	ldr	r0, [r5]
    298c:	e3434b9a 	movt	r4, #15258	@ 0x3b9a
    2990:	e3406074 	movt	r6, #116	@ 0x74
    2994:	eb00048b 	bl	3bc8 <XDcfg_IntrGetStatus>
    2998:	ea000007 	b	29bc <PcapLoadPartition+0x100>
    299c:	eb000489 	bl	3bc8 <XDcfg_IntrGetStatus>
    29a0:	e1100006 	tst	r0, r6
    29a4:	13a03001 	movne	r3, #1
    29a8:	03a03000 	moveq	r3, #0
    29ac:	e2544001 	subs	r4, r4, #1
    29b0:	03833001 	orreq	r3, r3, #1
    29b4:	e3530000 	cmp	r3, #0
    29b8:	1affffcb 	bne	28ec <PcapLoadPartition+0x30>
    29bc:	e3100004 	tst	r0, #4
    29c0:	e5950000 	ldr	r0, [r5]
    29c4:	0afffff4 	beq	299c <PcapLoadPartition+0xe0>
    29c8:	e3a01004 	mov	r1, #4
    29cc:	eb00049d 	bl	3c48 <XDcfg_IntrClear>
    29d0:	e5950000 	ldr	r0, [r5]
    29d4:	eb00047b 	bl	3bc8 <XDcfg_IntrGetStatus>
    29d8:	e30c3840 	movw	r3, #51264	@ 0xc840
    29dc:	e3403074 	movt	r3, #116	@ 0x74
    29e0:	e1100003 	tst	r0, r3
    29e4:	13a00001 	movne	r0, #1
    29e8:	03a00000 	moveq	r0, #0
    29ec:	eaffffbf 	b	28f0 <PcapLoadPartition+0x34>

000029f0 <PcapDumpRegisters>:
    29f0:	e12fff1e 	bx	lr

000029f4 <XDcfgPollDone>:
    29f4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
    29f8:	e3015404 	movw	r5, #5124	@ 0x1404
    29fc:	e30c7840 	movw	r7, #51264	@ 0xc840
    2a00:	e3405001 	movt	r5, #1
    2a04:	e3407074 	movt	r7, #116	@ 0x74
    2a08:	e1a06000 	mov	r6, r0
    2a0c:	e5950000 	ldr	r0, [r5]
    2a10:	e1a04001 	mov	r4, r1
    2a14:	eb00046b 	bl	3bc8 <XDcfg_IntrGetStatus>
    2a18:	e1d60000 	bics	r0, r6, r0
    2a1c:	e5950000 	ldr	r0, [r5]
    2a20:	0a000009 	beq	2a4c <XDcfgPollDone+0x58>
    2a24:	eb000467 	bl	3bc8 <XDcfg_IntrGetStatus>
    2a28:	e1100007 	tst	r0, r7
    2a2c:	13a03001 	movne	r3, #1
    2a30:	03a03000 	moveq	r3, #0
    2a34:	e2544001 	subs	r4, r4, #1
    2a38:	03833001 	orreq	r3, r3, #1
    2a3c:	e3530000 	cmp	r3, #0
    2a40:	0afffff4 	beq	2a18 <XDcfgPollDone+0x24>
    2a44:	e3a00001 	mov	r0, #1
    2a48:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}
    2a4c:	e1a01006 	mov	r1, r6
    2a50:	eb00047c 	bl	3c48 <XDcfg_IntrClear>
    2a54:	e3a00000 	mov	r0, #0
    2a58:	e8bd81f0 	pop	{r4, r5, r6, r7, r8, pc}

00002a5c <getPS7MessageInfo>:
    2a5c:	e3500005 	cmp	r0, #5
    2a60:	93063740 	movwls	r3, #26432	@ 0x6740
    2a64:	93403000 	movtls	r3, #0
    2a68:	97930100 	ldrls	r0, [r3, r0, lsl #2]
    2a6c:	830608ac 	movwhi	r0, #26796	@ 0x68ac
    2a70:	83400000 	movthi	r0, #0
    2a74:	e12fff1e 	bx	lr

00002a78 <ps7GetSiliconVersion>:
    2a78:	e3a03a07 	mov	r3, #28672	@ 0x7000
    2a7c:	e34f3800 	movt	r3, #63488	@ 0xf800
    2a80:	e5930080 	ldr	r0, [r3, #128]	@ 0x80
    2a84:	e1a00e20 	lsr	r0, r0, #28
    2a88:	e12fff1e 	bx	lr

00002a8c <mask_write>:
    2a8c:	e5903000 	ldr	r3, [r0]
    2a90:	e0222003 	eor	r2, r2, r3
    2a94:	e0022001 	and	r2, r2, r1
    2a98:	e0222003 	eor	r2, r2, r3
    2a9c:	e5802000 	str	r2, [r0]
    2aa0:	e12fff1e 	bx	lr

00002aa4 <mask_poll>:
    2aa4:	e5903000 	ldr	r3, [r0]
    2aa8:	e1110003 	tst	r1, r3
    2aac:	03a03ce1 	moveq	r3, #57600	@ 0xe100
    2ab0:	034035f5 	movteq	r3, #1525	@ 0x5f5
    2ab4:	0a000002 	beq	2ac4 <mask_poll+0x20>
    2ab8:	ea000004 	b	2ad0 <mask_poll+0x2c>
    2abc:	e2533001 	subs	r3, r3, #1
    2ac0:	0a000004 	beq	2ad8 <mask_poll+0x34>
    2ac4:	e5902000 	ldr	r2, [r0]
    2ac8:	e1120001 	tst	r2, r1
    2acc:	0afffffa 	beq	2abc <mask_poll+0x18>
    2ad0:	e3a00001 	mov	r0, #1
    2ad4:	e12fff1e 	bx	lr
    2ad8:	e3e00000 	mvn	r0, #0
    2adc:	e12fff1e 	bx	lr

00002ae0 <mask_read>:
    2ae0:	e5900000 	ldr	r0, [r0]
    2ae4:	e0000001 	and	r0, r0, r1
    2ae8:	e12fff1e 	bx	lr

00002aec <ps7_config>:
    2aec:	e92d4070 	push	{r4, r5, r6, lr}
    2af0:	e1a05000 	mov	r5, r0
    2af4:	e24dd040 	sub	sp, sp, #64	@ 0x40
    2af8:	e5953000 	ldr	r3, [r5]
    2afc:	e213600f 	ands	r6, r3, #15
    2b00:	e1a04223 	lsr	r4, r3, #4
    2b04:	0a000003 	beq	2b18 <ps7_config+0x2c>
    2b08:	e1a02106 	lsl	r2, r6, #2
    2b0c:	e2851004 	add	r1, r5, #4
    2b10:	e1a0000d 	mov	r0, sp
    2b14:	eb000c69 	bl	5cc0 <memcpy>
    2b18:	e3540005 	cmp	r4, #5
    2b1c:	979ff104 	ldrls	pc, [pc, r4, lsl #2]
    2b20:	ea000040 	b	2c28 <ps7_config+0x13c>
    2b24:	00002b3c 	.word	0x00002b3c
    2b28:	00002c10 	.word	0x00002c10
    2b2c:	00002c00 	.word	0x00002c00
    2b30:	00002bd4 	.word	0x00002bd4
    2b34:	00002b9c 	.word	0x00002b9c
    2b38:	00002b48 	.word	0x00002b48
    2b3c:	e3a00000 	mov	r0, #0
    2b40:	e28dd040 	add	sp, sp, #64	@ 0x40
    2b44:	e8bd8070 	pop	{r4, r5, r6, pc}
    2b48:	e59d2004 	ldr	r2, [sp, #4]
    2b4c:	e3a03dda 	mov	r3, #13952	@ 0x3680
    2b50:	e34236be 	movt	r3, #9918	@ 0x26be
    2b54:	e3a00000 	mov	r0, #0
    2b58:	e59d1000 	ldr	r1, [sp]
    2b5c:	e0020293 	mul	r2, r3, r2
    2b60:	e3043dd3 	movw	r3, #19923	@ 0x4dd3
    2b64:	e3413062 	movt	r3, #4194	@ 0x1062
    2b68:	e0823293 	umull	r3, r2, r3, r2
    2b6c:	e3a03000 	mov	r3, #0
    2b70:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    2b74:	e5830208 	str	r0, [r3, #520]	@ 0x208
    2b78:	e5830200 	str	r0, [r3, #512]	@ 0x200
    2b7c:	e5830204 	str	r0, [r3, #516]	@ 0x204
    2b80:	e3a00009 	mov	r0, #9
    2b84:	e1a023a2 	lsr	r2, r2, #7
    2b88:	e5830208 	str	r0, [r3, #520]	@ 0x208
    2b8c:	e5913000 	ldr	r3, [r1]
    2b90:	e1530002 	cmp	r3, r2
    2b94:	3afffffc 	bcc	2b8c <ps7_config+0xa0>
    2b98:	ea000015 	b	2bf4 <ps7_config+0x108>
    2b9c:	e59d1000 	ldr	r1, [sp]
    2ba0:	e59d0004 	ldr	r0, [sp, #4]
    2ba4:	e5913000 	ldr	r3, [r1]
    2ba8:	e1100003 	tst	r0, r3
    2bac:	03a03ce1 	moveq	r3, #57600	@ 0xe100
    2bb0:	034035f5 	movteq	r3, #1525	@ 0x5f5
    2bb4:	0a000002 	beq	2bc4 <ps7_config+0xd8>
    2bb8:	ea00000d 	b	2bf4 <ps7_config+0x108>
    2bbc:	e2533001 	subs	r3, r3, #1
    2bc0:	0a000016 	beq	2c20 <ps7_config+0x134>
    2bc4:	e5912000 	ldr	r2, [r1]
    2bc8:	e1120000 	tst	r2, r0
    2bcc:	0afffffa 	beq	2bbc <ps7_config+0xd0>
    2bd0:	ea000007 	b	2bf4 <ps7_config+0x108>
    2bd4:	e59d2000 	ldr	r2, [sp]
    2bd8:	e59d3008 	ldr	r3, [sp, #8]
    2bdc:	e59d0004 	ldr	r0, [sp, #4]
    2be0:	e5921000 	ldr	r1, [r2]
    2be4:	e0233001 	eor	r3, r3, r1
    2be8:	e0033000 	and	r3, r3, r0
    2bec:	e0233001 	eor	r3, r3, r1
    2bf0:	e5823000 	str	r3, [r2]
    2bf4:	e2866001 	add	r6, r6, #1
    2bf8:	e0855106 	add	r5, r5, r6, lsl #2
    2bfc:	eaffffbd 	b	2af8 <ps7_config+0xc>
    2c00:	e59d3000 	ldr	r3, [sp]
    2c04:	e59d2004 	ldr	r2, [sp, #4]
    2c08:	e5832000 	str	r2, [r3]
    2c0c:	eafffff8 	b	2bf4 <ps7_config+0x108>
    2c10:	e59d3000 	ldr	r3, [sp]
    2c14:	e3a02000 	mov	r2, #0
    2c18:	e5832000 	str	r2, [r3]
    2c1c:	eafffff4 	b	2bf4 <ps7_config+0x108>
    2c20:	e3a00002 	mov	r0, #2
    2c24:	eaffffc5 	b	2b40 <ps7_config+0x54>
    2c28:	e3a00001 	mov	r0, #1
    2c2c:	eaffffc3 	b	2b40 <ps7_config+0x54>

00002c30 <ps7_post_config>:
    2c30:	e3a03a07 	mov	r3, #28672	@ 0x7000
    2c34:	e34f3800 	movt	r3, #63488	@ 0xf800
    2c38:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
    2c3c:	e1b03e23 	lsrs	r3, r3, #28
    2c40:	0a000005 	beq	2c5c <ps7_post_config+0x2c>
    2c44:	e3530001 	cmp	r3, #1
    2c48:	0a000001 	beq	2c54 <ps7_post_config+0x24>
    2c4c:	e59f0014 	ldr	r0, [pc, #20]	@ 2c68 <ps7_post_config+0x38>
    2c50:	eaffffa5 	b	2aec <ps7_config>
    2c54:	e59f0010 	ldr	r0, [pc, #16]	@ 2c6c <ps7_post_config+0x3c>
    2c58:	eaffffa3 	b	2aec <ps7_config>
    2c5c:	e30609ac 	movw	r0, #27052	@ 0x69ac
    2c60:	e3400000 	movt	r0, #0
    2c64:	eaffffa0 	b	2aec <ps7_config>
    2c68:	00006a24 	.word	0x00006a24
    2c6c:	000069e8 	.word	0x000069e8

00002c70 <ps7_debug>:
    2c70:	e3a03a07 	mov	r3, #28672	@ 0x7000
    2c74:	e34f3800 	movt	r3, #63488	@ 0xf800
    2c78:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
    2c7c:	e1b03e23 	lsrs	r3, r3, #28
    2c80:	0a000005 	beq	2c9c <ps7_debug+0x2c>
    2c84:	e3530001 	cmp	r3, #1
    2c88:	0a000001 	beq	2c94 <ps7_debug+0x24>
    2c8c:	e59f0010 	ldr	r0, [pc, #16]	@ 2ca4 <ps7_debug+0x34>
    2c90:	eaffff95 	b	2aec <ps7_config>
    2c94:	e59f000c 	ldr	r0, [pc, #12]	@ 2ca8 <ps7_debug+0x38>
    2c98:	eaffff93 	b	2aec <ps7_config>
    2c9c:	e59f0008 	ldr	r0, [pc, #8]	@ 2cac <ps7_debug+0x3c>
    2ca0:	eaffff91 	b	2aec <ps7_config>
    2ca4:	00006ab0 	.word	0x00006ab0
    2ca8:	00006a88 	.word	0x00006a88
    2cac:	00006a60 	.word	0x00006a60

00002cb0 <ps7_init>:
    2cb0:	e3a03a07 	mov	r3, #28672	@ 0x7000
    2cb4:	e92d41f0 	push	{r4, r5, r6, r7, r8, lr}
    2cb8:	e34f3800 	movt	r3, #63488	@ 0xf800
    2cbc:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
    2cc0:	e1b03e23 	lsrs	r3, r3, #28
    2cc4:	0a00000a 	beq	2cf4 <ps7_init+0x44>
    2cc8:	e3530001 	cmp	r3, #1
    2ccc:	0a000026 	beq	2d6c <ps7_init+0xbc>
    2cd0:	e59f50b0 	ldr	r5, [pc, #176]	@ 2d88 <ps7_init+0xd8>
    2cd4:	e2854c07 	add	r4, r5, #1792	@ 0x700
    2cd8:	e2850d1f 	add	r0, r5, #1984	@ 0x7c0
    2cdc:	e245700c 	sub	r7, r5, #12
    2ce0:	e2856f5d 	add	r6, r5, #372	@ 0x174
    2ce4:	e284400c 	add	r4, r4, #12
    2ce8:	e2855e1f 	add	r5, r5, #496	@ 0x1f0
    2cec:	e2800008 	add	r0, r0, #8
    2cf0:	ea000004 	b	2d08 <ps7_init+0x58>
    2cf4:	e59f7090 	ldr	r7, [pc, #144]	@ 2d8c <ps7_init+0xdc>
    2cf8:	e59f4090 	ldr	r4, [pc, #144]	@ 2d90 <ps7_init+0xe0>
    2cfc:	e2876d06 	add	r6, r7, #384	@ 0x180
    2d00:	e2875f7f 	add	r5, r7, #508	@ 0x1fc
    2d04:	e28400bc 	add	r0, r4, #188	@ 0xbc
    2d08:	e30839a4 	movw	r3, #35236	@ 0x89a4
    2d0c:	e3403000 	movt	r3, #0
    2d10:	e50303cc 	str	r0, [r3, #-972]	@ 0xfffffc34
    2d14:	e50373c8 	str	r7, [r3, #-968]	@ 0xfffffc38
    2d18:	e50363c4 	str	r6, [r3, #-964]	@ 0xfffffc3c
    2d1c:	e50353c0 	str	r5, [r3, #-960]	@ 0xfffffc40
    2d20:	e50343bc 	str	r4, [r3, #-956]	@ 0xfffffc44
    2d24:	ebffff70 	bl	2aec <ps7_config>
    2d28:	e3500000 	cmp	r0, #0
    2d2c:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
    2d30:	e1a00007 	mov	r0, r7
    2d34:	ebffff6c 	bl	2aec <ps7_config>
    2d38:	e3500000 	cmp	r0, #0
    2d3c:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
    2d40:	e1a00006 	mov	r0, r6
    2d44:	ebffff68 	bl	2aec <ps7_config>
    2d48:	e3500000 	cmp	r0, #0
    2d4c:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
    2d50:	e1a00005 	mov	r0, r5
    2d54:	ebffff64 	bl	2aec <ps7_config>
    2d58:	e3500000 	cmp	r0, #0
    2d5c:	18bd81f0 	popne	{r4, r5, r6, r7, r8, pc}
    2d60:	e1a00004 	mov	r0, r4
    2d64:	e8bd41f0 	pop	{r4, r5, r6, r7, r8, lr}
    2d68:	eaffff5f 	b	2aec <ps7_config>
    2d6c:	e59f7020 	ldr	r7, [pc, #32]	@ 2d94 <ps7_init+0xe4>
    2d70:	e59f0020 	ldr	r0, [pc, #32]	@ 2d98 <ps7_init+0xe8>
    2d74:	e2876d06 	add	r6, r7, #384	@ 0x180
    2d78:	e2875f7f 	add	r5, r7, #508	@ 0x1fc
    2d7c:	e2404004 	sub	r4, r0, #4
    2d80:	e28000b8 	add	r0, r0, #184	@ 0xb8
    2d84:	eaffffdf 	b	2d08 <ps7_init+0x58>
    2d88:	00007ce4 	.word	0x00007ce4
    2d8c:	00006ad8 	.word	0x00006ad8
    2d90:	000071e0 	.word	0x000071e0
    2d94:	000073c8 	.word	0x000073c8
    2d98:	00007af4 	.word	0x00007af4

00002d9c <perf_start_clock>:
    2d9c:	e3a03000 	mov	r3, #0
    2da0:	e3a02009 	mov	r2, #9
    2da4:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    2da8:	e5832208 	str	r2, [r3, #520]	@ 0x208
    2dac:	e12fff1e 	bx	lr

00002db0 <perf_reset_clock>:
    2db0:	e3a03000 	mov	r3, #0
    2db4:	e1a02003 	mov	r2, r3
    2db8:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    2dbc:	e5832208 	str	r2, [r3, #520]	@ 0x208
    2dc0:	e5832200 	str	r2, [r3, #512]	@ 0x200
    2dc4:	e5832204 	str	r2, [r3, #516]	@ 0x204
    2dc8:	e12fff1e 	bx	lr

00002dcc <get_number_of_cycles_for_delay>:
    2dcc:	e3a02dda 	mov	r2, #13952	@ 0x3680
    2dd0:	e3043dd3 	movw	r3, #19923	@ 0x4dd3
    2dd4:	e34226be 	movt	r2, #9918	@ 0x26be
    2dd8:	e3413062 	movt	r3, #4194	@ 0x1062
    2ddc:	e0000092 	mul	r0, r2, r0
    2de0:	e0803093 	umull	r3, r0, r3, r0
    2de4:	e1a003a0 	lsr	r0, r0, #7
    2de8:	e12fff1e 	bx	lr

00002dec <perf_disable_clock>:
    2dec:	e3a03000 	mov	r3, #0
    2df0:	e1a02003 	mov	r2, r3
    2df4:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    2df8:	e5832208 	str	r2, [r3, #520]	@ 0x208
    2dfc:	e12fff1e 	bx	lr

00002e00 <perf_reset_and_start_timer>:
    2e00:	e3a03000 	mov	r3, #0
    2e04:	e3a01009 	mov	r1, #9
    2e08:	e1a02003 	mov	r2, r3
    2e0c:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    2e10:	e5832208 	str	r2, [r3, #520]	@ 0x208
    2e14:	e5832200 	str	r2, [r3, #512]	@ 0x200
    2e18:	e5832204 	str	r2, [r3, #516]	@ 0x204
    2e1c:	e5831208 	str	r1, [r3, #520]	@ 0x208
    2e20:	e12fff1e 	bx	lr

00002e24 <FIQInterrupt>:
    2e24:	e30835f0 	movw	r3, #34288	@ 0x85f0
    2e28:	e3403000 	movt	r3, #0
    2e2c:	e5932030 	ldr	r2, [r3, #48]	@ 0x30
    2e30:	e5930034 	ldr	r0, [r3, #52]	@ 0x34
    2e34:	e12fff12 	bx	r2

00002e38 <IRQInterrupt>:
    2e38:	e30835f0 	movw	r3, #34288	@ 0x85f0
    2e3c:	e3403000 	movt	r3, #0
    2e40:	e5932028 	ldr	r2, [r3, #40]	@ 0x28
    2e44:	e593002c 	ldr	r0, [r3, #44]	@ 0x2c
    2e48:	e12fff12 	bx	r2

00002e4c <UndefinedException>:
    2e4c:	e30835f0 	movw	r3, #34288	@ 0x85f0
    2e50:	e3403000 	movt	r3, #0
    2e54:	e5932008 	ldr	r2, [r3, #8]
    2e58:	e593000c 	ldr	r0, [r3, #12]
    2e5c:	e12fff12 	bx	r2

00002e60 <SWInterrupt>:
    2e60:	e30835f0 	movw	r3, #34288	@ 0x85f0
    2e64:	e3403000 	movt	r3, #0
    2e68:	e5932010 	ldr	r2, [r3, #16]
    2e6c:	e5930014 	ldr	r0, [r3, #20]
    2e70:	e12fff12 	bx	r2

00002e74 <DataAbortInterrupt>:
    2e74:	e30835f0 	movw	r3, #34288	@ 0x85f0
    2e78:	e3403000 	movt	r3, #0
    2e7c:	e5932020 	ldr	r2, [r3, #32]
    2e80:	e5930024 	ldr	r0, [r3, #36]	@ 0x24
    2e84:	e12fff12 	bx	r2

00002e88 <PrefetchAbortInterrupt>:
    2e88:	e30835f0 	movw	r3, #34288	@ 0x85f0
    2e8c:	e3403000 	movt	r3, #0
    2e90:	e5932018 	ldr	r2, [r3, #24]
    2e94:	e593001c 	ldr	r0, [r3, #28]
    2e98:	e12fff12 	bx	r2

00002e9c <XDcfg_CfgInitialize>:
    2e9c:	e3500000 	cmp	r0, #0
    2ea0:	e92d4010 	push	{r4, lr}
    2ea4:	0a000018 	beq	2f0c <XDcfg_CfgInitialize+0x70>
    2ea8:	e3014424 	movw	r4, #5156	@ 0x1424
    2eac:	e3510000 	cmp	r1, #0
    2eb0:	e3404001 	movt	r4, #1
    2eb4:	e3a03000 	mov	r3, #0
    2eb8:	e5843000 	str	r3, [r4]
    2ebc:	0a00001b 	beq	2f30 <XDcfg_CfgInitialize+0x94>
    2ec0:	e590e00c 	ldr	lr, [r0, #12]
    2ec4:	e302c222 	movw	ip, #8738	@ 0x2222
    2ec8:	e342c222 	movt	ip, #8738	@ 0x2222
    2ecc:	e15e000c 	cmp	lr, ip
    2ed0:	0a00000b 	beq	2f04 <XDcfg_CfgInitialize+0x68>
    2ed4:	e1d1c0b0 	ldrh	ip, [r1]
    2ed8:	e30d1f0d 	movw	r1, #57101	@ 0xdf0d
    2edc:	e580300c 	str	r3, [r0, #12]
    2ee0:	e3013111 	movw	r3, #4369	@ 0x1111
    2ee4:	e347157b 	movt	r1, #30075	@ 0x757b
    2ee8:	e3413111 	movt	r3, #4369	@ 0x1111
    2eec:	e5802004 	str	r2, [r0, #4]
    2ef0:	e1c0c0b0 	strh	ip, [r0]
    2ef4:	e5821034 	str	r1, [r2, #52]	@ 0x34
    2ef8:	e5803008 	str	r3, [r0, #8]
    2efc:	e3a00000 	mov	r0, #0
    2f00:	e8bd8010 	pop	{r4, pc}
    2f04:	e3a00005 	mov	r0, #5
    2f08:	e8bd8010 	pop	{r4, pc}
    2f0c:	e306097c 	movw	r0, #27004	@ 0x697c
    2f10:	e3a01070 	mov	r1, #112	@ 0x70
    2f14:	e3400000 	movt	r0, #0
    2f18:	eb0003d9 	bl	3e84 <Xil_Assert>
    2f1c:	e3013424 	movw	r3, #5156	@ 0x1424
    2f20:	e3a02001 	mov	r2, #1
    2f24:	e3403001 	movt	r3, #1
    2f28:	e5832000 	str	r2, [r3]
    2f2c:	eafffff2 	b	2efc <XDcfg_CfgInitialize+0x60>
    2f30:	e306097c 	movw	r0, #27004	@ 0x697c
    2f34:	e3a01071 	mov	r1, #113	@ 0x71
    2f38:	e3400000 	movt	r0, #0
    2f3c:	eb0003d0 	bl	3e84 <Xil_Assert>
    2f40:	e3a03001 	mov	r3, #1
    2f44:	e5843000 	str	r3, [r4]
    2f48:	eaffffeb 	b	2efc <XDcfg_CfgInitialize+0x60>

00002f4c <XDcfg_EnablePCAP>:
    2f4c:	e3500000 	cmp	r0, #0
    2f50:	e92d4010 	push	{r4, lr}
    2f54:	0a000014 	beq	2fac <XDcfg_EnablePCAP+0x60>
    2f58:	e5901008 	ldr	r1, [r0, #8]
    2f5c:	e3013111 	movw	r3, #4369	@ 0x1111
    2f60:	e3413111 	movt	r3, #4369	@ 0x1111
    2f64:	e3014424 	movw	r4, #5156	@ 0x1424
    2f68:	e3404001 	movt	r4, #1
    2f6c:	e3a02000 	mov	r2, #0
    2f70:	e1510003 	cmp	r1, r3
    2f74:	e5842000 	str	r2, [r4]
    2f78:	1a000004 	bne	2f90 <XDcfg_EnablePCAP+0x44>
    2f7c:	e5902004 	ldr	r2, [r0, #4]
    2f80:	e5923000 	ldr	r3, [r2]
    2f84:	e3833301 	orr	r3, r3, #67108864	@ 0x4000000
    2f88:	e5823000 	str	r3, [r2]
    2f8c:	e8bd8010 	pop	{r4, pc}
    2f90:	e306097c 	movw	r0, #27004	@ 0x697c
    2f94:	e3a010ae 	mov	r1, #174	@ 0xae
    2f98:	e3400000 	movt	r0, #0
    2f9c:	eb0003b8 	bl	3e84 <Xil_Assert>
    2fa0:	e3a03001 	mov	r3, #1
    2fa4:	e5843000 	str	r3, [r4]
    2fa8:	e8bd8010 	pop	{r4, pc}
    2fac:	e306097c 	movw	r0, #27004	@ 0x697c
    2fb0:	e3a010ad 	mov	r1, #173	@ 0xad
    2fb4:	e3400000 	movt	r0, #0
    2fb8:	eb0003b1 	bl	3e84 <Xil_Assert>
    2fbc:	e3013424 	movw	r3, #5156	@ 0x1424
    2fc0:	e3a02001 	mov	r2, #1
    2fc4:	e3403001 	movt	r3, #1
    2fc8:	e5832000 	str	r2, [r3]
    2fcc:	e8bd8010 	pop	{r4, pc}

00002fd0 <XDcfg_DisablePCAP>:
    2fd0:	e3500000 	cmp	r0, #0
    2fd4:	e92d4010 	push	{r4, lr}
    2fd8:	0a000014 	beq	3030 <XDcfg_DisablePCAP+0x60>
    2fdc:	e5901008 	ldr	r1, [r0, #8]
    2fe0:	e3013111 	movw	r3, #4369	@ 0x1111
    2fe4:	e3413111 	movt	r3, #4369	@ 0x1111
    2fe8:	e3014424 	movw	r4, #5156	@ 0x1424
    2fec:	e3404001 	movt	r4, #1
    2ff0:	e3a02000 	mov	r2, #0
    2ff4:	e1510003 	cmp	r1, r3
    2ff8:	e5842000 	str	r2, [r4]
    2ffc:	1a000004 	bne	3014 <XDcfg_DisablePCAP+0x44>
    3000:	e5902004 	ldr	r2, [r0, #4]
    3004:	e5923000 	ldr	r3, [r2]
    3008:	e3c33301 	bic	r3, r3, #67108864	@ 0x4000000
    300c:	e5823000 	str	r3, [r2]
    3010:	e8bd8010 	pop	{r4, pc}
    3014:	e306097c 	movw	r0, #27004	@ 0x697c
    3018:	e3a010cd 	mov	r1, #205	@ 0xcd
    301c:	e3400000 	movt	r0, #0
    3020:	eb000397 	bl	3e84 <Xil_Assert>
    3024:	e3a03001 	mov	r3, #1
    3028:	e5843000 	str	r3, [r4]
    302c:	e8bd8010 	pop	{r4, pc}
    3030:	e306097c 	movw	r0, #27004	@ 0x697c
    3034:	e3a010cc 	mov	r1, #204	@ 0xcc
    3038:	e3400000 	movt	r0, #0
    303c:	eb000390 	bl	3e84 <Xil_Assert>
    3040:	e3013424 	movw	r3, #5156	@ 0x1424
    3044:	e3a02001 	mov	r2, #1
    3048:	e3403001 	movt	r3, #1
    304c:	e5832000 	str	r2, [r3]
    3050:	e8bd8010 	pop	{r4, pc}

00003054 <XDcfg_SetControlRegister>:
    3054:	e3500000 	cmp	r0, #0
    3058:	e92d4010 	push	{r4, lr}
    305c:	0a000014 	beq	30b4 <XDcfg_SetControlRegister+0x60>
    3060:	e5902008 	ldr	r2, [r0, #8]
    3064:	e3013111 	movw	r3, #4369	@ 0x1111
    3068:	e3413111 	movt	r3, #4369	@ 0x1111
    306c:	e3014424 	movw	r4, #5156	@ 0x1424
    3070:	e3404001 	movt	r4, #1
    3074:	e1520003 	cmp	r2, r3
    3078:	e3a03000 	mov	r3, #0
    307c:	e5843000 	str	r3, [r4]
    3080:	1a000004 	bne	3098 <XDcfg_SetControlRegister+0x44>
    3084:	e5903004 	ldr	r3, [r0, #4]
    3088:	e5932000 	ldr	r2, [r3]
    308c:	e1811002 	orr	r1, r1, r2
    3090:	e5831000 	str	r1, [r3]
    3094:	e8bd8010 	pop	{r4, pc}
    3098:	e306097c 	movw	r0, #27004	@ 0x697c
    309c:	e3a010ed 	mov	r1, #237	@ 0xed
    30a0:	e3400000 	movt	r0, #0
    30a4:	eb000376 	bl	3e84 <Xil_Assert>
    30a8:	e3a03001 	mov	r3, #1
    30ac:	e5843000 	str	r3, [r4]
    30b0:	e8bd8010 	pop	{r4, pc}
    30b4:	e306097c 	movw	r0, #27004	@ 0x697c
    30b8:	e3a010ec 	mov	r1, #236	@ 0xec
    30bc:	e3400000 	movt	r0, #0
    30c0:	eb00036f 	bl	3e84 <Xil_Assert>
    30c4:	e3013424 	movw	r3, #5156	@ 0x1424
    30c8:	e3a02001 	mov	r2, #1
    30cc:	e3403001 	movt	r3, #1
    30d0:	e5832000 	str	r2, [r3]
    30d4:	e8bd8010 	pop	{r4, pc}

000030d8 <XDcfg_ClearControlRegister>:
    30d8:	e3500000 	cmp	r0, #0
    30dc:	e92d4010 	push	{r4, lr}
    30e0:	0a000014 	beq	3138 <XDcfg_ClearControlRegister+0x60>
    30e4:	e5902008 	ldr	r2, [r0, #8]
    30e8:	e3013111 	movw	r3, #4369	@ 0x1111
    30ec:	e3413111 	movt	r3, #4369	@ 0x1111
    30f0:	e3014424 	movw	r4, #5156	@ 0x1424
    30f4:	e3404001 	movt	r4, #1
    30f8:	e1520003 	cmp	r2, r3
    30fc:	e3a03000 	mov	r3, #0
    3100:	e5843000 	str	r3, [r4]
    3104:	1a000004 	bne	311c <XDcfg_ClearControlRegister+0x44>
    3108:	e5902004 	ldr	r2, [r0, #4]
    310c:	e5923000 	ldr	r3, [r2]
    3110:	e1c33001 	bic	r3, r3, r1
    3114:	e5823000 	str	r3, [r2]
    3118:	e8bd8010 	pop	{r4, pc}
    311c:	e306097c 	movw	r0, #27004	@ 0x697c
    3120:	e3a01f43 	mov	r1, #268	@ 0x10c
    3124:	e3400000 	movt	r0, #0
    3128:	eb000355 	bl	3e84 <Xil_Assert>
    312c:	e3a03001 	mov	r3, #1
    3130:	e5843000 	str	r3, [r4]
    3134:	e8bd8010 	pop	{r4, pc}
    3138:	e306097c 	movw	r0, #27004	@ 0x697c
    313c:	e300110b 	movw	r1, #267	@ 0x10b
    3140:	e3400000 	movt	r0, #0
    3144:	eb00034e 	bl	3e84 <Xil_Assert>
    3148:	e3013424 	movw	r3, #5156	@ 0x1424
    314c:	e3a02001 	mov	r2, #1
    3150:	e3403001 	movt	r3, #1
    3154:	e5832000 	str	r2, [r3]
    3158:	e8bd8010 	pop	{r4, pc}

0000315c <XDcfg_GetControlRegister>:
    315c:	e3500000 	cmp	r0, #0
    3160:	e92d4010 	push	{r4, lr}
    3164:	0a000013 	beq	31b8 <XDcfg_GetControlRegister+0x5c>
    3168:	e5901008 	ldr	r1, [r0, #8]
    316c:	e3013111 	movw	r3, #4369	@ 0x1111
    3170:	e3413111 	movt	r3, #4369	@ 0x1111
    3174:	e3014424 	movw	r4, #5156	@ 0x1424
    3178:	e3404001 	movt	r4, #1
    317c:	e3a02000 	mov	r2, #0
    3180:	e1510003 	cmp	r1, r3
    3184:	e5842000 	str	r2, [r4]
    3188:	1a000002 	bne	3198 <XDcfg_GetControlRegister+0x3c>
    318c:	e5903004 	ldr	r3, [r0, #4]
    3190:	e5930000 	ldr	r0, [r3]
    3194:	e8bd8010 	pop	{r4, pc}
    3198:	e306097c 	movw	r0, #27004	@ 0x697c
    319c:	e3a01f4b 	mov	r1, #300	@ 0x12c
    31a0:	e3400000 	movt	r0, #0
    31a4:	eb000336 	bl	3e84 <Xil_Assert>
    31a8:	e3a03001 	mov	r3, #1
    31ac:	e5843000 	str	r3, [r4]
    31b0:	e3a00000 	mov	r0, #0
    31b4:	e8bd8010 	pop	{r4, pc}
    31b8:	e306097c 	movw	r0, #27004	@ 0x697c
    31bc:	e300112b 	movw	r1, #299	@ 0x12b
    31c0:	e3400000 	movt	r0, #0
    31c4:	eb00032e 	bl	3e84 <Xil_Assert>
    31c8:	e3013424 	movw	r3, #5156	@ 0x1424
    31cc:	e3a02001 	mov	r2, #1
    31d0:	e3403001 	movt	r3, #1
    31d4:	e5832000 	str	r2, [r3]
    31d8:	eafffff4 	b	31b0 <XDcfg_GetControlRegister+0x54>

000031dc <XDcfg_SetLockRegister>:
    31dc:	e3500000 	cmp	r0, #0
    31e0:	e92d4010 	push	{r4, lr}
    31e4:	0a000012 	beq	3234 <XDcfg_SetLockRegister+0x58>
    31e8:	e5902008 	ldr	r2, [r0, #8]
    31ec:	e3013111 	movw	r3, #4369	@ 0x1111
    31f0:	e3413111 	movt	r3, #4369	@ 0x1111
    31f4:	e3014424 	movw	r4, #5156	@ 0x1424
    31f8:	e3404001 	movt	r4, #1
    31fc:	e1520003 	cmp	r2, r3
    3200:	e3a03000 	mov	r3, #0
    3204:	e5843000 	str	r3, [r4]
    3208:	1a000002 	bne	3218 <XDcfg_SetLockRegister+0x3c>
    320c:	e5903004 	ldr	r3, [r0, #4]
    3210:	e5831004 	str	r1, [r3, #4]
    3214:	e8bd8010 	pop	{r4, pc}
    3218:	e306097c 	movw	r0, #27004	@ 0x697c
    321c:	e3a01f52 	mov	r1, #328	@ 0x148
    3220:	e3400000 	movt	r0, #0
    3224:	eb000316 	bl	3e84 <Xil_Assert>
    3228:	e3a03001 	mov	r3, #1
    322c:	e5843000 	str	r3, [r4]
    3230:	e8bd8010 	pop	{r4, pc}
    3234:	e306097c 	movw	r0, #27004	@ 0x697c
    3238:	e3001147 	movw	r1, #327	@ 0x147
    323c:	e3400000 	movt	r0, #0
    3240:	eb00030f 	bl	3e84 <Xil_Assert>
    3244:	e3013424 	movw	r3, #5156	@ 0x1424
    3248:	e3a02001 	mov	r2, #1
    324c:	e3403001 	movt	r3, #1
    3250:	e5832000 	str	r2, [r3]
    3254:	e8bd8010 	pop	{r4, pc}

00003258 <XDcfg_GetLockRegister>:
    3258:	e3500000 	cmp	r0, #0
    325c:	e92d4010 	push	{r4, lr}
    3260:	0a000013 	beq	32b4 <XDcfg_GetLockRegister+0x5c>
    3264:	e5901008 	ldr	r1, [r0, #8]
    3268:	e3013111 	movw	r3, #4369	@ 0x1111
    326c:	e3413111 	movt	r3, #4369	@ 0x1111
    3270:	e3014424 	movw	r4, #5156	@ 0x1424
    3274:	e3404001 	movt	r4, #1
    3278:	e3a02000 	mov	r2, #0
    327c:	e1510003 	cmp	r1, r3
    3280:	e5842000 	str	r2, [r4]
    3284:	1a000002 	bne	3294 <XDcfg_GetLockRegister+0x3c>
    3288:	e5903004 	ldr	r3, [r0, #4]
    328c:	e5930004 	ldr	r0, [r3, #4]
    3290:	e8bd8010 	pop	{r4, pc}
    3294:	e306097c 	movw	r0, #27004	@ 0x697c
    3298:	e3001163 	movw	r1, #355	@ 0x163
    329c:	e3400000 	movt	r0, #0
    32a0:	eb0002f7 	bl	3e84 <Xil_Assert>
    32a4:	e3a03001 	mov	r3, #1
    32a8:	e5843000 	str	r3, [r4]
    32ac:	e3a00000 	mov	r0, #0
    32b0:	e8bd8010 	pop	{r4, pc}
    32b4:	e306097c 	movw	r0, #27004	@ 0x697c
    32b8:	e3001162 	movw	r1, #354	@ 0x162
    32bc:	e3400000 	movt	r0, #0
    32c0:	eb0002ef 	bl	3e84 <Xil_Assert>
    32c4:	e3013424 	movw	r3, #5156	@ 0x1424
    32c8:	e3a02001 	mov	r2, #1
    32cc:	e3403001 	movt	r3, #1
    32d0:	e5832000 	str	r2, [r3]
    32d4:	eafffff4 	b	32ac <XDcfg_GetLockRegister+0x54>

000032d8 <XDcfg_SetConfigRegister>:
    32d8:	e3500000 	cmp	r0, #0
    32dc:	e92d4010 	push	{r4, lr}
    32e0:	0a000012 	beq	3330 <XDcfg_SetConfigRegister+0x58>
    32e4:	e5902008 	ldr	r2, [r0, #8]
    32e8:	e3013111 	movw	r3, #4369	@ 0x1111
    32ec:	e3413111 	movt	r3, #4369	@ 0x1111
    32f0:	e3014424 	movw	r4, #5156	@ 0x1424
    32f4:	e3404001 	movt	r4, #1
    32f8:	e1520003 	cmp	r2, r3
    32fc:	e3a03000 	mov	r3, #0
    3300:	e5843000 	str	r3, [r4]
    3304:	1a000002 	bne	3314 <XDcfg_SetConfigRegister+0x3c>
    3308:	e5903004 	ldr	r3, [r0, #4]
    330c:	e5831008 	str	r1, [r3, #8]
    3310:	e8bd8010 	pop	{r4, pc}
    3314:	e306097c 	movw	r0, #27004	@ 0x697c
    3318:	e300117f 	movw	r1, #383	@ 0x17f
    331c:	e3400000 	movt	r0, #0
    3320:	eb0002d7 	bl	3e84 <Xil_Assert>
    3324:	e3a03001 	mov	r3, #1
    3328:	e5843000 	str	r3, [r4]
    332c:	e8bd8010 	pop	{r4, pc}
    3330:	e306097c 	movw	r0, #27004	@ 0x697c
    3334:	e300117e 	movw	r1, #382	@ 0x17e
    3338:	e3400000 	movt	r0, #0
    333c:	eb0002d0 	bl	3e84 <Xil_Assert>
    3340:	e3013424 	movw	r3, #5156	@ 0x1424
    3344:	e3a02001 	mov	r2, #1
    3348:	e3403001 	movt	r3, #1
    334c:	e5832000 	str	r2, [r3]
    3350:	e8bd8010 	pop	{r4, pc}

00003354 <XDcfg_GetConfigRegister>:
    3354:	e3500000 	cmp	r0, #0
    3358:	e92d4010 	push	{r4, lr}
    335c:	0a000013 	beq	33b0 <XDcfg_GetConfigRegister+0x5c>
    3360:	e5901008 	ldr	r1, [r0, #8]
    3364:	e3013111 	movw	r3, #4369	@ 0x1111
    3368:	e3413111 	movt	r3, #4369	@ 0x1111
    336c:	e3014424 	movw	r4, #5156	@ 0x1424
    3370:	e3404001 	movt	r4, #1
    3374:	e3a02000 	mov	r2, #0
    3378:	e1510003 	cmp	r1, r3
    337c:	e5842000 	str	r2, [r4]
    3380:	1a000002 	bne	3390 <XDcfg_GetConfigRegister+0x3c>
    3384:	e5903004 	ldr	r3, [r0, #4]
    3388:	e5930008 	ldr	r0, [r3, #8]
    338c:	e8bd8010 	pop	{r4, pc}
    3390:	e306097c 	movw	r0, #27004	@ 0x697c
    3394:	e300119b 	movw	r1, #411	@ 0x19b
    3398:	e3400000 	movt	r0, #0
    339c:	eb0002b8 	bl	3e84 <Xil_Assert>
    33a0:	e3a03001 	mov	r3, #1
    33a4:	e5843000 	str	r3, [r4]
    33a8:	e3a00000 	mov	r0, #0
    33ac:	e8bd8010 	pop	{r4, pc}
    33b0:	e306097c 	movw	r0, #27004	@ 0x697c
    33b4:	e300119a 	movw	r1, #410	@ 0x19a
    33b8:	e3400000 	movt	r0, #0
    33bc:	eb0002b0 	bl	3e84 <Xil_Assert>
    33c0:	e3013424 	movw	r3, #5156	@ 0x1424
    33c4:	e3a02001 	mov	r2, #1
    33c8:	e3403001 	movt	r3, #1
    33cc:	e5832000 	str	r2, [r3]
    33d0:	eafffff4 	b	33a8 <XDcfg_GetConfigRegister+0x54>

000033d4 <XDcfg_SetStatusRegister>:
    33d4:	e3500000 	cmp	r0, #0
    33d8:	e92d4010 	push	{r4, lr}
    33dc:	0a000012 	beq	342c <XDcfg_SetStatusRegister+0x58>
    33e0:	e5902008 	ldr	r2, [r0, #8]
    33e4:	e3013111 	movw	r3, #4369	@ 0x1111
    33e8:	e3413111 	movt	r3, #4369	@ 0x1111
    33ec:	e3014424 	movw	r4, #5156	@ 0x1424
    33f0:	e3404001 	movt	r4, #1
    33f4:	e1520003 	cmp	r2, r3
    33f8:	e3a03000 	mov	r3, #0
    33fc:	e5843000 	str	r3, [r4]
    3400:	1a000002 	bne	3410 <XDcfg_SetStatusRegister+0x3c>
    3404:	e5903004 	ldr	r3, [r0, #4]
    3408:	e5831014 	str	r1, [r3, #20]
    340c:	e8bd8010 	pop	{r4, pc}
    3410:	e306097c 	movw	r0, #27004	@ 0x697c
    3414:	e3a01f6d 	mov	r1, #436	@ 0x1b4
    3418:	e3400000 	movt	r0, #0
    341c:	eb000298 	bl	3e84 <Xil_Assert>
    3420:	e3a03001 	mov	r3, #1
    3424:	e5843000 	str	r3, [r4]
    3428:	e8bd8010 	pop	{r4, pc}
    342c:	e306097c 	movw	r0, #27004	@ 0x697c
    3430:	e30011b3 	movw	r1, #435	@ 0x1b3
    3434:	e3400000 	movt	r0, #0
    3438:	eb000291 	bl	3e84 <Xil_Assert>
    343c:	e3013424 	movw	r3, #5156	@ 0x1424
    3440:	e3a02001 	mov	r2, #1
    3444:	e3403001 	movt	r3, #1
    3448:	e5832000 	str	r2, [r3]
    344c:	e8bd8010 	pop	{r4, pc}

00003450 <XDcfg_GetStatusRegister>:
    3450:	e3500000 	cmp	r0, #0
    3454:	e92d4010 	push	{r4, lr}
    3458:	0a000013 	beq	34ac <XDcfg_GetStatusRegister+0x5c>
    345c:	e5901008 	ldr	r1, [r0, #8]
    3460:	e3013111 	movw	r3, #4369	@ 0x1111
    3464:	e3413111 	movt	r3, #4369	@ 0x1111
    3468:	e3014424 	movw	r4, #5156	@ 0x1424
    346c:	e3404001 	movt	r4, #1
    3470:	e3a02000 	mov	r2, #0
    3474:	e1510003 	cmp	r1, r3
    3478:	e5842000 	str	r2, [r4]
    347c:	1a000002 	bne	348c <XDcfg_GetStatusRegister+0x3c>
    3480:	e5903004 	ldr	r3, [r0, #4]
    3484:	e5930014 	ldr	r0, [r3, #20]
    3488:	e8bd8010 	pop	{r4, pc}
    348c:	e306097c 	movw	r0, #27004	@ 0x697c
    3490:	e30011cf 	movw	r1, #463	@ 0x1cf
    3494:	e3400000 	movt	r0, #0
    3498:	eb000279 	bl	3e84 <Xil_Assert>
    349c:	e3a03001 	mov	r3, #1
    34a0:	e5843000 	str	r3, [r4]
    34a4:	e3a00000 	mov	r0, #0
    34a8:	e8bd8010 	pop	{r4, pc}
    34ac:	e306097c 	movw	r0, #27004	@ 0x697c
    34b0:	e30011ce 	movw	r1, #462	@ 0x1ce
    34b4:	e3400000 	movt	r0, #0
    34b8:	eb000271 	bl	3e84 <Xil_Assert>
    34bc:	e3013424 	movw	r3, #5156	@ 0x1424
    34c0:	e3a02001 	mov	r2, #1
    34c4:	e3403001 	movt	r3, #1
    34c8:	e5832000 	str	r2, [r3]
    34cc:	eafffff4 	b	34a4 <XDcfg_GetStatusRegister+0x54>

000034d0 <XDcfg_SetRomShadowRegister>:
    34d0:	e3500000 	cmp	r0, #0
    34d4:	e92d4010 	push	{r4, lr}
    34d8:	0a000012 	beq	3528 <XDcfg_SetRomShadowRegister+0x58>
    34dc:	e5902008 	ldr	r2, [r0, #8]
    34e0:	e3013111 	movw	r3, #4369	@ 0x1111
    34e4:	e3413111 	movt	r3, #4369	@ 0x1111
    34e8:	e3014424 	movw	r4, #5156	@ 0x1424
    34ec:	e3404001 	movt	r4, #1
    34f0:	e1520003 	cmp	r2, r3
    34f4:	e3a03000 	mov	r3, #0
    34f8:	e5843000 	str	r3, [r4]
    34fc:	1a000002 	bne	350c <XDcfg_SetRomShadowRegister+0x3c>
    3500:	e5903004 	ldr	r3, [r0, #4]
    3504:	e5831028 	str	r1, [r3, #40]	@ 0x28
    3508:	e8bd8010 	pop	{r4, pc}
    350c:	e306097c 	movw	r0, #27004	@ 0x697c
    3510:	e30011eb 	movw	r1, #491	@ 0x1eb
    3514:	e3400000 	movt	r0, #0
    3518:	eb000259 	bl	3e84 <Xil_Assert>
    351c:	e3a03001 	mov	r3, #1
    3520:	e5843000 	str	r3, [r4]
    3524:	e8bd8010 	pop	{r4, pc}
    3528:	e306097c 	movw	r0, #27004	@ 0x697c
    352c:	e30011ea 	movw	r1, #490	@ 0x1ea
    3530:	e3400000 	movt	r0, #0
    3534:	eb000252 	bl	3e84 <Xil_Assert>
    3538:	e3013424 	movw	r3, #5156	@ 0x1424
    353c:	e3a02001 	mov	r2, #1
    3540:	e3403001 	movt	r3, #1
    3544:	e5832000 	str	r2, [r3]
    3548:	e8bd8010 	pop	{r4, pc}

0000354c <XDcfg_GetSoftwareIdRegister>:
    354c:	e3500000 	cmp	r0, #0
    3550:	e92d4010 	push	{r4, lr}
    3554:	0a000013 	beq	35a8 <XDcfg_GetSoftwareIdRegister+0x5c>
    3558:	e5901008 	ldr	r1, [r0, #8]
    355c:	e3013111 	movw	r3, #4369	@ 0x1111
    3560:	e3413111 	movt	r3, #4369	@ 0x1111
    3564:	e3014424 	movw	r4, #5156	@ 0x1424
    3568:	e3404001 	movt	r4, #1
    356c:	e3a02000 	mov	r2, #0
    3570:	e1510003 	cmp	r1, r3
    3574:	e5842000 	str	r2, [r4]
    3578:	1a000002 	bne	3588 <XDcfg_GetSoftwareIdRegister+0x3c>
    357c:	e5903004 	ldr	r3, [r0, #4]
    3580:	e5930030 	ldr	r0, [r3, #48]	@ 0x30
    3584:	e8bd8010 	pop	{r4, pc}
    3588:	e306097c 	movw	r0, #27004	@ 0x697c
    358c:	e3001205 	movw	r1, #517	@ 0x205
    3590:	e3400000 	movt	r0, #0
    3594:	eb00023a 	bl	3e84 <Xil_Assert>
    3598:	e3a03001 	mov	r3, #1
    359c:	e5843000 	str	r3, [r4]
    35a0:	e3a00000 	mov	r0, #0
    35a4:	e8bd8010 	pop	{r4, pc}
    35a8:	e306097c 	movw	r0, #27004	@ 0x697c
    35ac:	e3a01f81 	mov	r1, #516	@ 0x204
    35b0:	e3400000 	movt	r0, #0
    35b4:	eb000232 	bl	3e84 <Xil_Assert>
    35b8:	e3013424 	movw	r3, #5156	@ 0x1424
    35bc:	e3a02001 	mov	r2, #1
    35c0:	e3403001 	movt	r3, #1
    35c4:	e5832000 	str	r2, [r3]
    35c8:	eafffff4 	b	35a0 <XDcfg_GetSoftwareIdRegister+0x54>

000035cc <XDcfg_SetMiscControlRegister>:
    35cc:	e3500000 	cmp	r0, #0
    35d0:	e92d4010 	push	{r4, lr}
    35d4:	0a000014 	beq	362c <XDcfg_SetMiscControlRegister+0x60>
    35d8:	e5902008 	ldr	r2, [r0, #8]
    35dc:	e3013111 	movw	r3, #4369	@ 0x1111
    35e0:	e3413111 	movt	r3, #4369	@ 0x1111
    35e4:	e3014424 	movw	r4, #5156	@ 0x1424
    35e8:	e3404001 	movt	r4, #1
    35ec:	e1520003 	cmp	r2, r3
    35f0:	e3a03000 	mov	r3, #0
    35f4:	e5843000 	str	r3, [r4]
    35f8:	1a000004 	bne	3610 <XDcfg_SetMiscControlRegister+0x44>
    35fc:	e5903004 	ldr	r3, [r0, #4]
    3600:	e5932080 	ldr	r2, [r3, #128]	@ 0x80
    3604:	e1811002 	orr	r1, r1, r2
    3608:	e5831080 	str	r1, [r3, #128]	@ 0x80
    360c:	e8bd8010 	pop	{r4, pc}
    3610:	e306097c 	movw	r0, #27004	@ 0x697c
    3614:	e3001223 	movw	r1, #547	@ 0x223
    3618:	e3400000 	movt	r0, #0
    361c:	eb000218 	bl	3e84 <Xil_Assert>
    3620:	e3a03001 	mov	r3, #1
    3624:	e5843000 	str	r3, [r4]
    3628:	e8bd8010 	pop	{r4, pc}
    362c:	e306097c 	movw	r0, #27004	@ 0x697c
    3630:	e3001222 	movw	r1, #546	@ 0x222
    3634:	e3400000 	movt	r0, #0
    3638:	eb000211 	bl	3e84 <Xil_Assert>
    363c:	e3013424 	movw	r3, #5156	@ 0x1424
    3640:	e3a02001 	mov	r2, #1
    3644:	e3403001 	movt	r3, #1
    3648:	e5832000 	str	r2, [r3]
    364c:	e8bd8010 	pop	{r4, pc}

00003650 <XDcfg_GetMiscControlRegister>:
    3650:	e3500000 	cmp	r0, #0
    3654:	e92d4010 	push	{r4, lr}
    3658:	0a000013 	beq	36ac <XDcfg_GetMiscControlRegister+0x5c>
    365c:	e5901008 	ldr	r1, [r0, #8]
    3660:	e3013111 	movw	r3, #4369	@ 0x1111
    3664:	e3413111 	movt	r3, #4369	@ 0x1111
    3668:	e3014424 	movw	r4, #5156	@ 0x1424
    366c:	e3404001 	movt	r4, #1
    3670:	e3a02000 	mov	r2, #0
    3674:	e1510003 	cmp	r1, r3
    3678:	e5842000 	str	r2, [r4]
    367c:	1a000002 	bne	368c <XDcfg_GetMiscControlRegister+0x3c>
    3680:	e5903004 	ldr	r3, [r0, #4]
    3684:	e5930080 	ldr	r0, [r3, #128]	@ 0x80
    3688:	e8bd8010 	pop	{r4, pc}
    368c:	e306097c 	movw	r0, #27004	@ 0x697c
    3690:	e3a01d09 	mov	r1, #576	@ 0x240
    3694:	e3400000 	movt	r0, #0
    3698:	eb0001f9 	bl	3e84 <Xil_Assert>
    369c:	e3a03001 	mov	r3, #1
    36a0:	e5843000 	str	r3, [r4]
    36a4:	e3a00000 	mov	r0, #0
    36a8:	e8bd8010 	pop	{r4, pc}
    36ac:	e306097c 	movw	r0, #27004	@ 0x697c
    36b0:	e300123f 	movw	r1, #575	@ 0x23f
    36b4:	e3400000 	movt	r0, #0
    36b8:	eb0001f1 	bl	3e84 <Xil_Assert>
    36bc:	e3013424 	movw	r3, #5156	@ 0x1424
    36c0:	e3a02001 	mov	r2, #1
    36c4:	e3403001 	movt	r3, #1
    36c8:	e5832000 	str	r2, [r3]
    36cc:	eafffff4 	b	36a4 <XDcfg_GetMiscControlRegister+0x54>

000036d0 <XDcfg_IsDmaBusy>:
    36d0:	e3500000 	cmp	r0, #0
    36d4:	e92d4010 	push	{r4, lr}
    36d8:	0a000015 	beq	3734 <XDcfg_IsDmaBusy+0x64>
    36dc:	e5901008 	ldr	r1, [r0, #8]
    36e0:	e3013111 	movw	r3, #4369	@ 0x1111
    36e4:	e3413111 	movt	r3, #4369	@ 0x1111
    36e8:	e3014424 	movw	r4, #5156	@ 0x1424
    36ec:	e3404001 	movt	r4, #1
    36f0:	e3a02000 	mov	r2, #0
    36f4:	e1510003 	cmp	r1, r3
    36f8:	e5842000 	str	r2, [r4]
    36fc:	1a000004 	bne	3714 <XDcfg_IsDmaBusy+0x44>
    3700:	e5903004 	ldr	r3, [r0, #4]
    3704:	e5930014 	ldr	r0, [r3, #20]
    3708:	e1e00000 	mvn	r0, r0
    370c:	e1a00fa0 	lsr	r0, r0, #31
    3710:	e8bd8010 	pop	{r4, pc}
    3714:	e306097c 	movw	r0, #27004	@ 0x697c
    3718:	e300125b 	movw	r1, #603	@ 0x25b
    371c:	e3400000 	movt	r0, #0
    3720:	eb0001d7 	bl	3e84 <Xil_Assert>
    3724:	e3a03001 	mov	r3, #1
    3728:	e5843000 	str	r3, [r4]
    372c:	e3a00000 	mov	r0, #0
    3730:	e8bd8010 	pop	{r4, pc}
    3734:	e306097c 	movw	r0, #27004	@ 0x697c
    3738:	e300125a 	movw	r1, #602	@ 0x25a
    373c:	e3400000 	movt	r0, #0
    3740:	eb0001cf 	bl	3e84 <Xil_Assert>
    3744:	e3013424 	movw	r3, #5156	@ 0x1424
    3748:	e3a02001 	mov	r2, #1
    374c:	e3403001 	movt	r3, #1
    3750:	e5832000 	str	r2, [r3]
    3754:	eafffff4 	b	372c <XDcfg_IsDmaBusy+0x5c>

00003758 <XDcfg_InitiateDma>:
    3758:	e52de004 	push	{lr}		@ (str lr, [sp, #-4]!)
    375c:	e590e004 	ldr	lr, [r0, #4]
    3760:	e59dc004 	ldr	ip, [sp, #4]
    3764:	e58e1018 	str	r1, [lr, #24]
    3768:	e5901004 	ldr	r1, [r0, #4]
    376c:	e581201c 	str	r2, [r1, #28]
    3770:	e5902004 	ldr	r2, [r0, #4]
    3774:	e5823020 	str	r3, [r2, #32]
    3778:	e5903004 	ldr	r3, [r0, #4]
    377c:	e583c024 	str	ip, [r3, #36]	@ 0x24
    3780:	e49df004 	pop	{pc}		@ (ldr pc, [sp], #4)

00003784 <XDcfg_Transfer>:
    3784:	e92d47f0 	push	{r4, r5, r6, r7, r8, r9, sl, lr}
    3788:	e2504000 	subs	r4, r0, #0
    378c:	0a000053 	beq	38e0 <XDcfg_Transfer+0x15c>
    3790:	e5949008 	ldr	r9, [r4, #8]
    3794:	e301c111 	movw	ip, #4369	@ 0x1111
    3798:	e341c111 	movt	ip, #4369	@ 0x1111
    379c:	e3015424 	movw	r5, #5156	@ 0x1424
    37a0:	e1a06003 	mov	r6, r3
    37a4:	e3405001 	movt	r5, #1
    37a8:	e159000c 	cmp	r9, ip
    37ac:	e3a03000 	mov	r3, #0
    37b0:	e5853000 	str	r3, [r5]
    37b4:	1a00002e 	bne	3874 <XDcfg_Transfer+0xf0>
    37b8:	e1a08001 	mov	r8, r1
    37bc:	e1a07002 	mov	r7, r2
    37c0:	ebffffc2 	bl	36d0 <XDcfg_IsDmaBusy>
    37c4:	e3500000 	cmp	r0, #0
    37c8:	0a00004d 	beq	3904 <XDcfg_Transfer+0x180>
    37cc:	e5943004 	ldr	r3, [r4, #4]
    37d0:	e5932014 	ldr	r2, [r3, #20]
    37d4:	e3120010 	tst	r2, #16
    37d8:	e59d2024 	ldr	r2, [sp, #36]	@ 0x24
    37dc:	1a00002c 	bne	3894 <XDcfg_Transfer+0x110>
    37e0:	e3520005 	cmp	r2, #5
    37e4:	1a000048 	bne	390c <XDcfg_Transfer+0x188>
    37e8:	e3570000 	cmp	r7, #0
    37ec:	13580000 	cmpne	r8, #0
    37f0:	0a000038 	beq	38d8 <XDcfg_Transfer+0x154>
    37f4:	e59d2020 	ldr	r2, [sp, #32]
    37f8:	e3520000 	cmp	r2, #0
    37fc:	13560000 	cmpne	r6, #0
    3800:	03a01001 	moveq	r1, #1
    3804:	13a01000 	movne	r1, #0
    3808:	0a000032 	beq	38d8 <XDcfg_Transfer+0x154>
    380c:	e59d2024 	ldr	r2, [sp, #36]	@ 0x24
    3810:	e3520005 	cmp	r2, #5
    3814:	e5932080 	ldr	r2, [r3, #128]	@ 0x80
    3818:	0a00007a 	beq	3a08 <XDcfg_Transfer+0x284>
    381c:	e3c22010 	bic	r2, r2, #16
    3820:	e5832080 	str	r2, [r3, #128]	@ 0x80
    3824:	e3013111 	movw	r3, #4369	@ 0x1111
    3828:	e5942008 	ldr	r2, [r4, #8]
    382c:	e3413111 	movt	r3, #4369	@ 0x1111
    3830:	e5851000 	str	r1, [r5]
    3834:	e1520003 	cmp	r2, r3
    3838:	1a000044 	bne	3950 <XDcfg_Transfer+0x1cc>
    383c:	e5942004 	ldr	r2, [r4, #4]
    3840:	e5923000 	ldr	r3, [r2]
    3844:	e3833402 	orr	r3, r3, #33554432	@ 0x2000000
    3848:	e5823000 	str	r3, [r2]
    384c:	e5943004 	ldr	r3, [r4, #4]
    3850:	e5838018 	str	r8, [r3, #24]
    3854:	e5943004 	ldr	r3, [r4, #4]
    3858:	e583601c 	str	r6, [r3, #28]
    385c:	e5943004 	ldr	r3, [r4, #4]
    3860:	e5837020 	str	r7, [r3, #32]
    3864:	e59d2020 	ldr	r2, [sp, #32]
    3868:	e5943004 	ldr	r3, [r4, #4]
    386c:	e5832024 	str	r2, [r3, #36]	@ 0x24
    3870:	ea000005 	b	388c <XDcfg_Transfer+0x108>
    3874:	e306097c 	movw	r0, #27004	@ 0x697c
    3878:	e3a01fc2 	mov	r1, #776	@ 0x308
    387c:	e3400000 	movt	r0, #0
    3880:	eb00017f 	bl	3e84 <Xil_Assert>
    3884:	e3a03001 	mov	r3, #1
    3888:	e5853000 	str	r3, [r5]
    388c:	e3a00000 	mov	r0, #0
    3890:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
    3894:	e2422001 	sub	r2, r2, #1
    3898:	e3520001 	cmp	r2, #1
    389c:	9a00001c 	bls	3914 <XDcfg_Transfer+0x190>
    38a0:	e59d2024 	ldr	r2, [sp, #36]	@ 0x24
    38a4:	e3520003 	cmp	r2, #3
    38a8:	0a000004 	beq	38c0 <XDcfg_Transfer+0x13c>
    38ac:	e59d2024 	ldr	r2, [sp, #36]	@ 0x24
    38b0:	e2422004 	sub	r2, r2, #4
    38b4:	e3520001 	cmp	r2, #1
    38b8:	8afffff3 	bhi	388c <XDcfg_Transfer+0x108>
    38bc:	eaffffc9 	b	37e8 <XDcfg_Transfer+0x64>
    38c0:	e59d2020 	ldr	r2, [sp, #32]
    38c4:	e3520000 	cmp	r2, #0
    38c8:	13560000 	cmpne	r6, #0
    38cc:	03a01001 	moveq	r1, #1
    38d0:	13a01000 	movne	r1, #0
    38d4:	1a000024 	bne	396c <XDcfg_Transfer+0x1e8>
    38d8:	e3a0000f 	mov	r0, #15
    38dc:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
    38e0:	e306097c 	movw	r0, #27004	@ 0x697c
    38e4:	e3001307 	movw	r1, #775	@ 0x307
    38e8:	e3400000 	movt	r0, #0
    38ec:	eb000164 	bl	3e84 <Xil_Assert>
    38f0:	e3013424 	movw	r3, #5156	@ 0x1424
    38f4:	e3a02001 	mov	r2, #1
    38f8:	e3403001 	movt	r3, #1
    38fc:	e5832000 	str	r2, [r3]
    3900:	eaffffe1 	b	388c <XDcfg_Transfer+0x108>
    3904:	e3a00015 	mov	r0, #21
    3908:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
    390c:	e3a00001 	mov	r0, #1
    3910:	e8bd87f0 	pop	{r4, r5, r6, r7, r8, r9, sl, pc}
    3914:	e3570000 	cmp	r7, #0
    3918:	13580000 	cmpne	r8, #0
    391c:	03a01001 	moveq	r1, #1
    3920:	13a01000 	movne	r1, #0
    3924:	0affffeb 	beq	38d8 <XDcfg_Transfer+0x154>
    3928:	e59d2024 	ldr	r2, [sp, #36]	@ 0x24
    392c:	e3520001 	cmp	r2, #1
    3930:	e5932080 	ldr	r2, [r3, #128]	@ 0x80
    3934:	e3c22010 	bic	r2, r2, #16
    3938:	e5832080 	str	r2, [r3, #128]	@ 0x80
    393c:	0a000033 	beq	3a10 <XDcfg_Transfer+0x28c>
    3940:	e5943008 	ldr	r3, [r4, #8]
    3944:	e5851000 	str	r1, [r5]
    3948:	e1530009 	cmp	r3, r9
    394c:	0affffba 	beq	383c <XDcfg_Transfer+0xb8>
    3950:	e306097c 	movw	r0, #27004	@ 0x697c
    3954:	e3a010ed 	mov	r1, #237	@ 0xed
    3958:	e3400000 	movt	r0, #0
    395c:	eb000148 	bl	3e84 <Xil_Assert>
    3960:	e3a03001 	mov	r3, #1
    3964:	e5853000 	str	r3, [r5]
    3968:	eaffffb7 	b	384c <XDcfg_Transfer+0xc8>
    396c:	e5932080 	ldr	r2, [r3, #128]	@ 0x80
    3970:	e1a00004 	mov	r0, r4
    3974:	e3c22010 	bic	r2, r2, #16
    3978:	e5832080 	str	r2, [r3, #128]	@ 0x80
    397c:	e3e02000 	mvn	r2, #0
    3980:	e5943004 	ldr	r3, [r4, #4]
    3984:	e5838018 	str	r8, [r3, #24]
    3988:	e5943004 	ldr	r3, [r4, #4]
    398c:	e583201c 	str	r2, [r3, #28]
    3990:	e5943004 	ldr	r3, [r4, #4]
    3994:	e5837020 	str	r7, [r3, #32]
    3998:	e5943004 	ldr	r3, [r4, #4]
    399c:	e5831024 	str	r1, [r3, #36]	@ 0x24
    39a0:	eb000067 	bl	3b44 <XDcfg_IntrGetEnabled>
    39a4:	e30f18ef 	movw	r1, #63727	@ 0xf8ef
    39a8:	e1a05000 	mov	r5, r0
    39ac:	e34010f7 	movt	r1, #247	@ 0xf7
    39b0:	e1a00004 	mov	r0, r4
    39b4:	eb00003e 	bl	3ab4 <XDcfg_IntrDisable>
    39b8:	e5942004 	ldr	r2, [r4, #4]
    39bc:	e282200c 	add	r2, r2, #12
    39c0:	e5923000 	ldr	r3, [r2]
    39c4:	e3130a01 	tst	r3, #4096	@ 0x1000
    39c8:	0afffffc 	beq	39c0 <XDcfg_Transfer+0x23c>
    39cc:	e1a01005 	mov	r1, r5
    39d0:	e1a00004 	mov	r0, r4
    39d4:	eb000012 	bl	3a24 <XDcfg_IntrEnable>
    39d8:	e5943004 	ldr	r3, [r4, #4]
    39dc:	e3e01000 	mvn	r1, #0
    39e0:	e3a02000 	mov	r2, #0
    39e4:	e5831018 	str	r1, [r3, #24]
    39e8:	e5943004 	ldr	r3, [r4, #4]
    39ec:	e583601c 	str	r6, [r3, #28]
    39f0:	e5943004 	ldr	r3, [r4, #4]
    39f4:	e5832020 	str	r2, [r3, #32]
    39f8:	e59d2020 	ldr	r2, [sp, #32]
    39fc:	e5943004 	ldr	r3, [r4, #4]
    3a00:	e5832024 	str	r2, [r3, #36]	@ 0x24
    3a04:	eaffffa0 	b	388c <XDcfg_Transfer+0x108>
    3a08:	e3822010 	orr	r2, r2, #16
    3a0c:	e5832080 	str	r2, [r3, #128]	@ 0x80
    3a10:	e5942004 	ldr	r2, [r4, #4]
    3a14:	e5923000 	ldr	r3, [r2]
    3a18:	e3c33402 	bic	r3, r3, #33554432	@ 0x2000000
    3a1c:	e5823000 	str	r3, [r2]
    3a20:	eaffff89 	b	384c <XDcfg_Transfer+0xc8>

00003a24 <XDcfg_IntrEnable>:
    3a24:	e3500000 	cmp	r0, #0
    3a28:	e92d4010 	push	{r4, lr}
    3a2c:	0a000017 	beq	3a90 <XDcfg_IntrEnable+0x6c>
    3a30:	e5902008 	ldr	r2, [r0, #8]
    3a34:	e3013111 	movw	r3, #4369	@ 0x1111
    3a38:	e3413111 	movt	r3, #4369	@ 0x1111
    3a3c:	e3014424 	movw	r4, #5156	@ 0x1424
    3a40:	e3404001 	movt	r4, #1
    3a44:	e1520003 	cmp	r2, r3
    3a48:	e3a03000 	mov	r3, #0
    3a4c:	e5843000 	str	r3, [r4]
    3a50:	1a000007 	bne	3a74 <XDcfg_IntrEnable+0x50>
    3a54:	e5900004 	ldr	r0, [r0, #4]
    3a58:	e30f38ef 	movw	r3, #63727	@ 0xf8ef
    3a5c:	e34030f7 	movt	r3, #247	@ 0xf7
    3a60:	e0033001 	and	r3, r3, r1
    3a64:	e5902010 	ldr	r2, [r0, #16]
    3a68:	e1c23003 	bic	r3, r2, r3
    3a6c:	e5803010 	str	r3, [r0, #16]
    3a70:	e8bd8010 	pop	{r4, pc}
    3a74:	e3060988 	movw	r0, #27016	@ 0x6988
    3a78:	e3a01045 	mov	r1, #69	@ 0x45
    3a7c:	e3400000 	movt	r0, #0
    3a80:	eb0000ff 	bl	3e84 <Xil_Assert>
    3a84:	e3a03001 	mov	r3, #1
    3a88:	e5843000 	str	r3, [r4]
    3a8c:	e8bd8010 	pop	{r4, pc}
    3a90:	e3060988 	movw	r0, #27016	@ 0x6988
    3a94:	e3a01044 	mov	r1, #68	@ 0x44
    3a98:	e3400000 	movt	r0, #0
    3a9c:	eb0000f8 	bl	3e84 <Xil_Assert>
    3aa0:	e3013424 	movw	r3, #5156	@ 0x1424
    3aa4:	e3a02001 	mov	r2, #1
    3aa8:	e3403001 	movt	r3, #1
    3aac:	e5832000 	str	r2, [r3]
    3ab0:	e8bd8010 	pop	{r4, pc}

00003ab4 <XDcfg_IntrDisable>:
    3ab4:	e3500000 	cmp	r0, #0
    3ab8:	e92d4010 	push	{r4, lr}
    3abc:	0a000017 	beq	3b20 <XDcfg_IntrDisable+0x6c>
    3ac0:	e5902008 	ldr	r2, [r0, #8]
    3ac4:	e3013111 	movw	r3, #4369	@ 0x1111
    3ac8:	e3413111 	movt	r3, #4369	@ 0x1111
    3acc:	e3014424 	movw	r4, #5156	@ 0x1424
    3ad0:	e3404001 	movt	r4, #1
    3ad4:	e1520003 	cmp	r2, r3
    3ad8:	e3a03000 	mov	r3, #0
    3adc:	e5843000 	str	r3, [r4]
    3ae0:	1a000007 	bne	3b04 <XDcfg_IntrDisable+0x50>
    3ae4:	e5902004 	ldr	r2, [r0, #4]
    3ae8:	e30f38ef 	movw	r3, #63727	@ 0xf8ef
    3aec:	e34030f7 	movt	r3, #247	@ 0xf7
    3af0:	e0033001 	and	r3, r3, r1
    3af4:	e5921010 	ldr	r1, [r2, #16]
    3af8:	e1833001 	orr	r3, r3, r1
    3afc:	e5823010 	str	r3, [r2, #16]
    3b00:	e8bd8010 	pop	{r4, pc}
    3b04:	e3060988 	movw	r0, #27016	@ 0x6988
    3b08:	e3a0106b 	mov	r1, #107	@ 0x6b
    3b0c:	e3400000 	movt	r0, #0
    3b10:	eb0000db 	bl	3e84 <Xil_Assert>
    3b14:	e3a03001 	mov	r3, #1
    3b18:	e5843000 	str	r3, [r4]
    3b1c:	e8bd8010 	pop	{r4, pc}
    3b20:	e3060988 	movw	r0, #27016	@ 0x6988
    3b24:	e3a0106a 	mov	r1, #106	@ 0x6a
    3b28:	e3400000 	movt	r0, #0
    3b2c:	eb0000d4 	bl	3e84 <Xil_Assert>
    3b30:	e3013424 	movw	r3, #5156	@ 0x1424
    3b34:	e3a02001 	mov	r2, #1
    3b38:	e3403001 	movt	r3, #1
    3b3c:	e5832000 	str	r2, [r3]
    3b40:	e8bd8010 	pop	{r4, pc}

00003b44 <XDcfg_IntrGetEnabled>:
    3b44:	e3500000 	cmp	r0, #0
    3b48:	e92d4010 	push	{r4, lr}
    3b4c:	0a000014 	beq	3ba4 <XDcfg_IntrGetEnabled+0x60>
    3b50:	e5901008 	ldr	r1, [r0, #8]
    3b54:	e3013111 	movw	r3, #4369	@ 0x1111
    3b58:	e3413111 	movt	r3, #4369	@ 0x1111
    3b5c:	e3014424 	movw	r4, #5156	@ 0x1424
    3b60:	e3404001 	movt	r4, #1
    3b64:	e3a02000 	mov	r2, #0
    3b68:	e1510003 	cmp	r1, r3
    3b6c:	e5842000 	str	r2, [r4]
    3b70:	1a000003 	bne	3b84 <XDcfg_IntrGetEnabled+0x40>
    3b74:	e5903004 	ldr	r3, [r0, #4]
    3b78:	e5930010 	ldr	r0, [r3, #16]
    3b7c:	e1e00000 	mvn	r0, r0
    3b80:	e8bd8010 	pop	{r4, pc}
    3b84:	e3060988 	movw	r0, #27016	@ 0x6988
    3b88:	e3a0108b 	mov	r1, #139	@ 0x8b
    3b8c:	e3400000 	movt	r0, #0
    3b90:	eb0000bb 	bl	3e84 <Xil_Assert>
    3b94:	e3a03001 	mov	r3, #1
    3b98:	e5843000 	str	r3, [r4]
    3b9c:	e3a00000 	mov	r0, #0
    3ba0:	e8bd8010 	pop	{r4, pc}
    3ba4:	e3060988 	movw	r0, #27016	@ 0x6988
    3ba8:	e3a0108a 	mov	r1, #138	@ 0x8a
    3bac:	e3400000 	movt	r0, #0
    3bb0:	eb0000b3 	bl	3e84 <Xil_Assert>
    3bb4:	e3013424 	movw	r3, #5156	@ 0x1424
    3bb8:	e3a02001 	mov	r2, #1
    3bbc:	e3403001 	movt	r3, #1
    3bc0:	e5832000 	str	r2, [r3]
    3bc4:	eafffff4 	b	3b9c <XDcfg_IntrGetEnabled+0x58>

00003bc8 <XDcfg_IntrGetStatus>:
    3bc8:	e3500000 	cmp	r0, #0
    3bcc:	e92d4010 	push	{r4, lr}
    3bd0:	0a000013 	beq	3c24 <XDcfg_IntrGetStatus+0x5c>
    3bd4:	e5901008 	ldr	r1, [r0, #8]
    3bd8:	e3013111 	movw	r3, #4369	@ 0x1111
    3bdc:	e3413111 	movt	r3, #4369	@ 0x1111
    3be0:	e3014424 	movw	r4, #5156	@ 0x1424
    3be4:	e3404001 	movt	r4, #1
    3be8:	e3a02000 	mov	r2, #0
    3bec:	e1510003 	cmp	r1, r3
    3bf0:	e5842000 	str	r2, [r4]
    3bf4:	1a000002 	bne	3c04 <XDcfg_IntrGetStatus+0x3c>
    3bf8:	e5903004 	ldr	r3, [r0, #4]
    3bfc:	e593000c 	ldr	r0, [r3, #12]
    3c00:	e8bd8010 	pop	{r4, pc}
    3c04:	e3060988 	movw	r0, #27016	@ 0x6988
    3c08:	e3a010a9 	mov	r1, #169	@ 0xa9
    3c0c:	e3400000 	movt	r0, #0
    3c10:	eb00009b 	bl	3e84 <Xil_Assert>
    3c14:	e3a03001 	mov	r3, #1
    3c18:	e5843000 	str	r3, [r4]
    3c1c:	e3a00000 	mov	r0, #0
    3c20:	e8bd8010 	pop	{r4, pc}
    3c24:	e3060988 	movw	r0, #27016	@ 0x6988
    3c28:	e3a010a8 	mov	r1, #168	@ 0xa8
    3c2c:	e3400000 	movt	r0, #0
    3c30:	eb000093 	bl	3e84 <Xil_Assert>
    3c34:	e3013424 	movw	r3, #5156	@ 0x1424
    3c38:	e3a02001 	mov	r2, #1
    3c3c:	e3403001 	movt	r3, #1
    3c40:	e5832000 	str	r2, [r3]
    3c44:	eafffff4 	b	3c1c <XDcfg_IntrGetStatus+0x54>

00003c48 <XDcfg_IntrClear>:
    3c48:	e3500000 	cmp	r0, #0
    3c4c:	e92d4010 	push	{r4, lr}
    3c50:	0a000012 	beq	3ca0 <XDcfg_IntrClear+0x58>
    3c54:	e5902008 	ldr	r2, [r0, #8]
    3c58:	e3013111 	movw	r3, #4369	@ 0x1111
    3c5c:	e3413111 	movt	r3, #4369	@ 0x1111
    3c60:	e3014424 	movw	r4, #5156	@ 0x1424
    3c64:	e3404001 	movt	r4, #1
    3c68:	e1520003 	cmp	r2, r3
    3c6c:	e3a03000 	mov	r3, #0
    3c70:	e5843000 	str	r3, [r4]
    3c74:	1a000002 	bne	3c84 <XDcfg_IntrClear+0x3c>
    3c78:	e5903004 	ldr	r3, [r0, #4]
    3c7c:	e583100c 	str	r1, [r3, #12]
    3c80:	e8bd8010 	pop	{r4, pc}
    3c84:	e3060988 	movw	r0, #27016	@ 0x6988
    3c88:	e3a010c9 	mov	r1, #201	@ 0xc9
    3c8c:	e3400000 	movt	r0, #0
    3c90:	eb00007b 	bl	3e84 <Xil_Assert>
    3c94:	e3a03001 	mov	r3, #1
    3c98:	e5843000 	str	r3, [r4]
    3c9c:	e8bd8010 	pop	{r4, pc}
    3ca0:	e3060988 	movw	r0, #27016	@ 0x6988
    3ca4:	e3a010c8 	mov	r1, #200	@ 0xc8
    3ca8:	e3400000 	movt	r0, #0
    3cac:	eb000074 	bl	3e84 <Xil_Assert>
    3cb0:	e3013424 	movw	r3, #5156	@ 0x1424
    3cb4:	e3a02001 	mov	r2, #1
    3cb8:	e3403001 	movt	r3, #1
    3cbc:	e5832000 	str	r2, [r3]
    3cc0:	e8bd8010 	pop	{r4, pc}

00003cc4 <XDcfg_InterruptHandler>:
    3cc4:	e3500000 	cmp	r0, #0
    3cc8:	e92d4010 	push	{r4, lr}
    3ccc:	0a000016 	beq	3d2c <XDcfg_InterruptHandler+0x68>
    3cd0:	e5901008 	ldr	r1, [r0, #8]
    3cd4:	e3013111 	movw	r3, #4369	@ 0x1111
    3cd8:	e3413111 	movt	r3, #4369	@ 0x1111
    3cdc:	e3014424 	movw	r4, #5156	@ 0x1424
    3ce0:	e3404001 	movt	r4, #1
    3ce4:	e3a02000 	mov	r2, #0
    3ce8:	e1510003 	cmp	r1, r3
    3cec:	e5842000 	str	r2, [r4]
    3cf0:	1a000006 	bne	3d10 <XDcfg_InterruptHandler+0x4c>
    3cf4:	e5903004 	ldr	r3, [r0, #4]
    3cf8:	e5902010 	ldr	r2, [r0, #16]
    3cfc:	e8bd4010 	pop	{r4, lr}
    3d00:	e593100c 	ldr	r1, [r3, #12]
    3d04:	e5900014 	ldr	r0, [r0, #20]
    3d08:	e583100c 	str	r1, [r3, #12]
    3d0c:	e12fff12 	bx	r2
    3d10:	e3060988 	movw	r0, #27016	@ 0x6988
    3d14:	e3a010e7 	mov	r1, #231	@ 0xe7
    3d18:	e3400000 	movt	r0, #0
    3d1c:	eb000058 	bl	3e84 <Xil_Assert>
    3d20:	e3a03001 	mov	r3, #1
    3d24:	e5843000 	str	r3, [r4]
    3d28:	e8bd8010 	pop	{r4, pc}
    3d2c:	e3060988 	movw	r0, #27016	@ 0x6988
    3d30:	e3a010e6 	mov	r1, #230	@ 0xe6
    3d34:	e3400000 	movt	r0, #0
    3d38:	eb000051 	bl	3e84 <Xil_Assert>
    3d3c:	e3013424 	movw	r3, #5156	@ 0x1424
    3d40:	e3a02001 	mov	r2, #1
    3d44:	e3403001 	movt	r3, #1
    3d48:	e5832000 	str	r2, [r3]
    3d4c:	e8bd8010 	pop	{r4, pc}

00003d50 <XDcfg_SetHandler>:
    3d50:	e3500000 	cmp	r0, #0
    3d54:	e92d4010 	push	{r4, lr}
    3d58:	0a000014 	beq	3db0 <XDcfg_SetHandler+0x60>
    3d5c:	e3014424 	movw	r4, #5156	@ 0x1424
    3d60:	e3510000 	cmp	r1, #0
    3d64:	e3404001 	movt	r4, #1
    3d68:	e3a03000 	mov	r3, #0
    3d6c:	e5843000 	str	r3, [r4]
    3d70:	0a000017 	beq	3dd4 <XDcfg_SetHandler+0x84>
    3d74:	e590c008 	ldr	ip, [r0, #8]
    3d78:	e3013111 	movw	r3, #4369	@ 0x1111
    3d7c:	e3413111 	movt	r3, #4369	@ 0x1111
    3d80:	e15c0003 	cmp	ip, r3
    3d84:	1a000002 	bne	3d94 <XDcfg_SetHandler+0x44>
    3d88:	e5801010 	str	r1, [r0, #16]
    3d8c:	e5802014 	str	r2, [r0, #20]
    3d90:	e8bd8010 	pop	{r4, pc}
    3d94:	e3060988 	movw	r0, #27016	@ 0x6988
    3d98:	e3001119 	movw	r1, #281	@ 0x119
    3d9c:	e3400000 	movt	r0, #0
    3da0:	eb000037 	bl	3e84 <Xil_Assert>
    3da4:	e3a03001 	mov	r3, #1
    3da8:	e5843000 	str	r3, [r4]
    3dac:	e8bd8010 	pop	{r4, pc}
    3db0:	e3060988 	movw	r0, #27016	@ 0x6988
    3db4:	e3001117 	movw	r1, #279	@ 0x117
    3db8:	e3400000 	movt	r0, #0
    3dbc:	eb000030 	bl	3e84 <Xil_Assert>
    3dc0:	e3013424 	movw	r3, #5156	@ 0x1424
    3dc4:	e3a02001 	mov	r2, #1
    3dc8:	e3403001 	movt	r3, #1
    3dcc:	e5832000 	str	r2, [r3]
    3dd0:	e8bd8010 	pop	{r4, pc}
    3dd4:	e3060988 	movw	r0, #27016	@ 0x6988
    3dd8:	e3a01f46 	mov	r1, #280	@ 0x118
    3ddc:	e3400000 	movt	r0, #0
    3de0:	eb000027 	bl	3e84 <Xil_Assert>
    3de4:	e3a03001 	mov	r3, #1
    3de8:	e5843000 	str	r3, [r4]
    3dec:	e8bd8010 	pop	{r4, pc}

00003df0 <XDcfg_LookupConfig>:
    3df0:	e3083628 	movw	r3, #34344	@ 0x8628
    3df4:	e3403000 	movt	r3, #0
    3df8:	e1d320b0 	ldrh	r2, [r3]
    3dfc:	e1520000 	cmp	r2, r0
    3e00:	01a00003 	moveq	r0, r3
    3e04:	13a00000 	movne	r0, #0
    3e08:	e12fff1e 	bx	lr
    3e0c:	00011040 	.word	0x00011040
    3e10:	00011040 	.word	0x00011040
    3e14:	00011040 	.word	0x00011040
    3e18:	00011574 	.word	0x00011574
    3e1c:	ffff6000 	.word	0xffff6000

00003e20 <_start>:
    3e20:	eb000603 	bl	5634 <__cpu_init>
    3e24:	e3a00000 	mov	r0, #0
    3e28:	e51f1024 	ldr	r1, [pc, #-36]	@ 3e0c <XDcfg_LookupConfig+0x1c>
    3e2c:	e51f2024 	ldr	r2, [pc, #-36]	@ 3e10 <XDcfg_LookupConfig+0x20>
    3e30:	e1510002 	cmp	r1, r2
    3e34:	aa000001 	bge	3e40 <_start+0x20>
    3e38:	e4810004 	str	r0, [r1], #4
    3e3c:	eafffffb 	b	3e30 <_start+0x10>
    3e40:	e51f1034 	ldr	r1, [pc, #-52]	@ 3e14 <XDcfg_LookupConfig+0x24>
    3e44:	e51f2034 	ldr	r2, [pc, #-52]	@ 3e18 <XDcfg_LookupConfig+0x28>
    3e48:	e1510002 	cmp	r1, r2
    3e4c:	aa000001 	bge	3e58 <_start+0x38>
    3e50:	e4810004 	str	r0, [r1], #4
    3e54:	eafffffb 	b	3e48 <_start+0x28>
    3e58:	e51fd044 	ldr	sp, [pc, #-68]	@ 3e1c <XDcfg_LookupConfig+0x2c>
    3e5c:	e3a00000 	mov	r0, #0
    3e60:	e3a01000 	mov	r1, #0
    3e64:	eb0005df 	bl	55e8 <XTime_SetTime>
    3e68:	fa00076f 	blx	5c2c <__libc_init_array>
    3e6c:	e3a00000 	mov	r0, #0
    3e70:	e3a01000 	mov	r1, #0
    3e74:	eb000974 	bl	644c <main>
    3e78:	fa000781 	blx	5c84 <__libc_fini_array>
    3e7c:	fa000738 	blx	5b64 <exit>
    3e80:	eafffffe 	b	3e80 <_start+0x60>

00003e84 <Xil_Assert>:
    3e84:	e3013420 	movw	r3, #5152	@ 0x1420
    3e88:	e92d4010 	push	{r4, lr}
    3e8c:	e3403001 	movt	r3, #1
    3e90:	e5933000 	ldr	r3, [r3]
    3e94:	e3530000 	cmp	r3, #0
    3e98:	0a000000 	beq	3ea0 <Xil_Assert+0x1c>
    3e9c:	e12fff33 	blx	r3
    3ea0:	e30835ec 	movw	r3, #34284	@ 0x85ec
    3ea4:	e3403000 	movt	r3, #0
    3ea8:	e5933000 	ldr	r3, [r3]
    3eac:	e3530000 	cmp	r3, #0
    3eb0:	08bd8010 	popeq	{r4, pc}
    3eb4:	eafffffe 	b	3eb4 <Xil_Assert+0x30>

00003eb8 <Xil_AssertSetCallback>:
    3eb8:	e3013420 	movw	r3, #5152	@ 0x1420
    3ebc:	e3403001 	movt	r3, #1
    3ec0:	e5830000 	str	r0, [r3]
    3ec4:	e12fff1e 	bx	lr

00003ec8 <XNullHandler>:
    3ec8:	e12fff1e 	bx	lr

00003ecc <Xil_DCacheInvalidateLine>:
    3ecc:	e10f3000 	mrs	r3, CPSR
    3ed0:	e38320c0 	orr	r2, r3, #192	@ 0xc0
    3ed4:	e129f002 	msr	CPSR_fc, r2
    3ed8:	e3a02a02 	mov	r2, #8192	@ 0x2000
    3edc:	e34f28f0 	movt	r2, #63728	@ 0xf8f0
    3ee0:	e5820770 	str	r0, [r2, #1904]	@ 0x770
    3ee4:	f57ff04f 	dsb	sy
    3ee8:	e3a02000 	mov	r2, #0
    3eec:	ee402f10 	mcr	15, 2, r2, cr0, cr0, {0}
    3ef0:	e3c0001f 	bic	r0, r0, #31
    3ef4:	ee070f36 	mcr	15, 0, r0, cr7, cr6, {1}
    3ef8:	f57ff04f 	dsb	sy
    3efc:	e129f003 	msr	CPSR_fc, r3
    3f00:	e12fff1e 	bx	lr

00003f04 <Xil_DCacheInvalidateRange>:
    3f04:	e92d4010 	push	{r4, lr}
    3f08:	e10fe000 	mrs	lr, CPSR
    3f0c:	e38e30c0 	orr	r3, lr, #192	@ 0xc0
    3f10:	e129f003 	msr	CPSR_fc, r3
    3f14:	e3510000 	cmp	r1, #0
    3f18:	0a000038 	beq	4000 <Xil_DCacheInvalidateRange+0xfc>
    3f1c:	e0902001 	adds	r2, r0, r1
    3f20:	2a00001b 	bcs	3f94 <Xil_DCacheInvalidateRange+0x90>
    3f24:	e310001f 	tst	r0, #31
    3f28:	e202c01f 	and	ip, r2, #31
    3f2c:	1a00001d 	bne	3fa8 <Xil_DCacheInvalidateRange+0xa4>
    3f30:	e35c0000 	cmp	ip, #0
    3f34:	1a00003c 	bne	402c <Xil_DCacheInvalidateRange+0x128>
    3f38:	e1520000 	cmp	r2, r0
    3f3c:	da00002e 	ble	3ffc <Xil_DCacheInvalidateRange+0xf8>
    3f40:	e3a01a02 	mov	r1, #8192	@ 0x2000
    3f44:	e1a03000 	mov	r3, r0
    3f48:	e34f18f0 	movt	r1, #63728	@ 0xf8f0
    3f4c:	e3a0c000 	mov	ip, #0
    3f50:	e3730021 	cmn	r3, #33	@ 0x21
    3f54:	e5813770 	str	r3, [r1, #1904]	@ 0x770
    3f58:	e2833020 	add	r3, r3, #32
    3f5c:	83e03000 	mvnhi	r3, #0
    3f60:	e1520003 	cmp	r2, r3
    3f64:	e581c730 	str	ip, [r1, #1840]	@ 0x730
    3f68:	cafffff8 	bgt	3f50 <Xil_DCacheInvalidateRange+0x4c>
    3f6c:	e1500002 	cmp	r0, r2
    3f70:	aa000021 	bge	3ffc <Xil_DCacheInvalidateRange+0xf8>
    3f74:	ee070f36 	mcr	15, 0, r0, cr7, cr6, {1}
    3f78:	e3700021 	cmn	r0, #33	@ 0x21
    3f7c:	9a000021 	bls	4008 <Xil_DCacheInvalidateRange+0x104>
    3f80:	e3520000 	cmp	r2, #0
    3f84:	ba00001c 	blt	3ffc <Xil_DCacheInvalidateRange+0xf8>
    3f88:	e3e03000 	mvn	r3, #0
    3f8c:	ee073f36 	mcr	15, 0, r3, cr7, cr6, {1}
    3f90:	eafffffd 	b	3f8c <Xil_DCacheInvalidateRange+0x88>
    3f94:	e310001f 	tst	r0, #31
    3f98:	03e02000 	mvneq	r2, #0
    3f9c:	0a000022 	beq	402c <Xil_DCacheInvalidateRange+0x128>
    3fa0:	e3a0c01f 	mov	ip, #31
    3fa4:	e3e02000 	mvn	r2, #0
    3fa8:	e3c0101f 	bic	r1, r0, #31
    3fac:	e3a00000 	mov	r0, #0
    3fb0:	ee400f10 	mcr	15, 2, r0, cr0, cr0, {0}
    3fb4:	ee071f3e 	mcr	15, 0, r1, cr7, cr14, {1}
    3fb8:	f57ff04f 	dsb	sy
    3fbc:	e3a03a02 	mov	r3, #8192	@ 0x2000
    3fc0:	e3710020 	cmn	r1, #32
    3fc4:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    3fc8:	e3a04003 	mov	r4, #3
    3fcc:	e5834f40 	str	r4, [r3, #3904]	@ 0xf40
    3fd0:	e58317b0 	str	r1, [r3, #1968]	@ 0x7b0
    3fd4:	e5831770 	str	r1, [r3, #1904]	@ 0x770
    3fd8:	e5830730 	str	r0, [r3, #1840]	@ 0x730
    3fdc:	e5830f40 	str	r0, [r3, #3904]	@ 0xf40
    3fe0:	e5830730 	str	r0, [r3, #1840]	@ 0x730
    3fe4:	1a000009 	bne	4010 <Xil_DCacheInvalidateRange+0x10c>
    3fe8:	e35c0000 	cmp	ip, #0
    3fec:	0a000002 	beq	3ffc <Xil_DCacheInvalidateRange+0xf8>
    3ff0:	e3c2c01f 	bic	ip, r2, #31
    3ff4:	e37c0020 	cmn	ip, #32
    3ff8:	1a00001d 	bne	4074 <Xil_DCacheInvalidateRange+0x170>
    3ffc:	f57ff04f 	dsb	sy
    4000:	e129f00e 	msr	CPSR_fc, lr
    4004:	e8bd8010 	pop	{r4, pc}
    4008:	e2800020 	add	r0, r0, #32
    400c:	eaffffd6 	b	3f6c <Xil_DCacheInvalidateRange+0x68>
    4010:	e15c0000 	cmp	ip, r0
    4014:	e2810020 	add	r0, r1, #32
    4018:	0affffc6 	beq	3f38 <Xil_DCacheInvalidateRange+0x34>
    401c:	e3c2c01f 	bic	ip, r2, #31
    4020:	e151000c 	cmp	r1, ip
    4024:	0affffc3 	beq	3f38 <Xil_DCacheInvalidateRange+0x34>
    4028:	ea000000 	b	4030 <Xil_DCacheInvalidateRange+0x12c>
    402c:	e3c2c01f 	bic	ip, r2, #31
    4030:	e3a01000 	mov	r1, #0
    4034:	ee401f10 	mcr	15, 2, r1, cr0, cr0, {0}
    4038:	ee07cf3e 	mcr	15, 0, ip, cr7, cr14, {1}
    403c:	f57ff04f 	dsb	sy
    4040:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4044:	e352001f 	cmp	r2, #31
    4048:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    404c:	e3a04003 	mov	r4, #3
    4050:	e5834f40 	str	r4, [r3, #3904]	@ 0xf40
    4054:	82422020 	subhi	r2, r2, #32
    4058:	e583c7b0 	str	ip, [r3, #1968]	@ 0x7b0
    405c:	91a02001 	movls	r2, r1
    4060:	e583c770 	str	ip, [r3, #1904]	@ 0x770
    4064:	e5831730 	str	r1, [r3, #1840]	@ 0x730
    4068:	e5831f40 	str	r1, [r3, #3904]	@ 0xf40
    406c:	e5831730 	str	r1, [r3, #1840]	@ 0x730
    4070:	eaffffb0 	b	3f38 <Xil_DCacheInvalidateRange+0x34>
    4074:	e1a00002 	mov	r0, r2
    4078:	eaffffec 	b	4030 <Xil_DCacheInvalidateRange+0x12c>

0000407c <Xil_DCacheFlushLine>:
    407c:	e10f1000 	mrs	r1, CPSR
    4080:	e38130c0 	orr	r3, r1, #192	@ 0xc0
    4084:	e129f003 	msr	CPSR_fc, r3
    4088:	e3a02000 	mov	r2, #0
    408c:	ee402f10 	mcr	15, 2, r2, cr0, cr0, {0}
    4090:	e3c0301f 	bic	r3, r0, #31
    4094:	ee073f3e 	mcr	15, 0, r3, cr7, cr14, {1}
    4098:	f57ff04f 	dsb	sy
    409c:	e3a03a02 	mov	r3, #8192	@ 0x2000
    40a0:	e3a0c003 	mov	ip, #3
    40a4:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    40a8:	e583cf40 	str	ip, [r3, #3904]	@ 0xf40
    40ac:	e58307b0 	str	r0, [r3, #1968]	@ 0x7b0
    40b0:	e5830770 	str	r0, [r3, #1904]	@ 0x770
    40b4:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    40b8:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    40bc:	e129f001 	msr	CPSR_fc, r1
    40c0:	e12fff1e 	bx	lr

000040c4 <Xil_DCacheFlushRange>:
    40c4:	e10fc000 	mrs	ip, CPSR
    40c8:	e38c30c0 	orr	r3, ip, #192	@ 0xc0
    40cc:	e129f003 	msr	CPSR_fc, r3
    40d0:	e3510000 	cmp	r1, #0
    40d4:	0a000029 	beq	4180 <Xil_DCacheFlushRange+0xbc>
    40d8:	e0901001 	adds	r1, r0, r1
    40dc:	e3c0001f 	bic	r0, r0, #31
    40e0:	2a000028 	bcs	4188 <Xil_DCacheFlushRange+0xc4>
    40e4:	e1510000 	cmp	r1, r0
    40e8:	e1a02001 	mov	r2, r1
    40ec:	9a000035 	bls	41c8 <Xil_DCacheFlushRange+0x104>
    40f0:	ee070f3e 	mcr	15, 0, r0, cr7, cr14, {1}
    40f4:	e3700020 	cmn	r0, #32
    40f8:	0a000038 	beq	41e0 <Xil_DCacheFlushRange+0x11c>
    40fc:	e1a03000 	mov	r3, r0
    4100:	ea000002 	b	4110 <Xil_DCacheFlushRange+0x4c>
    4104:	ee073f3e 	mcr	15, 0, r3, cr7, cr14, {1}
    4108:	e3730021 	cmn	r3, #33	@ 0x21
    410c:	8a000002 	bhi	411c <Xil_DCacheFlushRange+0x58>
    4110:	e2833020 	add	r3, r3, #32
    4114:	e1530002 	cmp	r3, r2
    4118:	3afffff9 	bcc	4104 <Xil_DCacheFlushRange+0x40>
    411c:	f57ff04f 	dsb	sy
    4120:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4124:	e1500002 	cmp	r0, r2
    4128:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    412c:	e3a01003 	mov	r1, #3
    4130:	e5831f40 	str	r1, [r3, #3904]	@ 0xf40
    4134:	2a00000d 	bcs	4170 <Xil_DCacheFlushRange+0xac>
    4138:	e3a01000 	mov	r1, #0
    413c:	e58307f0 	str	r0, [r3, #2032]	@ 0x7f0
    4140:	e5831730 	str	r1, [r3, #1840]	@ 0x730
    4144:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4148:	e3a01000 	mov	r1, #0
    414c:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4150:	ea000003 	b	4164 <Xil_DCacheFlushRange+0xa0>
    4154:	e3700021 	cmn	r0, #33	@ 0x21
    4158:	e58307f0 	str	r0, [r3, #2032]	@ 0x7f0
    415c:	e5831730 	str	r1, [r3, #1840]	@ 0x730
    4160:	8a000002 	bhi	4170 <Xil_DCacheFlushRange+0xac>
    4164:	e2800020 	add	r0, r0, #32
    4168:	e1500002 	cmp	r0, r2
    416c:	3afffff8 	bcc	4154 <Xil_DCacheFlushRange+0x90>
    4170:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4174:	e3a02000 	mov	r2, #0
    4178:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    417c:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    4180:	e129f00c 	msr	CPSR_fc, ip
    4184:	e12fff1e 	bx	lr
    4188:	ee070f3e 	mcr	15, 0, r0, cr7, cr14, {1}
    418c:	e3700020 	cmn	r0, #32
    4190:	13e02000 	mvnne	r2, #0
    4194:	1affffd8 	bne	40fc <Xil_DCacheFlushRange+0x38>
    4198:	f57ff04f 	dsb	sy
    419c:	e3a03a02 	mov	r3, #8192	@ 0x2000
    41a0:	e3a02003 	mov	r2, #3
    41a4:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    41a8:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    41ac:	e3a03a02 	mov	r3, #8192	@ 0x2000
    41b0:	e3e0101f 	mvn	r1, #31
    41b4:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    41b8:	e3a02000 	mov	r2, #0
    41bc:	e58317f0 	str	r1, [r3, #2032]	@ 0x7f0
    41c0:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    41c4:	eaffffe9 	b	4170 <Xil_DCacheFlushRange+0xac>
    41c8:	f57ff04f 	dsb	sy
    41cc:	e3a03a02 	mov	r3, #8192	@ 0x2000
    41d0:	e3a02003 	mov	r2, #3
    41d4:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    41d8:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    41dc:	eaffffe3 	b	4170 <Xil_DCacheFlushRange+0xac>
    41e0:	f57ff04f 	dsb	sy
    41e4:	e3a03a02 	mov	r3, #8192	@ 0x2000
    41e8:	e3710020 	cmn	r1, #32
    41ec:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    41f0:	e3a02003 	mov	r2, #3
    41f4:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    41f8:	8affffeb 	bhi	41ac <Xil_DCacheFlushRange+0xe8>
    41fc:	eaffffdb 	b	4170 <Xil_DCacheFlushRange+0xac>

00004200 <Xil_DCacheStoreLine>:
    4200:	e10f2000 	mrs	r2, CPSR
    4204:	e38230c0 	orr	r3, r2, #192	@ 0xc0
    4208:	e129f003 	msr	CPSR_fc, r3
    420c:	e3a01000 	mov	r1, #0
    4210:	ee401f10 	mcr	15, 2, r1, cr0, cr0, {0}
    4214:	e3c0301f 	bic	r3, r0, #31
    4218:	ee073f3a 	mcr	15, 0, r3, cr7, cr10, {1}
    421c:	f57ff04f 	dsb	sy
    4220:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4224:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4228:	e58307b0 	str	r0, [r3, #1968]	@ 0x7b0
    422c:	e5831730 	str	r1, [r3, #1840]	@ 0x730
    4230:	e129f002 	msr	CPSR_fc, r2
    4234:	e12fff1e 	bx	lr

00004238 <Xil_ICacheDisable>:
    4238:	e3a02a02 	mov	r2, #8192	@ 0x2000
    423c:	e34f28f0 	movt	r2, #63728	@ 0xf8f0
    4240:	e5923100 	ldr	r3, [r2, #256]	@ 0x100
    4244:	e3130001 	tst	r3, #1
    4248:	1a000006 	bne	4268 <Xil_ICacheDisable+0x30>
    424c:	f57ff04f 	dsb	sy
    4250:	e3a03000 	mov	r3, #0
    4254:	ee073f15 	mcr	15, 0, r3, cr7, cr5, {0}
    4258:	ee113f10 	mrc	15, 0, r3, cr1, cr0, {0}
    425c:	e3c33a01 	bic	r3, r3, #4096	@ 0x1000
    4260:	ee013f10 	mcr	15, 0, r3, cr1, cr0, {0}
    4264:	e12fff1e 	bx	lr
    4268:	e3a01003 	mov	r1, #3
    426c:	e30f3fff 	movw	r3, #65535	@ 0xffff
    4270:	e5821f40 	str	r1, [r2, #3904]	@ 0xf40
    4274:	e58237fc 	str	r3, [r2, #2044]	@ 0x7fc
    4278:	e59237fc 	ldr	r3, [r2, #2044]	@ 0x7fc
    427c:	e6ff3073 	uxth	r3, r3
    4280:	e3530000 	cmp	r3, #0
    4284:	1afffffb 	bne	4278 <Xil_ICacheDisable+0x40>
    4288:	e3a03a02 	mov	r3, #8192	@ 0x2000
    428c:	e3a02000 	mov	r2, #0
    4290:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4294:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    4298:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    429c:	f57ff04f 	dsb	sy
    42a0:	e5932100 	ldr	r2, [r3, #256]	@ 0x100
    42a4:	e3c22001 	bic	r2, r2, #1
    42a8:	e5832100 	str	r2, [r3, #256]	@ 0x100
    42ac:	f57ff04f 	dsb	sy
    42b0:	eaffffe5 	b	424c <Xil_ICacheDisable+0x14>

000042b4 <Xil_ICacheInvalidateLine>:
    42b4:	e10f3000 	mrs	r3, CPSR
    42b8:	e38320c0 	orr	r2, r3, #192	@ 0xc0
    42bc:	e129f002 	msr	CPSR_fc, r2
    42c0:	e3a02a02 	mov	r2, #8192	@ 0x2000
    42c4:	e34f28f0 	movt	r2, #63728	@ 0xf8f0
    42c8:	e5820770 	str	r0, [r2, #1904]	@ 0x770
    42cc:	f57ff04f 	dsb	sy
    42d0:	e3a02001 	mov	r2, #1
    42d4:	ee402f10 	mcr	15, 2, r2, cr0, cr0, {0}
    42d8:	e3c0001f 	bic	r0, r0, #31
    42dc:	ee070f35 	mcr	15, 0, r0, cr7, cr5, {1}
    42e0:	f57ff04f 	dsb	sy
    42e4:	e129f003 	msr	CPSR_fc, r3
    42e8:	e12fff1e 	bx	lr

000042ec <Xil_ICacheInvalidateRange>:
    42ec:	e10fc000 	mrs	ip, CPSR
    42f0:	e38c30c0 	orr	r3, ip, #192	@ 0xc0
    42f4:	e129f003 	msr	CPSR_fc, r3
    42f8:	e3510000 	cmp	r1, #0
    42fc:	0a000016 	beq	435c <Xil_ICacheInvalidateRange+0x70>
    4300:	e0901001 	adds	r1, r0, r1
    4304:	e3c0001f 	bic	r0, r0, #31
    4308:	2a000015 	bcs	4364 <Xil_ICacheInvalidateRange+0x78>
    430c:	e1500001 	cmp	r0, r1
    4310:	2a000010 	bcs	4358 <Xil_ICacheInvalidateRange+0x6c>
    4314:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4318:	e3a02000 	mov	r2, #0
    431c:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4320:	e5830770 	str	r0, [r3, #1904]	@ 0x770
    4324:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    4328:	ee070f35 	mcr	15, 0, r0, cr7, cr5, {1}
    432c:	e3700020 	cmn	r0, #32
    4330:	1a000005 	bne	434c <Xil_ICacheInvalidateRange+0x60>
    4334:	ea000007 	b	4358 <Xil_ICacheInvalidateRange+0x6c>
    4338:	e5830770 	str	r0, [r3, #1904]	@ 0x770
    433c:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    4340:	ee070f35 	mcr	15, 0, r0, cr7, cr5, {1}
    4344:	e3700021 	cmn	r0, #33	@ 0x21
    4348:	8a000002 	bhi	4358 <Xil_ICacheInvalidateRange+0x6c>
    434c:	e2800020 	add	r0, r0, #32
    4350:	e1500001 	cmp	r0, r1
    4354:	3afffff7 	bcc	4338 <Xil_ICacheInvalidateRange+0x4c>
    4358:	f57ff04f 	dsb	sy
    435c:	e129f00c 	msr	CPSR_fc, ip
    4360:	e12fff1e 	bx	lr
    4364:	e3e01000 	mvn	r1, #0
    4368:	eaffffe9 	b	4314 <Xil_ICacheInvalidateRange+0x28>

0000436c <Xil_L1DCacheInvalidate>:
    436c:	e92d4070 	push	{r4, r5, r6, lr}
    4370:	e10f5000 	mrs	r5, CPSR
    4374:	e38530c0 	orr	r3, r5, #192	@ 0xc0
    4378:	e129f003 	msr	CPSR_fc, r3
    437c:	ee113f10 	mrc	15, 0, r3, cr1, cr0, {0}
    4380:	e3130004 	tst	r3, #4
    4384:	1a00001d 	bne	4400 <Xil_L1DCacheInvalidate+0x94>
    4388:	ee303f10 	mrc	15, 1, r3, cr0, cr0, {0}
    438c:	e7e806d3 	ubfx	r0, r3, #13, #9
    4390:	e7e641d3 	ubfx	r4, r3, #3, #7
    4394:	e2800001 	add	r0, r0, #1
    4398:	e2033007 	and	r3, r3, #7
    439c:	e2836004 	add	r6, r3, #4
    43a0:	e1a00380 	lsl	r0, r0, #7
    43a4:	e2841001 	add	r1, r4, #1
    43a8:	fa000500 	blx	57b0 <__udivsi3>
    43ac:	e1b0c630 	lsrs	ip, r0, r6
    43b0:	e3a0e001 	mov	lr, #1
    43b4:	e1a0e61e 	lsl	lr, lr, r6
    43b8:	0a00000d 	beq	43f4 <Xil_L1DCacheInvalidate+0x88>
    43bc:	e3a06000 	mov	r6, #0
    43c0:	e1a00006 	mov	r0, r6
    43c4:	e3a03000 	mov	r3, #0
    43c8:	e1a02003 	mov	r2, r3
    43cc:	e1801002 	orr	r1, r0, r2
    43d0:	ee071f56 	mcr	15, 0, r1, cr7, cr6, {2}
    43d4:	e2833001 	add	r3, r3, #1
    43d8:	e082200e 	add	r2, r2, lr
    43dc:	e15c0003 	cmp	ip, r3
    43e0:	1afffff9 	bne	43cc <Xil_L1DCacheInvalidate+0x60>
    43e4:	e1560004 	cmp	r6, r4
    43e8:	e2866001 	add	r6, r6, #1
    43ec:	11a00f06 	lslne	r0, r6, #30
    43f0:	1afffff3 	bne	43c4 <Xil_L1DCacheInvalidate+0x58>
    43f4:	f57ff04f 	dsb	sy
    43f8:	e129f005 	msr	CPSR_fc, r5
    43fc:	e8bd8070 	pop	{r4, r5, r6, pc}
    4400:	e30d1400 	movw	r1, #54272	@ 0xd400
    4404:	e3000000 	movw	r0, #0
    4408:	e34f0fff 	movt	r0, #65535	@ 0xffff
    440c:	e34f1fff 	movt	r1, #65535	@ 0xffff
    4410:	e0411000 	sub	r1, r1, r0
    4414:	ebffff2a 	bl	40c4 <Xil_DCacheFlushRange>
    4418:	eaffffda 	b	4388 <Xil_L1DCacheInvalidate+0x1c>

0000441c <Xil_L1DCacheEnable>:
    441c:	e92d4010 	push	{r4, lr}
    4420:	ee114f10 	mrc	15, 0, r4, cr1, cr0, {0}
    4424:	e3140004 	tst	r4, #4
    4428:	18bd8010 	popne	{r4, pc}
    442c:	e3844004 	orr	r4, r4, #4
    4430:	ebffffcd 	bl	436c <Xil_L1DCacheInvalidate>
    4434:	ee014f10 	mcr	15, 0, r4, cr1, cr0, {0}
    4438:	e8bd8010 	pop	{r4, pc}

0000443c <Xil_L1DCacheInvalidateLine>:
    443c:	e3a03000 	mov	r3, #0
    4440:	ee403f10 	mcr	15, 2, r3, cr0, cr0, {0}
    4444:	e3c0001f 	bic	r0, r0, #31
    4448:	ee070f36 	mcr	15, 0, r0, cr7, cr6, {1}
    444c:	f57ff04f 	dsb	sy
    4450:	e12fff1e 	bx	lr

00004454 <Xil_L1DCacheInvalidateRange>:
    4454:	e10f3000 	mrs	r3, CPSR
    4458:	e38320c0 	orr	r2, r3, #192	@ 0xc0
    445c:	e129f002 	msr	CPSR_fc, r2
    4460:	e3510000 	cmp	r1, #0
    4464:	0a00000f 	beq	44a8 <Xil_L1DCacheInvalidateRange+0x54>
    4468:	e0901001 	adds	r1, r0, r1
    446c:	e3c0001f 	bic	r0, r0, #31
    4470:	2a00000e 	bcs	44b0 <Xil_L1DCacheInvalidateRange+0x5c>
    4474:	e1500001 	cmp	r0, r1
    4478:	2a000009 	bcs	44a4 <Xil_L1DCacheInvalidateRange+0x50>
    447c:	ee070f36 	mcr	15, 0, r0, cr7, cr6, {1}
    4480:	e3700020 	cmn	r0, #32
    4484:	1a000003 	bne	4498 <Xil_L1DCacheInvalidateRange+0x44>
    4488:	ea000005 	b	44a4 <Xil_L1DCacheInvalidateRange+0x50>
    448c:	ee070f36 	mcr	15, 0, r0, cr7, cr6, {1}
    4490:	e3700021 	cmn	r0, #33	@ 0x21
    4494:	8a000002 	bhi	44a4 <Xil_L1DCacheInvalidateRange+0x50>
    4498:	e2800020 	add	r0, r0, #32
    449c:	e1500001 	cmp	r0, r1
    44a0:	3afffff9 	bcc	448c <Xil_L1DCacheInvalidateRange+0x38>
    44a4:	f57ff04f 	dsb	sy
    44a8:	e129f003 	msr	CPSR_fc, r3
    44ac:	e12fff1e 	bx	lr
    44b0:	e3e01000 	mvn	r1, #0
    44b4:	eafffff0 	b	447c <Xil_L1DCacheInvalidateRange+0x28>

000044b8 <Xil_L1DCacheFlush>:
    44b8:	e92d4070 	push	{r4, r5, r6, lr}
    44bc:	e10f5000 	mrs	r5, CPSR
    44c0:	e38530c0 	orr	r3, r5, #192	@ 0xc0
    44c4:	e129f003 	msr	CPSR_fc, r3
    44c8:	ee303f10 	mrc	15, 1, r3, cr0, cr0, {0}
    44cc:	e7e806d3 	ubfx	r0, r3, #13, #9
    44d0:	e7e641d3 	ubfx	r4, r3, #3, #7
    44d4:	e2800001 	add	r0, r0, #1
    44d8:	e2033007 	and	r3, r3, #7
    44dc:	e2836004 	add	r6, r3, #4
    44e0:	e1a00380 	lsl	r0, r0, #7
    44e4:	e2841001 	add	r1, r4, #1
    44e8:	fa0004b0 	blx	57b0 <__udivsi3>
    44ec:	e1b0c630 	lsrs	ip, r0, r6
    44f0:	e3a0e001 	mov	lr, #1
    44f4:	e1a0e61e 	lsl	lr, lr, r6
    44f8:	0a00000d 	beq	4534 <Xil_L1DCacheFlush+0x7c>
    44fc:	e3a06000 	mov	r6, #0
    4500:	e1a00006 	mov	r0, r6
    4504:	e3a03000 	mov	r3, #0
    4508:	e1a02003 	mov	r2, r3
    450c:	e1801002 	orr	r1, r0, r2
    4510:	ee071f5e 	mcr	15, 0, r1, cr7, cr14, {2}
    4514:	e2833001 	add	r3, r3, #1
    4518:	e082200e 	add	r2, r2, lr
    451c:	e15c0003 	cmp	ip, r3
    4520:	1afffff9 	bne	450c <Xil_L1DCacheFlush+0x54>
    4524:	e1560004 	cmp	r6, r4
    4528:	e2866001 	add	r6, r6, #1
    452c:	11a00f06 	lslne	r0, r6, #30
    4530:	1afffff3 	bne	4504 <Xil_L1DCacheFlush+0x4c>
    4534:	f57ff04f 	dsb	sy
    4538:	e129f005 	msr	CPSR_fc, r5
    453c:	e8bd8070 	pop	{r4, r5, r6, pc}

00004540 <Xil_L1DCacheDisable>:
    4540:	e92d4010 	push	{r4, lr}
    4544:	ebffffdb 	bl	44b8 <Xil_L1DCacheFlush>
    4548:	ee113f10 	mrc	15, 0, r3, cr1, cr0, {0}
    454c:	e3c33004 	bic	r3, r3, #4
    4550:	ee013f10 	mcr	15, 0, r3, cr1, cr0, {0}
    4554:	e8bd8010 	pop	{r4, pc}

00004558 <Xil_DCacheFlush>:
    4558:	e92d4010 	push	{r4, lr}
    455c:	e10f4000 	mrs	r4, CPSR
    4560:	e38430c0 	orr	r3, r4, #192	@ 0xc0
    4564:	e129f003 	msr	CPSR_fc, r3
    4568:	ebffffd2 	bl	44b8 <Xil_L1DCacheFlush>
    456c:	e3a02a02 	mov	r2, #8192	@ 0x2000
    4570:	e3a01003 	mov	r1, #3
    4574:	e34f28f0 	movt	r2, #63728	@ 0xf8f0
    4578:	e30f3fff 	movw	r3, #65535	@ 0xffff
    457c:	e5821f40 	str	r1, [r2, #3904]	@ 0xf40
    4580:	e58237fc 	str	r3, [r2, #2044]	@ 0x7fc
    4584:	e59237fc 	ldr	r3, [r2, #2044]	@ 0x7fc
    4588:	e6ff3073 	uxth	r3, r3
    458c:	e3530000 	cmp	r3, #0
    4590:	1afffffb 	bne	4584 <Xil_DCacheFlush+0x2c>
    4594:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4598:	e3a02000 	mov	r2, #0
    459c:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    45a0:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    45a4:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    45a8:	f57ff04f 	dsb	sy
    45ac:	e129f004 	msr	CPSR_fc, r4
    45b0:	e8bd8010 	pop	{r4, pc}

000045b4 <Xil_DCacheDisable>:
    45b4:	e3a02a02 	mov	r2, #8192	@ 0x2000
    45b8:	e92d4010 	push	{r4, lr}
    45bc:	e34f28f0 	movt	r2, #63728	@ 0xf8f0
    45c0:	e5923100 	ldr	r3, [r2, #256]	@ 0x100
    45c4:	e3130001 	tst	r3, #1
    45c8:	1a000004 	bne	45e0 <Xil_DCacheDisable+0x2c>
    45cc:	ebffffb9 	bl	44b8 <Xil_L1DCacheFlush>
    45d0:	ee113f10 	mrc	15, 0, r3, cr1, cr0, {0}
    45d4:	e3c33004 	bic	r3, r3, #4
    45d8:	ee013f10 	mcr	15, 0, r3, cr1, cr0, {0}
    45dc:	e8bd8010 	pop	{r4, pc}
    45e0:	e3a01003 	mov	r1, #3
    45e4:	e30f3fff 	movw	r3, #65535	@ 0xffff
    45e8:	e5821f40 	str	r1, [r2, #3904]	@ 0xf40
    45ec:	e58237fc 	str	r3, [r2, #2044]	@ 0x7fc
    45f0:	e59237fc 	ldr	r3, [r2, #2044]	@ 0x7fc
    45f4:	e6ff3073 	uxth	r3, r3
    45f8:	e3530000 	cmp	r3, #0
    45fc:	1afffffb 	bne	45f0 <Xil_DCacheDisable+0x3c>
    4600:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4604:	e3a02000 	mov	r2, #0
    4608:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    460c:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    4610:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    4614:	f57ff04f 	dsb	sy
    4618:	e5932100 	ldr	r2, [r3, #256]	@ 0x100
    461c:	e3c22001 	bic	r2, r2, #1
    4620:	e5832100 	str	r2, [r3, #256]	@ 0x100
    4624:	f57ff04f 	dsb	sy
    4628:	eaffffe7 	b	45cc <Xil_DCacheDisable+0x18>

0000462c <Xil_L1DCacheFlushLine>:
    462c:	e3a03000 	mov	r3, #0
    4630:	ee403f10 	mcr	15, 2, r3, cr0, cr0, {0}
    4634:	e3c0001f 	bic	r0, r0, #31
    4638:	ee070f3e 	mcr	15, 0, r0, cr7, cr14, {1}
    463c:	f57ff04f 	dsb	sy
    4640:	e12fff1e 	bx	lr

00004644 <Xil_L1DCacheFlushRange>:
    4644:	e10f3000 	mrs	r3, CPSR
    4648:	e38320c0 	orr	r2, r3, #192	@ 0xc0
    464c:	e129f002 	msr	CPSR_fc, r2
    4650:	e3510000 	cmp	r1, #0
    4654:	0a00000f 	beq	4698 <Xil_L1DCacheFlushRange+0x54>
    4658:	e0901001 	adds	r1, r0, r1
    465c:	e3c0001f 	bic	r0, r0, #31
    4660:	2a00000e 	bcs	46a0 <Xil_L1DCacheFlushRange+0x5c>
    4664:	e1500001 	cmp	r0, r1
    4668:	2a000009 	bcs	4694 <Xil_L1DCacheFlushRange+0x50>
    466c:	ee070f3e 	mcr	15, 0, r0, cr7, cr14, {1}
    4670:	e3700020 	cmn	r0, #32
    4674:	1a000003 	bne	4688 <Xil_L1DCacheFlushRange+0x44>
    4678:	ea000005 	b	4694 <Xil_L1DCacheFlushRange+0x50>
    467c:	ee070f3e 	mcr	15, 0, r0, cr7, cr14, {1}
    4680:	e3700021 	cmn	r0, #33	@ 0x21
    4684:	8a000002 	bhi	4694 <Xil_L1DCacheFlushRange+0x50>
    4688:	e2800020 	add	r0, r0, #32
    468c:	e1500001 	cmp	r0, r1
    4690:	3afffff9 	bcc	467c <Xil_L1DCacheFlushRange+0x38>
    4694:	f57ff04f 	dsb	sy
    4698:	e129f003 	msr	CPSR_fc, r3
    469c:	e12fff1e 	bx	lr
    46a0:	e3e01000 	mvn	r1, #0
    46a4:	eafffff0 	b	466c <Xil_L1DCacheFlushRange+0x28>

000046a8 <Xil_L1DCacheStoreLine>:
    46a8:	e3a03000 	mov	r3, #0
    46ac:	ee403f10 	mcr	15, 2, r3, cr0, cr0, {0}
    46b0:	e3c0001f 	bic	r0, r0, #31
    46b4:	ee070f3a 	mcr	15, 0, r0, cr7, cr10, {1}
    46b8:	f57ff04f 	dsb	sy
    46bc:	e12fff1e 	bx	lr

000046c0 <Xil_L1ICacheEnable>:
    46c0:	ee113f10 	mrc	15, 0, r3, cr1, cr0, {0}
    46c4:	e2132a01 	ands	r2, r3, #4096	@ 0x1000
    46c8:	112fff1e 	bxne	lr
    46cc:	ee072f15 	mcr	15, 0, r2, cr7, cr5, {0}
    46d0:	e3833a01 	orr	r3, r3, #4096	@ 0x1000
    46d4:	ee013f10 	mcr	15, 0, r3, cr1, cr0, {0}
    46d8:	e12fff1e 	bx	lr

000046dc <Xil_L1ICacheDisable>:
    46dc:	f57ff04f 	dsb	sy
    46e0:	e3a03000 	mov	r3, #0
    46e4:	ee073f15 	mcr	15, 0, r3, cr7, cr5, {0}
    46e8:	ee113f10 	mrc	15, 0, r3, cr1, cr0, {0}
    46ec:	e3c33a01 	bic	r3, r3, #4096	@ 0x1000
    46f0:	ee013f10 	mcr	15, 0, r3, cr1, cr0, {0}
    46f4:	e12fff1e 	bx	lr

000046f8 <Xil_L1ICacheInvalidate>:
    46f8:	e3a03001 	mov	r3, #1
    46fc:	ee403f10 	mcr	15, 2, r3, cr0, cr0, {0}
    4700:	e3a03000 	mov	r3, #0
    4704:	ee073f15 	mcr	15, 0, r3, cr7, cr5, {0}
    4708:	f57ff04f 	dsb	sy
    470c:	e12fff1e 	bx	lr

00004710 <Xil_L1ICacheInvalidateLine>:
    4710:	e3a03001 	mov	r3, #1
    4714:	ee403f10 	mcr	15, 2, r3, cr0, cr0, {0}
    4718:	e3c0001f 	bic	r0, r0, #31
    471c:	ee070f35 	mcr	15, 0, r0, cr7, cr5, {1}
    4720:	f57ff04f 	dsb	sy
    4724:	e12fff1e 	bx	lr

00004728 <Xil_L1ICacheInvalidateRange>:
    4728:	e10f3000 	mrs	r3, CPSR
    472c:	e38320c0 	orr	r2, r3, #192	@ 0xc0
    4730:	e129f002 	msr	CPSR_fc, r2
    4734:	e3510000 	cmp	r1, #0
    4738:	0a00000f 	beq	477c <Xil_L1ICacheInvalidateRange+0x54>
    473c:	e0901001 	adds	r1, r0, r1
    4740:	e3c0001f 	bic	r0, r0, #31
    4744:	2a00000e 	bcs	4784 <Xil_L1ICacheInvalidateRange+0x5c>
    4748:	e1500001 	cmp	r0, r1
    474c:	2a000009 	bcs	4778 <Xil_L1ICacheInvalidateRange+0x50>
    4750:	ee070f35 	mcr	15, 0, r0, cr7, cr5, {1}
    4754:	e3700020 	cmn	r0, #32
    4758:	1a000003 	bne	476c <Xil_L1ICacheInvalidateRange+0x44>
    475c:	ea000005 	b	4778 <Xil_L1ICacheInvalidateRange+0x50>
    4760:	ee070f35 	mcr	15, 0, r0, cr7, cr5, {1}
    4764:	e3700021 	cmn	r0, #33	@ 0x21
    4768:	8a000002 	bhi	4778 <Xil_L1ICacheInvalidateRange+0x50>
    476c:	e2800020 	add	r0, r0, #32
    4770:	e1500001 	cmp	r0, r1
    4774:	3afffff9 	bcc	4760 <Xil_L1ICacheInvalidateRange+0x38>
    4778:	f57ff04f 	dsb	sy
    477c:	e129f003 	msr	CPSR_fc, r3
    4780:	e12fff1e 	bx	lr
    4784:	e3e01000 	mvn	r1, #0
    4788:	eafffff0 	b	4750 <Xil_L1ICacheInvalidateRange+0x28>

0000478c <Xil_L2CacheDisable>:
    478c:	e3a02a02 	mov	r2, #8192	@ 0x2000
    4790:	e34f28f0 	movt	r2, #63728	@ 0xf8f0
    4794:	e5923100 	ldr	r3, [r2, #256]	@ 0x100
    4798:	e3130001 	tst	r3, #1
    479c:	012fff1e 	bxeq	lr
    47a0:	e3a01003 	mov	r1, #3
    47a4:	e30f3fff 	movw	r3, #65535	@ 0xffff
    47a8:	e5821f40 	str	r1, [r2, #3904]	@ 0xf40
    47ac:	e58237fc 	str	r3, [r2, #2044]	@ 0x7fc
    47b0:	e59237fc 	ldr	r3, [r2, #2044]	@ 0x7fc
    47b4:	e6ff3073 	uxth	r3, r3
    47b8:	e3530000 	cmp	r3, #0
    47bc:	1afffffb 	bne	47b0 <Xil_L2CacheDisable+0x24>
    47c0:	e3a03a02 	mov	r3, #8192	@ 0x2000
    47c4:	e3a02000 	mov	r2, #0
    47c8:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    47cc:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    47d0:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    47d4:	f57ff04f 	dsb	sy
    47d8:	e5932100 	ldr	r2, [r3, #256]	@ 0x100
    47dc:	e3c22001 	bic	r2, r2, #1
    47e0:	e5832100 	str	r2, [r3, #256]	@ 0x100
    47e4:	f57ff04f 	dsb	sy
    47e8:	e12fff1e 	bx	lr

000047ec <Xil_L2CacheInvalidate>:
    47ec:	e3a03a02 	mov	r3, #8192	@ 0x2000
    47f0:	e92d4010 	push	{r4, lr}
    47f4:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    47f8:	e5933100 	ldr	r3, [r3, #256]	@ 0x100
    47fc:	e3130001 	tst	r3, #1
    4800:	1a00000d 	bne	483c <Xil_L2CacheInvalidate+0x50>
    4804:	e3a02a02 	mov	r2, #8192	@ 0x2000
    4808:	e30f3fff 	movw	r3, #65535	@ 0xffff
    480c:	e34f28f0 	movt	r2, #63728	@ 0xf8f0
    4810:	e582377c 	str	r3, [r2, #1916]	@ 0x77c
    4814:	e592377c 	ldr	r3, [r2, #1916]	@ 0x77c
    4818:	e6ff3073 	uxth	r3, r3
    481c:	e3530000 	cmp	r3, #0
    4820:	1afffffb 	bne	4814 <Xil_L2CacheInvalidate+0x28>
    4824:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4828:	e3a02000 	mov	r2, #0
    482c:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4830:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    4834:	f57ff04f 	dsb	sy
    4838:	e8bd8010 	pop	{r4, pc}
    483c:	e30d1400 	movw	r1, #54272	@ 0xd400
    4840:	e3000000 	movw	r0, #0
    4844:	e34f0fff 	movt	r0, #65535	@ 0xffff
    4848:	e34f1fff 	movt	r1, #65535	@ 0xffff
    484c:	e0411000 	sub	r1, r1, r0
    4850:	ebfffe1b 	bl	40c4 <Xil_DCacheFlushRange>
    4854:	eaffffea 	b	4804 <Xil_L2CacheInvalidate+0x18>

00004858 <Xil_DCacheInvalidate>:
    4858:	e92d4010 	push	{r4, lr}
    485c:	e10f4000 	mrs	r4, CPSR
    4860:	e38430c0 	orr	r3, r4, #192	@ 0xc0
    4864:	e129f003 	msr	CPSR_fc, r3
    4868:	ebffffdf 	bl	47ec <Xil_L2CacheInvalidate>
    486c:	ebfffebe 	bl	436c <Xil_L1DCacheInvalidate>
    4870:	e129f004 	msr	CPSR_fc, r4
    4874:	e8bd8010 	pop	{r4, pc}

00004878 <Xil_ICacheInvalidate>:
    4878:	e92d4010 	push	{r4, lr}
    487c:	e10f4000 	mrs	r4, CPSR
    4880:	e38430c0 	orr	r3, r4, #192	@ 0xc0
    4884:	e129f003 	msr	CPSR_fc, r3
    4888:	ebffffd7 	bl	47ec <Xil_L2CacheInvalidate>
    488c:	e3a03001 	mov	r3, #1
    4890:	ee403f10 	mcr	15, 2, r3, cr0, cr0, {0}
    4894:	e3a03000 	mov	r3, #0
    4898:	ee073f15 	mcr	15, 0, r3, cr7, cr5, {0}
    489c:	f57ff04f 	dsb	sy
    48a0:	e129f004 	msr	CPSR_fc, r4
    48a4:	e8bd8010 	pop	{r4, pc}

000048a8 <Xil_L2CacheEnable>:
    48a8:	e92d4070 	push	{r4, r5, r6, lr}
    48ac:	e3a04a02 	mov	r4, #8192	@ 0x2000
    48b0:	e34f48f0 	movt	r4, #63728	@ 0xf8f0
    48b4:	e5943100 	ldr	r3, [r4, #256]	@ 0x100
    48b8:	e2135001 	ands	r5, r3, #1
    48bc:	18bd8070 	popne	{r4, r5, r6, pc}
    48c0:	e5943104 	ldr	r3, [r4, #260]	@ 0x104
    48c4:	e3001111 	movw	r1, #273	@ 0x111
    48c8:	e3002121 	movw	r2, #289	@ 0x121
    48cc:	e3c3380e 	bic	r3, r3, #917504	@ 0xe0000
    48d0:	e3833472 	orr	r3, r3, #1912602624	@ 0x72000000
    48d4:	e3833836 	orr	r3, r3, #3538944	@ 0x360000
    48d8:	e5843104 	str	r3, [r4, #260]	@ 0x104
    48dc:	e5841108 	str	r1, [r4, #264]	@ 0x108
    48e0:	e584210c 	str	r2, [r4, #268]	@ 0x10c
    48e4:	e594321c 	ldr	r3, [r4, #540]	@ 0x21c
    48e8:	e5843220 	str	r3, [r4, #544]	@ 0x220
    48ec:	ebffffbe 	bl	47ec <Xil_L2CacheInvalidate>
    48f0:	e5943100 	ldr	r3, [r4, #256]	@ 0x100
    48f4:	e3833001 	orr	r3, r3, #1
    48f8:	e5843100 	str	r3, [r4, #256]	@ 0x100
    48fc:	e5845730 	str	r5, [r4, #1840]	@ 0x730
    4900:	f57ff04f 	dsb	sy
    4904:	e8bd8070 	pop	{r4, r5, r6, pc}

00004908 <Xil_ICacheEnable>:
    4908:	e92d4070 	push	{r4, r5, r6, lr}
    490c:	ee113f10 	mrc	15, 0, r3, cr1, cr0, {0}
    4910:	e2132a01 	ands	r2, r3, #4096	@ 0x1000
    4914:	1a000002 	bne	4924 <Xil_ICacheEnable+0x1c>
    4918:	ee072f15 	mcr	15, 0, r2, cr7, cr5, {0}
    491c:	e3833a01 	orr	r3, r3, #4096	@ 0x1000
    4920:	ee013f10 	mcr	15, 0, r3, cr1, cr0, {0}
    4924:	e3a04a02 	mov	r4, #8192	@ 0x2000
    4928:	e34f48f0 	movt	r4, #63728	@ 0xf8f0
    492c:	e5943100 	ldr	r3, [r4, #256]	@ 0x100
    4930:	e2135001 	ands	r5, r3, #1
    4934:	18bd8070 	popne	{r4, r5, r6, pc}
    4938:	e5943104 	ldr	r3, [r4, #260]	@ 0x104
    493c:	e3001111 	movw	r1, #273	@ 0x111
    4940:	e3002121 	movw	r2, #289	@ 0x121
    4944:	e3c3380e 	bic	r3, r3, #917504	@ 0xe0000
    4948:	e3833472 	orr	r3, r3, #1912602624	@ 0x72000000
    494c:	e3833836 	orr	r3, r3, #3538944	@ 0x360000
    4950:	e5843104 	str	r3, [r4, #260]	@ 0x104
    4954:	e5841108 	str	r1, [r4, #264]	@ 0x108
    4958:	e584210c 	str	r2, [r4, #268]	@ 0x10c
    495c:	e594321c 	ldr	r3, [r4, #540]	@ 0x21c
    4960:	e5843220 	str	r3, [r4, #544]	@ 0x220
    4964:	ebffffa0 	bl	47ec <Xil_L2CacheInvalidate>
    4968:	e5943100 	ldr	r3, [r4, #256]	@ 0x100
    496c:	e3833001 	orr	r3, r3, #1
    4970:	e5843100 	str	r3, [r4, #256]	@ 0x100
    4974:	e5845730 	str	r5, [r4, #1840]	@ 0x730
    4978:	f57ff04f 	dsb	sy
    497c:	e8bd8070 	pop	{r4, r5, r6, pc}

00004980 <Xil_DCacheEnable>:
    4980:	e92d4070 	push	{r4, r5, r6, lr}
    4984:	ee114f10 	mrc	15, 0, r4, cr1, cr0, {0}
    4988:	e3140004 	tst	r4, #4
    498c:	1a000002 	bne	499c <Xil_DCacheEnable+0x1c>
    4990:	ebfffe75 	bl	436c <Xil_L1DCacheInvalidate>
    4994:	e3844004 	orr	r4, r4, #4
    4998:	ee014f10 	mcr	15, 0, r4, cr1, cr0, {0}
    499c:	e3a04a02 	mov	r4, #8192	@ 0x2000
    49a0:	e34f48f0 	movt	r4, #63728	@ 0xf8f0
    49a4:	e5943100 	ldr	r3, [r4, #256]	@ 0x100
    49a8:	e2135001 	ands	r5, r3, #1
    49ac:	18bd8070 	popne	{r4, r5, r6, pc}
    49b0:	e5943104 	ldr	r3, [r4, #260]	@ 0x104
    49b4:	e3001111 	movw	r1, #273	@ 0x111
    49b8:	e3002121 	movw	r2, #289	@ 0x121
    49bc:	e3c3380e 	bic	r3, r3, #917504	@ 0xe0000
    49c0:	e3833472 	orr	r3, r3, #1912602624	@ 0x72000000
    49c4:	e3833836 	orr	r3, r3, #3538944	@ 0x360000
    49c8:	e5843104 	str	r3, [r4, #260]	@ 0x104
    49cc:	e5841108 	str	r1, [r4, #264]	@ 0x108
    49d0:	e584210c 	str	r2, [r4, #268]	@ 0x10c
    49d4:	e594321c 	ldr	r3, [r4, #540]	@ 0x21c
    49d8:	e5843220 	str	r3, [r4, #544]	@ 0x220
    49dc:	ebffff82 	bl	47ec <Xil_L2CacheInvalidate>
    49e0:	e5943100 	ldr	r3, [r4, #256]	@ 0x100
    49e4:	e3833001 	orr	r3, r3, #1
    49e8:	e5843100 	str	r3, [r4, #256]	@ 0x100
    49ec:	e5845730 	str	r5, [r4, #1840]	@ 0x730
    49f0:	f57ff04f 	dsb	sy
    49f4:	e8bd8070 	pop	{r4, r5, r6, pc}

000049f8 <Xil_L2CacheInvalidateLine>:
    49f8:	e3a03a02 	mov	r3, #8192	@ 0x2000
    49fc:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4a00:	e5830770 	str	r0, [r3, #1904]	@ 0x770
    4a04:	f57ff04f 	dsb	sy
    4a08:	e12fff1e 	bx	lr

00004a0c <Xil_L2CacheInvalidateRange>:
    4a0c:	e10fc000 	mrs	ip, CPSR
    4a10:	e38c30c0 	orr	r3, ip, #192	@ 0xc0
    4a14:	e129f003 	msr	CPSR_fc, r3
    4a18:	e3510000 	cmp	r1, #0
    4a1c:	0a00001b 	beq	4a90 <Xil_L2CacheInvalidateRange+0x84>
    4a20:	e0901001 	adds	r1, r0, r1
    4a24:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4a28:	e3c0001f 	bic	r0, r0, #31
    4a2c:	2a00001a 	bcs	4a9c <Xil_L2CacheInvalidateRange+0x90>
    4a30:	e1500001 	cmp	r0, r1
    4a34:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4a38:	e3a02003 	mov	r2, #3
    4a3c:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    4a40:	2a00000e 	bcs	4a80 <Xil_L2CacheInvalidateRange+0x74>
    4a44:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4a48:	e3700020 	cmn	r0, #32
    4a4c:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4a50:	e3a02000 	mov	r2, #0
    4a54:	e5830770 	str	r0, [r3, #1904]	@ 0x770
    4a58:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    4a5c:	1a000004 	bne	4a74 <Xil_L2CacheInvalidateRange+0x68>
    4a60:	ea000006 	b	4a80 <Xil_L2CacheInvalidateRange+0x74>
    4a64:	e3700021 	cmn	r0, #33	@ 0x21
    4a68:	e5830770 	str	r0, [r3, #1904]	@ 0x770
    4a6c:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    4a70:	8a000002 	bhi	4a80 <Xil_L2CacheInvalidateRange+0x74>
    4a74:	e2800020 	add	r0, r0, #32
    4a78:	e1500001 	cmp	r0, r1
    4a7c:	3afffff8 	bcc	4a64 <Xil_L2CacheInvalidateRange+0x58>
    4a80:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4a84:	e3a02000 	mov	r2, #0
    4a88:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4a8c:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    4a90:	f57ff04f 	dsb	sy
    4a94:	e129f00c 	msr	CPSR_fc, ip
    4a98:	e12fff1e 	bx	lr
    4a9c:	e3a02003 	mov	r2, #3
    4aa0:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4aa4:	e3e01000 	mvn	r1, #0
    4aa8:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    4aac:	eaffffe4 	b	4a44 <Xil_L2CacheInvalidateRange+0x38>

00004ab0 <Xil_L2CacheFlush>:
    4ab0:	e3a02a02 	mov	r2, #8192	@ 0x2000
    4ab4:	e3a01003 	mov	r1, #3
    4ab8:	e34f28f0 	movt	r2, #63728	@ 0xf8f0
    4abc:	e30f3fff 	movw	r3, #65535	@ 0xffff
    4ac0:	e5821f40 	str	r1, [r2, #3904]	@ 0xf40
    4ac4:	e58237fc 	str	r3, [r2, #2044]	@ 0x7fc
    4ac8:	e59237fc 	ldr	r3, [r2, #2044]	@ 0x7fc
    4acc:	e6ff3073 	uxth	r3, r3
    4ad0:	e3530000 	cmp	r3, #0
    4ad4:	1afffffb 	bne	4ac8 <Xil_L2CacheFlush+0x18>
    4ad8:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4adc:	e3a02000 	mov	r2, #0
    4ae0:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4ae4:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    4ae8:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    4aec:	f57ff04f 	dsb	sy
    4af0:	e12fff1e 	bx	lr

00004af4 <Xil_L2CacheFlushLine>:
    4af4:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4af8:	e3a02000 	mov	r2, #0
    4afc:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4b00:	e58307b0 	str	r0, [r3, #1968]	@ 0x7b0
    4b04:	e5830770 	str	r0, [r3, #1904]	@ 0x770
    4b08:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    4b0c:	e12fff1e 	bx	lr

00004b10 <Xil_L2CacheFlushRange>:
    4b10:	e10fc000 	mrs	ip, CPSR
    4b14:	e38c30c0 	orr	r3, ip, #192	@ 0xc0
    4b18:	e129f003 	msr	CPSR_fc, r3
    4b1c:	e3510000 	cmp	r1, #0
    4b20:	0a00001b 	beq	4b94 <Xil_L2CacheFlushRange+0x84>
    4b24:	e0901001 	adds	r1, r0, r1
    4b28:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4b2c:	e3c0001f 	bic	r0, r0, #31
    4b30:	2a000019 	bcs	4b9c <Xil_L2CacheFlushRange+0x8c>
    4b34:	e1500001 	cmp	r0, r1
    4b38:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4b3c:	e3a02003 	mov	r2, #3
    4b40:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    4b44:	2a00000e 	bcs	4b84 <Xil_L2CacheFlushRange+0x74>
    4b48:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4b4c:	e3700020 	cmn	r0, #32
    4b50:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4b54:	e3a02000 	mov	r2, #0
    4b58:	e58307f0 	str	r0, [r3, #2032]	@ 0x7f0
    4b5c:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    4b60:	1a000004 	bne	4b78 <Xil_L2CacheFlushRange+0x68>
    4b64:	ea000006 	b	4b84 <Xil_L2CacheFlushRange+0x74>
    4b68:	e3700021 	cmn	r0, #33	@ 0x21
    4b6c:	e58307f0 	str	r0, [r3, #2032]	@ 0x7f0
    4b70:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    4b74:	8a000002 	bhi	4b84 <Xil_L2CacheFlushRange+0x74>
    4b78:	e2800020 	add	r0, r0, #32
    4b7c:	e1500001 	cmp	r0, r1
    4b80:	3afffff8 	bcc	4b68 <Xil_L2CacheFlushRange+0x58>
    4b84:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4b88:	e3a02000 	mov	r2, #0
    4b8c:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4b90:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    4b94:	e129f00c 	msr	CPSR_fc, ip
    4b98:	e12fff1e 	bx	lr
    4b9c:	e3a02003 	mov	r2, #3
    4ba0:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4ba4:	e3e01000 	mvn	r1, #0
    4ba8:	e5832f40 	str	r2, [r3, #3904]	@ 0xf40
    4bac:	eaffffe5 	b	4b48 <Xil_L2CacheFlushRange+0x38>

00004bb0 <Xil_L2CacheStoreLine>:
    4bb0:	e3a03a02 	mov	r3, #8192	@ 0x2000
    4bb4:	e3a02000 	mov	r2, #0
    4bb8:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    4bbc:	e58307b0 	str	r0, [r3, #1968]	@ 0x7b0
    4bc0:	e5832730 	str	r2, [r3, #1840]	@ 0x730
    4bc4:	e12fff1e 	bx	lr

00004bc8 <Xil_ExceptionNullHandler>:
    4bc8:	eafffffe 	b	4bc8 <Xil_ExceptionNullHandler>

00004bcc <Xil_DataAbortHandler>:
    4bcc:	eafffffe 	b	4bcc <Xil_DataAbortHandler>

00004bd0 <Xil_PrefetchAbortHandler>:
    4bd0:	eafffffe 	b	4bd0 <Xil_PrefetchAbortHandler>

00004bd4 <Xil_UndefinedExceptionHandler>:
    4bd4:	eafffffe 	b	4bd4 <Xil_UndefinedExceptionHandler>

00004bd8 <Xil_ExceptionInit>:
    4bd8:	e12fff1e 	bx	lr

00004bdc <Xil_ExceptionRegisterHandler>:
    4bdc:	e30835f0 	movw	r3, #34288	@ 0x85f0
    4be0:	e3403000 	movt	r3, #0
    4be4:	e083c180 	add	ip, r3, r0, lsl #3
    4be8:	e7831180 	str	r1, [r3, r0, lsl #3]
    4bec:	e58c2004 	str	r2, [ip, #4]
    4bf0:	e12fff1e 	bx	lr

00004bf4 <Xil_GetExceptionRegisterHandler>:
    4bf4:	e30835f0 	movw	r3, #34288	@ 0x85f0
    4bf8:	e3403000 	movt	r3, #0
    4bfc:	e793c180 	ldr	ip, [r3, r0, lsl #3]
    4c00:	e0833180 	add	r3, r3, r0, lsl #3
    4c04:	e581c000 	str	ip, [r1]
    4c08:	e5933004 	ldr	r3, [r3, #4]
    4c0c:	e5823000 	str	r3, [r2]
    4c10:	e12fff1e 	bx	lr

00004c14 <Xil_ExceptionRemoveHandler>:
    4c14:	e30835f0 	movw	r3, #34288	@ 0x85f0
    4c18:	e3042bc8 	movw	r2, #19400	@ 0x4bc8
    4c1c:	e3403000 	movt	r3, #0
    4c20:	e3402000 	movt	r2, #0
    4c24:	e0831180 	add	r1, r3, r0, lsl #3
    4c28:	e3a0c000 	mov	ip, #0
    4c2c:	e7832180 	str	r2, [r3, r0, lsl #3]
    4c30:	e581c004 	str	ip, [r1, #4]
    4c34:	e12fff1e 	bx	lr

00004c38 <outnum>:
    4c38:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
    4c3c:	e3067998 	movw	r7, #27032	@ 0x6998
    4c40:	e3407000 	movt	r7, #0
    4c44:	e1a04000 	mov	r4, r0
    4c48:	e1a08001 	mov	r8, r1
    4c4c:	e1a05002 	mov	r5, r2
    4c50:	e8b7000f 	ldm	r7!, {r0, r1, r2, r3}
    4c54:	e24dd03c 	sub	sp, sp, #60	@ 0x3c
    4c58:	e28d9004 	add	r9, sp, #4
    4c5c:	e28d6018 	add	r6, sp, #24
    4c60:	e303e030 	movw	lr, #12336	@ 0x3030
    4c64:	e1a0c006 	mov	ip, r6
    4c68:	e343e030 	movt	lr, #12336	@ 0x3030
    4c6c:	e8a9000f 	stmia	r9!, {r0, r1, r2, r3}
    4c70:	e5973000 	ldr	r3, [r7]
    4c74:	e5c93000 	strb	r3, [r9]
    4c78:	e28d3038 	add	r3, sp, #56	@ 0x38
    4c7c:	e48ce004 	str	lr, [ip], #4
    4c80:	e15c0003 	cmp	ip, r3
    4c84:	1afffffb 	bne	4c78 <outnum+0x40>
    4c88:	e5953018 	ldr	r3, [r5, #24]
    4c8c:	e3530000 	cmp	r3, #0
    4c90:	1a00003a 	bne	4d80 <outnum+0x148>
    4c94:	e1a03fa4 	lsr	r3, r4, #31
    4c98:	e358000a 	cmp	r8, #10
    4c9c:	13a03000 	movne	r3, #0
    4ca0:	02033001 	andeq	r3, r3, #1
    4ca4:	e3530000 	cmp	r3, #0
    4ca8:	12644000 	rsbne	r4, r4, #0
    4cac:	13a09001 	movne	r9, #1
    4cb0:	0a000032 	beq	4d80 <outnum+0x148>
    4cb4:	e1a0b006 	mov	fp, r6
    4cb8:	e3a0a000 	mov	sl, #0
    4cbc:	e1a00004 	mov	r0, r4
    4cc0:	e1a01008 	mov	r1, r8
    4cc4:	fa000350 	blx	5a0c <__aeabi_uidivmod>
    4cc8:	e2813038 	add	r3, r1, #56	@ 0x38
    4ccc:	e1540008 	cmp	r4, r8
    4cd0:	e08d1003 	add	r1, sp, r3
    4cd4:	e1a0700a 	mov	r7, sl
    4cd8:	e5513034 	ldrb	r3, [r1, #-52]	@ 0xffffffcc
    4cdc:	e1a04000 	mov	r4, r0
    4ce0:	e28aa001 	add	sl, sl, #1
    4ce4:	e4cb3001 	strb	r3, [fp], #1
    4ce8:	2afffff3 	bcs	4cbc <outnum+0x84>
    4cec:	e3590000 	cmp	r9, #0
    4cf0:	0a000006 	beq	4d10 <outnum+0xd8>
    4cf4:	e2872002 	add	r2, r7, #2
    4cf8:	e28a3038 	add	r3, sl, #56	@ 0x38
    4cfc:	e08d3003 	add	r3, sp, r3
    4d00:	e1a0700a 	mov	r7, sl
    4d04:	e1a0a002 	mov	sl, r2
    4d08:	e3a0202d 	mov	r2, #45	@ 0x2d
    4d0c:	e5432020 	strb	r2, [r3, #-32]	@ 0xffffffe0
    4d10:	e28a3038 	add	r3, sl, #56	@ 0x38
    4d14:	e3a02000 	mov	r2, #0
    4d18:	e08d3003 	add	r3, sp, r3
    4d1c:	e1a00006 	mov	r0, r6
    4d20:	e5432020 	strb	r2, [r3, #-32]	@ 0xffffffe0
    4d24:	fa000565 	blx	62c0 <strlen>
    4d28:	e5953010 	ldr	r3, [r5, #16]
    4d2c:	e1a04000 	mov	r4, r0
    4d30:	e5952014 	ldr	r2, [r5, #20]
    4d34:	e5850000 	str	r0, [r5]
    4d38:	e2533000 	subs	r3, r3, #0
    4d3c:	13a03001 	movne	r3, #1
    4d40:	e3520000 	cmp	r2, #0
    4d44:	13a03000 	movne	r3, #0
    4d48:	e3530000 	cmp	r3, #0
    4d4c:	1a00000d 	bne	4d88 <outnum+0x150>
    4d50:	e2877001 	add	r7, r7, #1
    4d54:	e0867007 	add	r7, r6, r7
    4d58:	e5770001 	ldrb	r0, [r7, #-1]!
    4d5c:	eb000243 	bl	5670 <outbyte>
    4d60:	e1570006 	cmp	r7, r6
    4d64:	1afffffb 	bne	4d58 <outnum+0x120>
    4d68:	e1c521d0 	ldrd	r2, [r5, #16]
    4d6c:	e3520000 	cmp	r2, #0
    4d70:	13530000 	cmpne	r3, #0
    4d74:	1a00000d 	bne	4db0 <outnum+0x178>
    4d78:	e28dd03c 	add	sp, sp, #60	@ 0x3c
    4d7c:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
    4d80:	e3a09000 	mov	r9, #0
    4d84:	eaffffca 	b	4cb4 <outnum+0x7c>
    4d88:	e5953004 	ldr	r3, [r5, #4]
    4d8c:	e1500003 	cmp	r0, r3
    4d90:	aaffffee 	bge	4d50 <outnum+0x118>
    4d94:	e5d5000c 	ldrb	r0, [r5, #12]
    4d98:	e2844001 	add	r4, r4, #1
    4d9c:	eb000233 	bl	5670 <outbyte>
    4da0:	e5953004 	ldr	r3, [r5, #4]
    4da4:	e1540003 	cmp	r4, r3
    4da8:	bafffff9 	blt	4d94 <outnum+0x15c>
    4dac:	eaffffe7 	b	4d50 <outnum+0x118>
    4db0:	e5954000 	ldr	r4, [r5]
    4db4:	e5953004 	ldr	r3, [r5, #4]
    4db8:	e1540003 	cmp	r4, r3
    4dbc:	aaffffed 	bge	4d78 <outnum+0x140>
    4dc0:	e5d5000c 	ldrb	r0, [r5, #12]
    4dc4:	e2844001 	add	r4, r4, #1
    4dc8:	eb000228 	bl	5670 <outbyte>
    4dcc:	e5953004 	ldr	r3, [r5, #4]
    4dd0:	e1540003 	cmp	r4, r3
    4dd4:	bafffff9 	blt	4dc0 <outnum+0x188>
    4dd8:	eaffffe6 	b	4d78 <outnum+0x140>

00004ddc <outnum1>:
    4ddc:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
    4de0:	e3066998 	movw	r6, #27032	@ 0x6998
    4de4:	e3406000 	movt	r6, #0
    4de8:	e1a05000 	mov	r5, r0
    4dec:	e1a04001 	mov	r4, r1
    4df0:	e1a07002 	mov	r7, r2
    4df4:	e1a0a003 	mov	sl, r3
    4df8:	e8b6000f 	ldm	r6!, {r0, r1, r2, r3}
    4dfc:	e24dd064 	sub	sp, sp, #100	@ 0x64
    4e00:	e303e030 	movw	lr, #12336	@ 0x3030
    4e04:	e28d800c 	add	r8, sp, #12
    4e08:	e28db020 	add	fp, sp, #32
    4e0c:	e343e030 	movt	lr, #12336	@ 0x3030
    4e10:	e1a0c00b 	mov	ip, fp
    4e14:	e8a8000f 	stmia	r8!, {r0, r1, r2, r3}
    4e18:	e5963000 	ldr	r3, [r6]
    4e1c:	e5c83000 	strb	r3, [r8]
    4e20:	e28d3060 	add	r3, sp, #96	@ 0x60
    4e24:	e48ce004 	str	lr, [ip], #4
    4e28:	e15c0003 	cmp	ip, r3
    4e2c:	1afffffb 	bne	4e20 <outnum1+0x44>
    4e30:	e59a3018 	ldr	r3, [sl, #24]
    4e34:	e3530000 	cmp	r3, #0
    4e38:	1a000005 	bne	4e54 <outnum1+0x78>
    4e3c:	e1a03fa4 	lsr	r3, r4, #31
    4e40:	e357000a 	cmp	r7, #10
    4e44:	13a03000 	movne	r3, #0
    4e48:	02033001 	andeq	r3, r3, #1
    4e4c:	e3530000 	cmp	r3, #0
    4e50:	1a00003b 	bne	4f44 <outnum1+0x168>
    4e54:	e3a03000 	mov	r3, #0
    4e58:	e58d3004 	str	r3, [sp, #4]
    4e5c:	e1a09fc7 	asr	r9, r7, #31
    4e60:	e1a0800b 	mov	r8, fp
    4e64:	e3a06000 	mov	r6, #0
    4e68:	e1a01004 	mov	r1, r4
    4e6c:	e1a00005 	mov	r0, r5
    4e70:	e1a02007 	mov	r2, r7
    4e74:	e1a03009 	mov	r3, r9
    4e78:	fa0002eb 	blx	5a2c <__aeabi_uldivmod>
    4e7c:	e28d300c 	add	r3, sp, #12
    4e80:	e1550007 	cmp	r5, r7
    4e84:	e7d33002 	ldrb	r3, [r3, r2]
    4e88:	e0d44009 	sbcs	r4, r4, r9
    4e8c:	e1a05000 	mov	r5, r0
    4e90:	e1a04001 	mov	r4, r1
    4e94:	e4c83001 	strb	r3, [r8], #1
    4e98:	e1a03006 	mov	r3, r6
    4e9c:	e2866001 	add	r6, r6, #1
    4ea0:	2afffff0 	bcs	4e68 <outnum1+0x8c>
    4ea4:	e59d2004 	ldr	r2, [sp, #4]
    4ea8:	e3520000 	cmp	r2, #0
    4eac:	0a000006 	beq	4ecc <outnum1+0xf0>
    4eb0:	e2831002 	add	r1, r3, #2
    4eb4:	e2863060 	add	r3, r6, #96	@ 0x60
    4eb8:	e08d2003 	add	r2, sp, r3
    4ebc:	e1a03006 	mov	r3, r6
    4ec0:	e1a06001 	mov	r6, r1
    4ec4:	e3a0102d 	mov	r1, #45	@ 0x2d
    4ec8:	e5421040 	strb	r1, [r2, #-64]	@ 0xffffffc0
    4ecc:	e58d3004 	str	r3, [sp, #4]
    4ed0:	e2863060 	add	r3, r6, #96	@ 0x60
    4ed4:	e08d6003 	add	r6, sp, r3
    4ed8:	e3a02000 	mov	r2, #0
    4edc:	e1a0000b 	mov	r0, fp
    4ee0:	e5462040 	strb	r2, [r6, #-64]	@ 0xffffffc0
    4ee4:	fa0004f5 	blx	62c0 <strlen>
    4ee8:	e59a2010 	ldr	r2, [sl, #16]
    4eec:	e1a04000 	mov	r4, r0
    4ef0:	e59a1014 	ldr	r1, [sl, #20]
    4ef4:	e59d3004 	ldr	r3, [sp, #4]
    4ef8:	e2522000 	subs	r2, r2, #0
    4efc:	e58a0000 	str	r0, [sl]
    4f00:	13a02001 	movne	r2, #1
    4f04:	e3510000 	cmp	r1, #0
    4f08:	13a02000 	movne	r2, #0
    4f0c:	e3520000 	cmp	r2, #0
    4f10:	1a00001b 	bne	4f84 <outnum1+0x1a8>
    4f14:	e2833001 	add	r3, r3, #1
    4f18:	e08b5003 	add	r5, fp, r3
    4f1c:	e5750001 	ldrb	r0, [r5, #-1]!
    4f20:	eb0001d2 	bl	5670 <outbyte>
    4f24:	e155000b 	cmp	r5, fp
    4f28:	1afffffb 	bne	4f1c <outnum1+0x140>
    4f2c:	e1ca21d0 	ldrd	r2, [sl, #16]
    4f30:	e3520000 	cmp	r2, #0
    4f34:	13530000 	cmpne	r3, #0
    4f38:	1a000006 	bne	4f58 <outnum1+0x17c>
    4f3c:	e28dd064 	add	sp, sp, #100	@ 0x64
    4f40:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
    4f44:	e2755000 	rsbs	r5, r5, #0
    4f48:	e3a03001 	mov	r3, #1
    4f4c:	e2e44000 	rsc	r4, r4, #0
    4f50:	e58d3004 	str	r3, [sp, #4]
    4f54:	eaffffc0 	b	4e5c <outnum1+0x80>
    4f58:	e59a4000 	ldr	r4, [sl]
    4f5c:	e59a3004 	ldr	r3, [sl, #4]
    4f60:	e1540003 	cmp	r4, r3
    4f64:	aafffff4 	bge	4f3c <outnum1+0x160>
    4f68:	e5da000c 	ldrb	r0, [sl, #12]
    4f6c:	e2844001 	add	r4, r4, #1
    4f70:	eb0001be 	bl	5670 <outbyte>
    4f74:	e59a3004 	ldr	r3, [sl, #4]
    4f78:	e1540003 	cmp	r4, r3
    4f7c:	bafffff9 	blt	4f68 <outnum1+0x18c>
    4f80:	eaffffed 	b	4f3c <outnum1+0x160>
    4f84:	e59a2004 	ldr	r2, [sl, #4]
    4f88:	e1500002 	cmp	r0, r2
    4f8c:	aaffffe0 	bge	4f14 <outnum1+0x138>
    4f90:	e1a05003 	mov	r5, r3
    4f94:	e5da000c 	ldrb	r0, [sl, #12]
    4f98:	e2844001 	add	r4, r4, #1
    4f9c:	eb0001b3 	bl	5670 <outbyte>
    4fa0:	e59a3004 	ldr	r3, [sl, #4]
    4fa4:	e1540003 	cmp	r4, r3
    4fa8:	bafffff9 	blt	4f94 <outnum1+0x1b8>
    4fac:	e1a03005 	mov	r3, r5
    4fb0:	eaffffd7 	b	4f14 <outnum1+0x138>

00004fb4 <xil_vprintf>:
    4fb4:	e92d4ff0 	push	{r4, r5, r6, r7, r8, r9, sl, fp, lr}
    4fb8:	e2504000 	subs	r4, r0, #0
    4fbc:	ed2d8b02 	vpush	{d8}
    4fc0:	e24dd02c 	sub	sp, sp, #44	@ 0x2c
    4fc4:	0a000088 	beq	51ec <xil_vprintf+0x238>
    4fc8:	e5d40000 	ldrb	r0, [r4]
    4fcc:	e3500000 	cmp	r0, #0
    4fd0:	0a000085 	beq	51ec <xil_vprintf+0x238>
    4fd4:	e59f63bc 	ldr	r6, [pc, #956]	@ 5398 <xil_vprintf+0x3e4>
    4fd8:	e1a0a001 	mov	sl, r1
    4fdc:	ed9f8beb 	vldr	d8, [pc, #940]	@ 5390 <xil_vprintf+0x3dc>
    4fe0:	e3a07000 	mov	r7, #0
    4fe4:	ea000004 	b	4ffc <xil_vprintf+0x48>
    4fe8:	e2844001 	add	r4, r4, #1
    4fec:	eb00019f 	bl	5670 <outbyte>
    4ff0:	e5d40000 	ldrb	r0, [r4]
    4ff4:	e3500000 	cmp	r0, #0
    4ff8:	0a00007b 	beq	51ec <xil_vprintf+0x238>
    4ffc:	e3500025 	cmp	r0, #37	@ 0x25
    5000:	1afffff8 	bne	4fe8 <xil_vprintf+0x34>
    5004:	e5d40001 	ldrb	r0, [r4, #1]
    5008:	e3a01020 	mov	r1, #32
    500c:	e58d7020 	str	r7, [sp, #32]
    5010:	e3a08000 	mov	r8, #0
    5014:	ed8d8b06 	vstr	d8, [sp, #24]
    5018:	e1a09008 	mov	r9, r8
    501c:	e7d63000 	ldrb	r3, [r6, r0]
    5020:	e3a0b001 	mov	fp, #1
    5024:	e5cd1014 	strb	r1, [sp, #20]
    5028:	e3072fff 	movw	r2, #32767	@ 0x7fff
    502c:	e58d2010 	str	r2, [sp, #16]
    5030:	e2031004 	and	r1, r3, #4
    5034:	ed8d8b02 	vstr	d8, [sp, #8]
    5038:	e3510000 	cmp	r1, #0
    503c:	e2845001 	add	r5, r4, #1
    5040:	1a000082 	bne	5250 <xil_vprintf+0x29c>
    5044:	e2033003 	and	r3, r3, #3
    5048:	e3530001 	cmp	r3, #1
    504c:	e1a03000 	mov	r3, r0
    5050:	02803020 	addeq	r3, r0, #32
    5054:	e2433025 	sub	r3, r3, #37	@ 0x25
    5058:	e3530053 	cmp	r3, #83	@ 0x53
    505c:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
    5060:	ea00005d 	b	51dc <xil_vprintf+0x228>
    5064:	0000529c 	.word	0x0000529c
    5068:	000051dc 	.word	0x000051dc
    506c:	000051dc 	.word	0x000051dc
    5070:	000051dc 	.word	0x000051dc
    5074:	000051dc 	.word	0x000051dc
    5078:	000051dc 	.word	0x000051dc
    507c:	000051dc 	.word	0x000051dc
    5080:	000051dc 	.word	0x000051dc
    5084:	00005228 	.word	0x00005228
    5088:	000052ac 	.word	0x000052ac
    508c:	000051dc 	.word	0x000051dc
    5090:	000051dc 	.word	0x000051dc
    5094:	000051dc 	.word	0x000051dc
    5098:	000051dc 	.word	0x000051dc
    509c:	000051dc 	.word	0x000051dc
    50a0:	000051dc 	.word	0x000051dc
    50a4:	000051dc 	.word	0x000051dc
    50a8:	000051dc 	.word	0x000051dc
    50ac:	000051dc 	.word	0x000051dc
    50b0:	000051dc 	.word	0x000051dc
    50b4:	000051dc 	.word	0x000051dc
    50b8:	000051dc 	.word	0x000051dc
    50bc:	000051dc 	.word	0x000051dc
    50c0:	000051dc 	.word	0x000051dc
    50c4:	000051dc 	.word	0x000051dc
    50c8:	000051dc 	.word	0x000051dc
    50cc:	000051dc 	.word	0x000051dc
    50d0:	000051dc 	.word	0x000051dc
    50d4:	000051dc 	.word	0x000051dc
    50d8:	000051dc 	.word	0x000051dc
    50dc:	000051dc 	.word	0x000051dc
    50e0:	000051dc 	.word	0x000051dc
    50e4:	000051dc 	.word	0x000051dc
    50e8:	000051dc 	.word	0x000051dc
    50ec:	000051dc 	.word	0x000051dc
    50f0:	000051dc 	.word	0x000051dc
    50f4:	000051dc 	.word	0x000051dc
    50f8:	000051dc 	.word	0x000051dc
    50fc:	000051dc 	.word	0x000051dc
    5100:	000051dc 	.word	0x000051dc
    5104:	000051dc 	.word	0x000051dc
    5108:	000051dc 	.word	0x000051dc
    510c:	000051dc 	.word	0x000051dc
    5110:	000051dc 	.word	0x000051dc
    5114:	000051dc 	.word	0x000051dc
    5118:	000051dc 	.word	0x000051dc
    511c:	000051dc 	.word	0x000051dc
    5120:	000051dc 	.word	0x000051dc
    5124:	000051dc 	.word	0x000051dc
    5128:	000051dc 	.word	0x000051dc
    512c:	000051dc 	.word	0x000051dc
    5130:	000051f8 	.word	0x000051f8
    5134:	000051dc 	.word	0x000051dc
    5138:	000051dc 	.word	0x000051dc
    513c:	000051dc 	.word	0x000051dc
    5140:	0000539c 	.word	0x0000539c
    5144:	000051dc 	.word	0x000051dc
    5148:	000051dc 	.word	0x000051dc
    514c:	000051dc 	.word	0x000051dc
    5150:	000051dc 	.word	0x000051dc
    5154:	000051dc 	.word	0x000051dc
    5158:	000051dc 	.word	0x000051dc
    515c:	000052ec 	.word	0x000052ec
    5160:	000051bc 	.word	0x000051bc
    5164:	000051dc 	.word	0x000051dc
    5168:	000051dc 	.word	0x000051dc
    516c:	000051dc 	.word	0x000051dc
    5170:	000051dc 	.word	0x000051dc
    5174:	000051bc 	.word	0x000051bc
    5178:	000051dc 	.word	0x000051dc
    517c:	000051dc 	.word	0x000051dc
    5180:	000052d0 	.word	0x000052d0
    5184:	000051dc 	.word	0x000051dc
    5188:	000051dc 	.word	0x000051dc
    518c:	000051dc 	.word	0x000051dc
    5190:	000051f8 	.word	0x000051f8
    5194:	000051dc 	.word	0x000051dc
    5198:	000051dc 	.word	0x000051dc
    519c:	00005300 	.word	0x00005300
    51a0:	000051dc 	.word	0x000051dc
    51a4:	000051b4 	.word	0x000051b4
    51a8:	000051dc 	.word	0x000051dc
    51ac:	000051dc 	.word	0x000051dc
    51b0:	000051f8 	.word	0x000051f8
    51b4:	e3a03001 	mov	r3, #1
    51b8:	e58d3020 	str	r3, [sp, #32]
    51bc:	e3590000 	cmp	r9, #0
    51c0:	0a0000a3 	beq	5454 <xil_vprintf+0x4a0>
    51c4:	e28aa007 	add	sl, sl, #7
    51c8:	e28d3008 	add	r3, sp, #8
    51cc:	e3caa007 	bic	sl, sl, #7
    51d0:	e3a0200a 	mov	r2, #10
    51d4:	e0ca00d8 	ldrd	r0, [sl], #8
    51d8:	ebfffeff 	bl	4ddc <outnum1>
    51dc:	e2854001 	add	r4, r5, #1
    51e0:	e5d40000 	ldrb	r0, [r4]
    51e4:	e3500000 	cmp	r0, #0
    51e8:	1affff83 	bne	4ffc <xil_vprintf+0x48>
    51ec:	e28dd02c 	add	sp, sp, #44	@ 0x2c
    51f0:	ecbd8b02 	vpop	{d8}
    51f4:	e8bd8ff0 	pop	{r4, r5, r6, r7, r8, r9, sl, fp, pc}
    51f8:	e3590000 	cmp	r9, #0
    51fc:	e3a03001 	mov	r3, #1
    5200:	e58d3020 	str	r3, [sp, #32]
    5204:	0a000098 	beq	546c <xil_vprintf+0x4b8>
    5208:	e28aa007 	add	sl, sl, #7
    520c:	e28d3008 	add	r3, sp, #8
    5210:	e3caa007 	bic	sl, sl, #7
    5214:	e3a02010 	mov	r2, #16
    5218:	e0ca00d8 	ldrd	r0, [sl], #8
    521c:	e2854001 	add	r4, r5, #1
    5220:	ebfffeed 	bl	4ddc <outnum1>
    5224:	eaffffed 	b	51e0 <xil_vprintf+0x22c>
    5228:	e5d40002 	ldrb	r0, [r4, #2]
    522c:	e3a03001 	mov	r3, #1
    5230:	e58d301c 	str	r3, [sp, #28]
    5234:	e1a04005 	mov	r4, r5
    5238:	e3a0b000 	mov	fp, #0
    523c:	e2845001 	add	r5, r4, #1
    5240:	e7d63000 	ldrb	r3, [r6, r0]
    5244:	e2031004 	and	r1, r3, #4
    5248:	e3510000 	cmp	r1, #0
    524c:	0affff7c 	beq	5044 <xil_vprintf+0x90>
    5250:	e3580000 	cmp	r8, #0
    5254:	1a000070 	bne	541c <xil_vprintf+0x468>
    5258:	e3a02000 	mov	r2, #0
    525c:	e3500030 	cmp	r0, #48	@ 0x30
    5260:	05cd0014 	strbeq	r0, [sp, #20]
    5264:	e2403030 	sub	r3, r0, #48	@ 0x30
    5268:	e5d50001 	ldrb	r0, [r5, #1]
    526c:	e0822102 	add	r2, r2, r2, lsl #2
    5270:	e1a04005 	mov	r4, r5
    5274:	e2855001 	add	r5, r5, #1
    5278:	e0832082 	add	r2, r3, r2, lsl #1
    527c:	e7d63000 	ldrb	r3, [r6, r0]
    5280:	e3130004 	tst	r3, #4
    5284:	e2031004 	and	r1, r3, #4
    5288:	1afffff5 	bne	5264 <xil_vprintf+0x2b0>
    528c:	e58d200c 	str	r2, [sp, #12]
    5290:	e3a02001 	mov	r2, #1
    5294:	e58d2018 	str	r2, [sp, #24]
    5298:	eaffff66 	b	5038 <xil_vprintf+0x84>
    529c:	e3a00025 	mov	r0, #37	@ 0x25
    52a0:	e2854001 	add	r4, r5, #1
    52a4:	eb0000f1 	bl	5670 <outbyte>
    52a8:	eaffffcc 	b	51e0 <xil_vprintf+0x22c>
    52ac:	e5d40002 	ldrb	r0, [r4, #2]
    52b0:	e350002a 	cmp	r0, #42	@ 0x2a
    52b4:	0a00004e 	beq	53f4 <xil_vprintf+0x440>
    52b8:	e7d63000 	ldrb	r3, [r6, r0]
    52bc:	e1a04005 	mov	r4, r5
    52c0:	e3a08001 	mov	r8, #1
    52c4:	e3a0b000 	mov	fp, #0
    52c8:	e2031004 	and	r1, r3, #4
    52cc:	eaffff59 	b	5038 <xil_vprintf+0x84>
    52d0:	e5d40002 	ldrb	r0, [r4, #2]
    52d4:	e3a09001 	mov	r9, #1
    52d8:	e1a04005 	mov	r4, r5
    52dc:	e3a0b000 	mov	fp, #0
    52e0:	e7d63000 	ldrb	r3, [r6, r0]
    52e4:	e2031004 	and	r1, r3, #4
    52e8:	eaffff52 	b	5038 <xil_vprintf+0x84>
    52ec:	e49a0004 	ldr	r0, [sl], #4
    52f0:	e2854001 	add	r4, r5, #1
    52f4:	e6ef0070 	uxtb	r0, r0
    52f8:	eb0000dc 	bl	5670 <outbyte>
    52fc:	eaffffb7 	b	51e0 <xil_vprintf+0x22c>
    5300:	e59d9018 	ldr	r9, [sp, #24]
    5304:	e59a8000 	ldr	r8, [sl]
    5308:	e59db01c 	ldr	fp, [sp, #28]
    530c:	e2599000 	subs	r9, r9, #0
    5310:	13a09001 	movne	r9, #1
    5314:	e3580000 	cmp	r8, #0
    5318:	0a000014 	beq	5370 <xil_vprintf+0x3bc>
    531c:	e1a00008 	mov	r0, r8
    5320:	fa0003e6 	blx	62c0 <strlen>
    5324:	e35b0000 	cmp	fp, #0
    5328:	13a02000 	movne	r2, #0
    532c:	02092001 	andeq	r2, r9, #1
    5330:	e58d0008 	str	r0, [sp, #8]
    5334:	e3520000 	cmp	r2, #0
    5338:	1a000070 	bne	5500 <xil_vprintf+0x54c>
    533c:	e5d80000 	ldrb	r0, [r8]
    5340:	e3500000 	cmp	r0, #0
    5344:	0a000009 	beq	5370 <xil_vprintf+0x3bc>
    5348:	e59d4010 	ldr	r4, [sp, #16]
    534c:	ea000004 	b	5364 <xil_vprintf+0x3b0>
    5350:	e58d4010 	str	r4, [sp, #16]
    5354:	eb0000c5 	bl	5670 <outbyte>
    5358:	e5f80001 	ldrb	r0, [r8, #1]!
    535c:	e3500000 	cmp	r0, #0
    5360:	0a000002 	beq	5370 <xil_vprintf+0x3bc>
    5364:	e3540000 	cmp	r4, #0
    5368:	e2444001 	sub	r4, r4, #1
    536c:	1afffff7 	bne	5350 <xil_vprintf+0x39c>
    5370:	e35b0000 	cmp	fp, #0
    5374:	03a09000 	moveq	r9, #0
    5378:	12099001 	andne	r9, r9, #1
    537c:	e3590000 	cmp	r9, #0
    5380:	1a000045 	bne	549c <xil_vprintf+0x4e8>
    5384:	e28aa004 	add	sl, sl, #4
    5388:	e2854001 	add	r4, r5, #1
    538c:	eaffff93 	b	51e0 <xil_vprintf+0x22c>
	...
    5398:	00006759 	.word	0x00006759
    539c:	e2403061 	sub	r3, r0, #97	@ 0x61
    53a0:	e3530011 	cmp	r3, #17
    53a4:	979ff103 	ldrls	pc, [pc, r3, lsl #2]
    53a8:	ea000034 	b	5480 <xil_vprintf+0x4cc>
    53ac:	000054e8 	.word	0x000054e8
    53b0:	00005480 	.word	0x00005480
    53b4:	00005480 	.word	0x00005480
    53b8:	00005480 	.word	0x00005480
    53bc:	00005480 	.word	0x00005480
    53c0:	00005480 	.word	0x00005480
    53c4:	00005480 	.word	0x00005480
    53c8:	000054f4 	.word	0x000054f4
    53cc:	00005480 	.word	0x00005480
    53d0:	00005480 	.word	0x00005480
    53d4:	00005480 	.word	0x00005480
    53d8:	00005480 	.word	0x00005480
    53dc:	00005480 	.word	0x00005480
    53e0:	000054d4 	.word	0x000054d4
    53e4:	00005480 	.word	0x00005480
    53e8:	00005480 	.word	0x00005480
    53ec:	00005480 	.word	0x00005480
    53f0:	000054c8 	.word	0x000054c8
    53f4:	e5d43003 	ldrb	r3, [r4, #3]
    53f8:	e3530073 	cmp	r3, #115	@ 0x73
    53fc:	0a000051 	beq	5548 <xil_vprintf+0x594>
    5400:	e3063758 	movw	r3, #26456	@ 0x6758
    5404:	e2845002 	add	r5, r4, #2
    5408:	e3403000 	movt	r3, #0
    540c:	e5d3302b 	ldrb	r3, [r3, #43]	@ 0x2b
    5410:	e3130004 	tst	r3, #4
    5414:	0affff70 	beq	51dc <xil_vprintf+0x228>
    5418:	e3a0b000 	mov	fp, #0
    541c:	e3a02000 	mov	r2, #0
    5420:	e2403030 	sub	r3, r0, #48	@ 0x30
    5424:	e5d50001 	ldrb	r0, [r5, #1]
    5428:	e0822102 	add	r2, r2, r2, lsl #2
    542c:	e1a04005 	mov	r4, r5
    5430:	e2855001 	add	r5, r5, #1
    5434:	e0832082 	add	r2, r3, r2, lsl #1
    5438:	e7d63000 	ldrb	r3, [r6, r0]
    543c:	e3130004 	tst	r3, #4
    5440:	e2031004 	and	r1, r3, #4
    5444:	1afffff5 	bne	5420 <xil_vprintf+0x46c>
    5448:	e3a08001 	mov	r8, #1
    544c:	e58d2010 	str	r2, [sp, #16]
    5450:	eafffef8 	b	5038 <xil_vprintf+0x84>
    5454:	e49a0004 	ldr	r0, [sl], #4
    5458:	e28d2008 	add	r2, sp, #8
    545c:	e3a0100a 	mov	r1, #10
    5460:	e2854001 	add	r4, r5, #1
    5464:	ebfffdf3 	bl	4c38 <outnum>
    5468:	eaffff5c 	b	51e0 <xil_vprintf+0x22c>
    546c:	e49a0004 	ldr	r0, [sl], #4
    5470:	e28d2008 	add	r2, sp, #8
    5474:	e3a01010 	mov	r1, #16
    5478:	ebfffdee 	bl	4c38 <outnum>
    547c:	eaffff56 	b	51dc <xil_vprintf+0x228>
    5480:	eb00007a 	bl	5670 <outbyte>
    5484:	e5d40003 	ldrb	r0, [r4, #3]
    5488:	e3a0b000 	mov	fp, #0
    548c:	e2844002 	add	r4, r4, #2
    5490:	e7d63000 	ldrb	r3, [r6, r0]
    5494:	e2031004 	and	r1, r3, #4
    5498:	eafffee6 	b	5038 <xil_vprintf+0x84>
    549c:	e59d4008 	ldr	r4, [sp, #8]
    54a0:	e59d800c 	ldr	r8, [sp, #12]
    54a4:	e1540008 	cmp	r4, r8
    54a8:	aaffffb5 	bge	5384 <xil_vprintf+0x3d0>
    54ac:	e5dd9014 	ldrb	r9, [sp, #20]
    54b0:	e1a00009 	mov	r0, r9
    54b4:	e2844001 	add	r4, r4, #1
    54b8:	eb00006c 	bl	5670 <outbyte>
    54bc:	e1580004 	cmp	r8, r4
    54c0:	1afffffa 	bne	54b0 <xil_vprintf+0x4fc>
    54c4:	eaffffae 	b	5384 <xil_vprintf+0x3d0>
    54c8:	e3a0000d 	mov	r0, #13
    54cc:	eb000067 	bl	5670 <outbyte>
    54d0:	eaffffeb 	b	5484 <xil_vprintf+0x4d0>
    54d4:	e3a0000d 	mov	r0, #13
    54d8:	eb000064 	bl	5670 <outbyte>
    54dc:	e3a0000a 	mov	r0, #10
    54e0:	eb000062 	bl	5670 <outbyte>
    54e4:	eaffffe6 	b	5484 <xil_vprintf+0x4d0>
    54e8:	e3a00007 	mov	r0, #7
    54ec:	eb00005f 	bl	5670 <outbyte>
    54f0:	eaffffe3 	b	5484 <xil_vprintf+0x4d0>
    54f4:	e3a00008 	mov	r0, #8
    54f8:	eb00005c 	bl	5670 <outbyte>
    54fc:	eaffffe0 	b	5484 <xil_vprintf+0x4d0>
    5500:	e59d200c 	ldr	r2, [sp, #12]
    5504:	e1500002 	cmp	r0, r2
    5508:	aa00000a 	bge	5538 <xil_vprintf+0x584>
    550c:	e5dd3014 	ldrb	r3, [sp, #20]
    5510:	e88d0120 	stm	sp, {r5, r8}
    5514:	e1a08000 	mov	r8, r0
    5518:	e1a05002 	mov	r5, r2
    551c:	e1a04003 	mov	r4, r3
    5520:	e1a00004 	mov	r0, r4
    5524:	e2888001 	add	r8, r8, #1
    5528:	eb000050 	bl	5670 <outbyte>
    552c:	e1550008 	cmp	r5, r8
    5530:	1afffffa 	bne	5520 <xil_vprintf+0x56c>
    5534:	e89d0120 	ldm	sp, {r5, r8}
    5538:	e5d80000 	ldrb	r0, [r8]
    553c:	e3500000 	cmp	r0, #0
    5540:	1affff80 	bne	5348 <xil_vprintf+0x394>
    5544:	eaffff8e 	b	5384 <xil_vprintf+0x3d0>
    5548:	e1a0100a 	mov	r1, sl
    554c:	e59a3004 	ldr	r3, [sl, #4]
    5550:	e4912008 	ldr	r2, [r1], #8
    5554:	e3520000 	cmp	r2, #0
    5558:	e58d1000 	str	r1, [sp]
    555c:	0a000009 	beq	5588 <xil_vprintf+0x5d4>
    5560:	e2422001 	sub	r2, r2, #1
    5564:	e243a001 	sub	sl, r3, #1
    5568:	e0835002 	add	r5, r3, r2
    556c:	ea000002 	b	557c <xil_vprintf+0x5c8>
    5570:	eb00003e 	bl	5670 <outbyte>
    5574:	e15a0005 	cmp	sl, r5
    5578:	0a000002 	beq	5588 <xil_vprintf+0x5d4>
    557c:	e5fa0001 	ldrb	r0, [sl, #1]!
    5580:	e3500000 	cmp	r0, #0
    5584:	1afffff9 	bne	5570 <xil_vprintf+0x5bc>
    5588:	e35b0001 	cmp	fp, #1
    558c:	e5d40004 	ldrb	r0, [r4, #4]
    5590:	e2845003 	add	r5, r4, #3
    5594:	0a000004 	beq	55ac <xil_vprintf+0x5f8>
    5598:	e7d63000 	ldrb	r3, [r6, r0]
    559c:	e1a04005 	mov	r4, r5
    55a0:	e59da000 	ldr	sl, [sp]
    55a4:	e2031004 	and	r1, r3, #4
    55a8:	eafffea2 	b	5038 <xil_vprintf+0x84>
    55ac:	e59da000 	ldr	sl, [sp]
    55b0:	eaffff09 	b	51dc <xil_vprintf+0x228>

000055b4 <xil_printf>:
    55b4:	e92d000f 	push	{r0, r1, r2, r3}
    55b8:	e52de004 	push	{lr}		@ (str lr, [sp, #-4]!)
    55bc:	e24dd00c 	sub	sp, sp, #12
    55c0:	e28d1014 	add	r1, sp, #20
    55c4:	e59d0010 	ldr	r0, [sp, #16]
    55c8:	e58d1004 	str	r1, [sp, #4]
    55cc:	ebfffe78 	bl	4fb4 <xil_vprintf>
    55d0:	e28dd00c 	add	sp, sp, #12
    55d4:	e49de004 	pop	{lr}		@ (ldr lr, [sp], #4)
    55d8:	e28dd010 	add	sp, sp, #16
    55dc:	e12fff1e 	bx	lr

000055e0 <sleep>:
    55e0:	ea000025 	b	567c <sleep_A9>

000055e4 <usleep>:
    55e4:	ea000036 	b	56c4 <usleep_A9>

000055e8 <XTime_SetTime>:
    55e8:	e3a03000 	mov	r3, #0
    55ec:	e3a0c000 	mov	ip, #0
    55f0:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    55f4:	e3a02001 	mov	r2, #1
    55f8:	e583c208 	str	ip, [r3, #520]	@ 0x208
    55fc:	e5830200 	str	r0, [r3, #512]	@ 0x200
    5600:	e5831204 	str	r1, [r3, #516]	@ 0x204
    5604:	e5832208 	str	r2, [r3, #520]	@ 0x208
    5608:	e12fff1e 	bx	lr

0000560c <XTime_GetTime>:
    560c:	e3a03000 	mov	r3, #0
    5610:	e34f38f0 	movt	r3, #63728	@ 0xf8f0
    5614:	e5931204 	ldr	r1, [r3, #516]	@ 0x204
    5618:	e593c200 	ldr	ip, [r3, #512]	@ 0x200
    561c:	e5932204 	ldr	r2, [r3, #516]	@ 0x204
    5620:	e1520001 	cmp	r2, r1
    5624:	1afffffa 	bne	5614 <XTime_GetTime+0x8>
    5628:	e580c000 	str	ip, [r0]
    562c:	e5802004 	str	r2, [r0, #4]
    5630:	e12fff1e 	bx	lr

00005634 <__cpu_init>:
    5634:	e3a00000 	mov	r0, #0
    5638:	ee050f10 	mcr	15, 0, r0, cr5, cr0, {0}
    563c:	ee050f30 	mcr	15, 0, r0, cr5, cr0, {1}
    5640:	ee060f10 	mcr	15, 0, r0, cr6, cr0, {0}
    5644:	ee060f50 	mcr	15, 0, r0, cr6, cr0, {2}
    5648:	ee090f5d 	mcr	15, 0, r0, cr9, cr13, {2}
    564c:	ee0d0f50 	mcr	15, 0, r0, cr13, cr0, {2}
    5650:	ee0d0f70 	mcr	15, 0, r0, cr13, cr0, {3}
    5654:	e3a02102 	mov	r2, #-2147483648	@ 0x80000000
    5658:	ee092f7c 	mcr	15, 0, r2, cr9, cr12, {3}
    565c:	e3a0200d 	mov	r2, #13
    5660:	ee092f1c 	mcr	15, 0, r2, cr9, cr12, {0}
    5664:	e3a02102 	mov	r2, #-2147483648	@ 0x80000000
    5668:	ee092f3c 	mcr	15, 0, r2, cr9, cr12, {1}
    566c:	e12fff1e 	bx	lr

00005670 <outbyte>:
    5670:	e1a01000 	mov	r1, r0
    5674:	e3a0020e 	mov	r0, #-536870912	@ 0xe0000000
    5678:	ea000022 	b	5708 <XUartPs_SendByte>

0000567c <sleep_A9>:
    567c:	e92d4070 	push	{r4, r5, r6, lr}
    5680:	e24dd008 	sub	sp, sp, #8
    5684:	e1a06000 	mov	r6, r0
    5688:	e1a0000d 	mov	r0, sp
    568c:	ebffffde 	bl	560c <XTime_GetTime>
    5690:	e1cd40d0 	ldrd	r4, [sp]
    5694:	e3a03d6d 	mov	r3, #6976	@ 0x1b40
    5698:	e341335f 	movt	r3, #4959	@ 0x135f
    569c:	e0a54396 	umlal	r4, r5, r6, r3
    56a0:	e1a0000d 	mov	r0, sp
    56a4:	ebffffd8 	bl	560c <XTime_GetTime>
    56a8:	e1cd20d0 	ldrd	r2, [sp]
    56ac:	e1520004 	cmp	r2, r4
    56b0:	e0d33005 	sbcs	r3, r3, r5
    56b4:	3afffff9 	bcc	56a0 <sleep_A9+0x24>
    56b8:	e3a00000 	mov	r0, #0
    56bc:	e28dd008 	add	sp, sp, #8
    56c0:	e8bd8070 	pop	{r4, r5, r6, pc}

000056c4 <usleep_A9>:
    56c4:	e92d4070 	push	{r4, r5, r6, lr}
    56c8:	e24dd008 	sub	sp, sp, #8
    56cc:	e1a06000 	mov	r6, r0
    56d0:	e1a0000d 	mov	r0, sp
    56d4:	ebffffcc 	bl	560c <XTime_GetTime>
    56d8:	e1cd40d0 	ldrd	r4, [sp]
    56dc:	e3003145 	movw	r3, #325	@ 0x145
    56e0:	e0a54396 	umlal	r4, r5, r6, r3
    56e4:	e1a0000d 	mov	r0, sp
    56e8:	ebffffc7 	bl	560c <XTime_GetTime>
    56ec:	e1cd20d0 	ldrd	r2, [sp]
    56f0:	e1520004 	cmp	r2, r4
    56f4:	e0d33005 	sbcs	r3, r3, r5
    56f8:	3afffff9 	bcc	56e4 <usleep_A9+0x20>
    56fc:	e3a00000 	mov	r0, #0
    5700:	e28dd008 	add	sp, sp, #8
    5704:	e8bd8070 	pop	{r4, r5, r6, pc}

00005708 <XUartPs_SendByte>:
    5708:	e280202c 	add	r2, r0, #44	@ 0x2c
    570c:	e5923000 	ldr	r3, [r2]
    5710:	e3130010 	tst	r3, #16
    5714:	1afffffc 	bne	570c <XUartPs_SendByte+0x4>
    5718:	e5801030 	str	r1, [r0, #48]	@ 0x30
    571c:	e12fff1e 	bx	lr

00005720 <XUartPs_RecvByte>:
    5720:	e280202c 	add	r2, r0, #44	@ 0x2c
    5724:	e5923000 	ldr	r3, [r2]
    5728:	e3130002 	tst	r3, #2
    572c:	1afffffc 	bne	5724 <XUartPs_RecvByte+0x4>
    5730:	e5900030 	ldr	r0, [r0, #48]	@ 0x30
    5734:	e6ef0070 	uxtb	r0, r0
    5738:	e12fff1e 	bx	lr

0000573c <XUartPs_ResetHw>:
    573c:	e3031fff 	movw	r1, #16383	@ 0x3fff
    5740:	e3a0c028 	mov	ip, #40	@ 0x28
    5744:	e580100c 	str	r1, [r0, #12]
    5748:	e3a02020 	mov	r2, #32
    574c:	e580c000 	str	ip, [r0]
    5750:	e3a03000 	mov	r3, #0
    5754:	e3a0c003 	mov	ip, #3
    5758:	e580c000 	str	ip, [r0]
    575c:	e300c28b 	movw	ip, #651	@ 0x28b
    5760:	e5801014 	str	r1, [r0, #20]
    5764:	e3a0100f 	mov	r1, #15
    5768:	e5803004 	str	r3, [r0, #4]
    576c:	e5802020 	str	r2, [r0, #32]
    5770:	e5802044 	str	r2, [r0, #68]	@ 0x44
    5774:	e3a02f4a 	mov	r2, #296	@ 0x128
    5778:	e580301c 	str	r3, [r0, #28]
    577c:	e580c018 	str	ip, [r0, #24]
    5780:	e5801034 	str	r1, [r0, #52]	@ 0x34
    5784:	e5802000 	str	r2, [r0]
    5788:	e12fff1e 	bx	lr

0000578c <XUartPs_WaitTransmitDone>:
    578c:	e280002c 	add	r0, r0, #44	@ 0x2c
    5790:	e5903000 	ldr	r3, [r0]
    5794:	e3130008 	tst	r3, #8
    5798:	0afffffc 	beq	5790 <XUartPs_WaitTransmitDone+0x4>
    579c:	e5903000 	ldr	r3, [r0]
    57a0:	e3130b02 	tst	r3, #2048	@ 0x800
    57a4:	1afffffc 	bne	579c <XUartPs_WaitTransmitDone+0x10>
    57a8:	e12fff1e 	bx	lr
    57ac:	00000000 	andeq	r0, r0, r0

000057b0 <__udivsi3>:
    57b0:	1e4a      	subs	r2, r1, #1
    57b2:	bf08      	it	eq
    57b4:	4770      	bxeq	lr
    57b6:	f0c0 8124 	bcc.w	5a02 <__udivsi3+0x252>
    57ba:	4288      	cmp	r0, r1
    57bc:	f240 8116 	bls.w	59ec <__udivsi3+0x23c>
    57c0:	4211      	tst	r1, r2
    57c2:	f000 8117 	beq.w	59f4 <__udivsi3+0x244>
    57c6:	fab0 f380 	clz	r3, r0
    57ca:	fab1 f281 	clz	r2, r1
    57ce:	eba2 0303 	sub.w	r3, r2, r3
    57d2:	f1c3 031f 	rsb	r3, r3, #31
    57d6:	a204      	add	r2, pc, #16	@ (adr r2, 57e8 <__udivsi3+0x38>)
    57d8:	eb02 1303 	add.w	r3, r2, r3, lsl #4
    57dc:	f04f 0200 	mov.w	r2, #0
    57e0:	469f      	mov	pc, r3
    57e2:	bf00      	nop
    57e4:	f3af 8000 	nop.w
    57e8:	ebb0 7fc1 	cmp.w	r0, r1, lsl #31
    57ec:	bf00      	nop
    57ee:	eb42 0202 	adc.w	r2, r2, r2
    57f2:	bf28      	it	cs
    57f4:	eba0 70c1 	subcs.w	r0, r0, r1, lsl #31
    57f8:	ebb0 7f81 	cmp.w	r0, r1, lsl #30
    57fc:	bf00      	nop
    57fe:	eb42 0202 	adc.w	r2, r2, r2
    5802:	bf28      	it	cs
    5804:	eba0 7081 	subcs.w	r0, r0, r1, lsl #30
    5808:	ebb0 7f41 	cmp.w	r0, r1, lsl #29
    580c:	bf00      	nop
    580e:	eb42 0202 	adc.w	r2, r2, r2
    5812:	bf28      	it	cs
    5814:	eba0 7041 	subcs.w	r0, r0, r1, lsl #29
    5818:	ebb0 7f01 	cmp.w	r0, r1, lsl #28
    581c:	bf00      	nop
    581e:	eb42 0202 	adc.w	r2, r2, r2
    5822:	bf28      	it	cs
    5824:	eba0 7001 	subcs.w	r0, r0, r1, lsl #28
    5828:	ebb0 6fc1 	cmp.w	r0, r1, lsl #27
    582c:	bf00      	nop
    582e:	eb42 0202 	adc.w	r2, r2, r2
    5832:	bf28      	it	cs
    5834:	eba0 60c1 	subcs.w	r0, r0, r1, lsl #27
    5838:	ebb0 6f81 	cmp.w	r0, r1, lsl #26
    583c:	bf00      	nop
    583e:	eb42 0202 	adc.w	r2, r2, r2
    5842:	bf28      	it	cs
    5844:	eba0 6081 	subcs.w	r0, r0, r1, lsl #26
    5848:	ebb0 6f41 	cmp.w	r0, r1, lsl #25
    584c:	bf00      	nop
    584e:	eb42 0202 	adc.w	r2, r2, r2
    5852:	bf28      	it	cs
    5854:	eba0 6041 	subcs.w	r0, r0, r1, lsl #25
    5858:	ebb0 6f01 	cmp.w	r0, r1, lsl #24
    585c:	bf00      	nop
    585e:	eb42 0202 	adc.w	r2, r2, r2
    5862:	bf28      	it	cs
    5864:	eba0 6001 	subcs.w	r0, r0, r1, lsl #24
    5868:	ebb0 5fc1 	cmp.w	r0, r1, lsl #23
    586c:	bf00      	nop
    586e:	eb42 0202 	adc.w	r2, r2, r2
    5872:	bf28      	it	cs
    5874:	eba0 50c1 	subcs.w	r0, r0, r1, lsl #23
    5878:	ebb0 5f81 	cmp.w	r0, r1, lsl #22
    587c:	bf00      	nop
    587e:	eb42 0202 	adc.w	r2, r2, r2
    5882:	bf28      	it	cs
    5884:	eba0 5081 	subcs.w	r0, r0, r1, lsl #22
    5888:	ebb0 5f41 	cmp.w	r0, r1, lsl #21
    588c:	bf00      	nop
    588e:	eb42 0202 	adc.w	r2, r2, r2
    5892:	bf28      	it	cs
    5894:	eba0 5041 	subcs.w	r0, r0, r1, lsl #21
    5898:	ebb0 5f01 	cmp.w	r0, r1, lsl #20
    589c:	bf00      	nop
    589e:	eb42 0202 	adc.w	r2, r2, r2
    58a2:	bf28      	it	cs
    58a4:	eba0 5001 	subcs.w	r0, r0, r1, lsl #20
    58a8:	ebb0 4fc1 	cmp.w	r0, r1, lsl #19
    58ac:	bf00      	nop
    58ae:	eb42 0202 	adc.w	r2, r2, r2
    58b2:	bf28      	it	cs
    58b4:	eba0 40c1 	subcs.w	r0, r0, r1, lsl #19
    58b8:	ebb0 4f81 	cmp.w	r0, r1, lsl #18
    58bc:	bf00      	nop
    58be:	eb42 0202 	adc.w	r2, r2, r2
    58c2:	bf28      	it	cs
    58c4:	eba0 4081 	subcs.w	r0, r0, r1, lsl #18
    58c8:	ebb0 4f41 	cmp.w	r0, r1, lsl #17
    58cc:	bf00      	nop
    58ce:	eb42 0202 	adc.w	r2, r2, r2
    58d2:	bf28      	it	cs
    58d4:	eba0 4041 	subcs.w	r0, r0, r1, lsl #17
    58d8:	ebb0 4f01 	cmp.w	r0, r1, lsl #16
    58dc:	bf00      	nop
    58de:	eb42 0202 	adc.w	r2, r2, r2
    58e2:	bf28      	it	cs
    58e4:	eba0 4001 	subcs.w	r0, r0, r1, lsl #16
    58e8:	ebb0 3fc1 	cmp.w	r0, r1, lsl #15
    58ec:	bf00      	nop
    58ee:	eb42 0202 	adc.w	r2, r2, r2
    58f2:	bf28      	it	cs
    58f4:	eba0 30c1 	subcs.w	r0, r0, r1, lsl #15
    58f8:	ebb0 3f81 	cmp.w	r0, r1, lsl #14
    58fc:	bf00      	nop
    58fe:	eb42 0202 	adc.w	r2, r2, r2
    5902:	bf28      	it	cs
    5904:	eba0 3081 	subcs.w	r0, r0, r1, lsl #14
    5908:	ebb0 3f41 	cmp.w	r0, r1, lsl #13
    590c:	bf00      	nop
    590e:	eb42 0202 	adc.w	r2, r2, r2
    5912:	bf28      	it	cs
    5914:	eba0 3041 	subcs.w	r0, r0, r1, lsl #13
    5918:	ebb0 3f01 	cmp.w	r0, r1, lsl #12
    591c:	bf00      	nop
    591e:	eb42 0202 	adc.w	r2, r2, r2
    5922:	bf28      	it	cs
    5924:	eba0 3001 	subcs.w	r0, r0, r1, lsl #12
    5928:	ebb0 2fc1 	cmp.w	r0, r1, lsl #11
    592c:	bf00      	nop
    592e:	eb42 0202 	adc.w	r2, r2, r2
    5932:	bf28      	it	cs
    5934:	eba0 20c1 	subcs.w	r0, r0, r1, lsl #11
    5938:	ebb0 2f81 	cmp.w	r0, r1, lsl #10
    593c:	bf00      	nop
    593e:	eb42 0202 	adc.w	r2, r2, r2
    5942:	bf28      	it	cs
    5944:	eba0 2081 	subcs.w	r0, r0, r1, lsl #10
    5948:	ebb0 2f41 	cmp.w	r0, r1, lsl #9
    594c:	bf00      	nop
    594e:	eb42 0202 	adc.w	r2, r2, r2
    5952:	bf28      	it	cs
    5954:	eba0 2041 	subcs.w	r0, r0, r1, lsl #9
    5958:	ebb0 2f01 	cmp.w	r0, r1, lsl #8
    595c:	bf00      	nop
    595e:	eb42 0202 	adc.w	r2, r2, r2
    5962:	bf28      	it	cs
    5964:	eba0 2001 	subcs.w	r0, r0, r1, lsl #8
    5968:	ebb0 1fc1 	cmp.w	r0, r1, lsl #7
    596c:	bf00      	nop
    596e:	eb42 0202 	adc.w	r2, r2, r2
    5972:	bf28      	it	cs
    5974:	eba0 10c1 	subcs.w	r0, r0, r1, lsl #7
    5978:	ebb0 1f81 	cmp.w	r0, r1, lsl #6
    597c:	bf00      	nop
    597e:	eb42 0202 	adc.w	r2, r2, r2
    5982:	bf28      	it	cs
    5984:	eba0 1081 	subcs.w	r0, r0, r1, lsl #6
    5988:	ebb0 1f41 	cmp.w	r0, r1, lsl #5
    598c:	bf00      	nop
    598e:	eb42 0202 	adc.w	r2, r2, r2
    5992:	bf28      	it	cs
    5994:	eba0 1041 	subcs.w	r0, r0, r1, lsl #5
    5998:	ebb0 1f01 	cmp.w	r0, r1, lsl #4
    599c:	bf00      	nop
    599e:	eb42 0202 	adc.w	r2, r2, r2
    59a2:	bf28      	it	cs
    59a4:	eba0 1001 	subcs.w	r0, r0, r1, lsl #4
    59a8:	ebb0 0fc1 	cmp.w	r0, r1, lsl #3
    59ac:	bf00      	nop
    59ae:	eb42 0202 	adc.w	r2, r2, r2
    59b2:	bf28      	it	cs
    59b4:	eba0 00c1 	subcs.w	r0, r0, r1, lsl #3
    59b8:	ebb0 0f81 	cmp.w	r0, r1, lsl #2
    59bc:	bf00      	nop
    59be:	eb42 0202 	adc.w	r2, r2, r2
    59c2:	bf28      	it	cs
    59c4:	eba0 0081 	subcs.w	r0, r0, r1, lsl #2
    59c8:	ebb0 0f41 	cmp.w	r0, r1, lsl #1
    59cc:	bf00      	nop
    59ce:	eb42 0202 	adc.w	r2, r2, r2
    59d2:	bf28      	it	cs
    59d4:	eba0 0041 	subcs.w	r0, r0, r1, lsl #1
    59d8:	ebb0 0f01 	cmp.w	r0, r1
    59dc:	bf00      	nop
    59de:	eb42 0202 	adc.w	r2, r2, r2
    59e2:	bf28      	it	cs
    59e4:	eba0 0001 	subcs.w	r0, r0, r1
    59e8:	4610      	mov	r0, r2
    59ea:	4770      	bx	lr
    59ec:	bf0c      	ite	eq
    59ee:	2001      	moveq	r0, #1
    59f0:	2000      	movne	r0, #0
    59f2:	4770      	bx	lr
    59f4:	fab1 f281 	clz	r2, r1
    59f8:	f1c2 021f 	rsb	r2, r2, #31
    59fc:	fa20 f002 	lsr.w	r0, r0, r2
    5a00:	4770      	bx	lr
    5a02:	b108      	cbz	r0, 5a08 <__udivsi3+0x258>
    5a04:	f04f 30ff 	mov.w	r0, #4294967295	@ 0xffffffff
    5a08:	f000 b80e 	b.w	5a28 <__aeabi_idiv0>

00005a0c <__aeabi_uidivmod>:
    5a0c:	2900      	cmp	r1, #0
    5a0e:	d0f8      	beq.n	5a02 <__udivsi3+0x252>
    5a10:	e92d 4003 	stmdb	sp!, {r0, r1, lr}
    5a14:	f7ff fecc 	bl	57b0 <__udivsi3>
    5a18:	e8bd 4006 	ldmia.w	sp!, {r1, r2, lr}
    5a1c:	fb02 f300 	mul.w	r3, r2, r0
    5a20:	eba1 0103 	sub.w	r1, r1, r3
    5a24:	4770      	bx	lr
    5a26:	bf00      	nop

00005a28 <__aeabi_idiv0>:
    5a28:	4770      	bx	lr
    5a2a:	bf00      	nop

00005a2c <__aeabi_uldivmod>:
    5a2c:	b953      	cbnz	r3, 5a44 <__aeabi_uldivmod+0x18>
    5a2e:	b94a      	cbnz	r2, 5a44 <__aeabi_uldivmod+0x18>
    5a30:	2900      	cmp	r1, #0
    5a32:	bf08      	it	eq
    5a34:	2800      	cmpeq	r0, #0
    5a36:	bf1c      	itt	ne
    5a38:	f04f 31ff 	movne.w	r1, #4294967295	@ 0xffffffff
    5a3c:	f04f 30ff 	movne.w	r0, #4294967295	@ 0xffffffff
    5a40:	f7ff bff2 	b.w	5a28 <__aeabi_idiv0>
    5a44:	f1ad 0c08 	sub.w	ip, sp, #8
    5a48:	e96d ce04 	strd	ip, lr, [sp, #-16]!
    5a4c:	f000 f806 	bl	5a5c <__udivmoddi4>
    5a50:	f8dd e004 	ldr.w	lr, [sp, #4]
    5a54:	e9dd 2302 	ldrd	r2, r3, [sp, #8]
    5a58:	b004      	add	sp, #16
    5a5a:	4770      	bx	lr

00005a5c <__udivmoddi4>:
    5a5c:	e92d 43f0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, lr}
    5a60:	4290      	cmp	r0, r2
    5a62:	460d      	mov	r5, r1
    5a64:	eb75 0103 	sbcs.w	r1, r5, r3
    5a68:	4604      	mov	r4, r0
    5a6a:	bf38      	it	cc
    5a6c:	2000      	movcc	r0, #0
    5a6e:	9f07      	ldr	r7, [sp, #28]
    5a70:	bf38      	it	cc
    5a72:	4601      	movcc	r1, r0
    5a74:	d364      	bcc.n	5b40 <__udivmoddi4+0xe4>
    5a76:	fab3 f683 	clz	r6, r3
    5a7a:	2b00      	cmp	r3, #0
    5a7c:	d069      	beq.n	5b52 <__udivmoddi4+0xf6>
    5a7e:	fab5 f185 	clz	r1, r5
    5a82:	2d00      	cmp	r5, #0
    5a84:	d061      	beq.n	5b4a <__udivmoddi4+0xee>
    5a86:	1a76      	subs	r6, r6, r1
    5a88:	f1a6 0c20 	sub.w	ip, r6, #32
    5a8c:	f1c6 0e20 	rsb	lr, r6, #32
    5a90:	40b3      	lsls	r3, r6
    5a92:	fa02 f10c 	lsl.w	r1, r2, ip
    5a96:	fa02 f806 	lsl.w	r8, r2, r6
    5a9a:	430b      	orrs	r3, r1
    5a9c:	fa22 f20e 	lsr.w	r2, r2, lr
    5aa0:	4544      	cmp	r4, r8
    5aa2:	ea43 0302 	orr.w	r3, r3, r2
    5aa6:	eb75 0203 	sbcs.w	r2, r5, r3
    5aaa:	bf3c      	itt	cc
    5aac:	2000      	movcc	r0, #0
    5aae:	4601      	movcc	r1, r0
    5ab0:	d30a      	bcc.n	5ac8 <__udivmoddi4+0x6c>
    5ab2:	2001      	movs	r0, #1
    5ab4:	ebb4 0408 	subs.w	r4, r4, r8
    5ab8:	eb65 0503 	sbc.w	r5, r5, r3
    5abc:	fa00 f10c 	lsl.w	r1, r0, ip
    5ac0:	fa20 f20e 	lsr.w	r2, r0, lr
    5ac4:	4311      	orrs	r1, r2
    5ac6:	40b0      	lsls	r0, r6
    5ac8:	b3d6      	cbz	r6, 5b40 <__udivmoddi4+0xe4>
    5aca:	ea4f 0258 	mov.w	r2, r8, lsr #1
    5ace:	46b0      	mov	r8, r6
    5ad0:	ea42 72c3 	orr.w	r2, r2, r3, lsl #31
    5ad4:	085b      	lsrs	r3, r3, #1
    5ad6:	e00a      	b.n	5aee <__udivmoddi4+0x92>
    5ad8:	1aa4      	subs	r4, r4, r2
    5ada:	eb65 0503 	sbc.w	r5, r5, r3
    5ade:	1924      	adds	r4, r4, r4
    5ae0:	416d      	adcs	r5, r5
    5ae2:	3401      	adds	r4, #1
    5ae4:	f145 0500 	adc.w	r5, r5, #0
    5ae8:	f1b8 0801 	subs.w	r8, r8, #1
    5aec:	d008      	beq.n	5b00 <__udivmoddi4+0xa4>
    5aee:	4294      	cmp	r4, r2
    5af0:	eb75 0903 	sbcs.w	r9, r5, r3
    5af4:	d2f0      	bcs.n	5ad8 <__udivmoddi4+0x7c>
    5af6:	1924      	adds	r4, r4, r4
    5af8:	416d      	adcs	r5, r5
    5afa:	f1b8 0801 	subs.w	r8, r8, #1
    5afe:	d1f6      	bne.n	5aee <__udivmoddi4+0x92>
    5b00:	1900      	adds	r0, r0, r4
    5b02:	fa05 fe0e 	lsl.w	lr, r5, lr
    5b06:	fa24 f406 	lsr.w	r4, r4, r6
    5b0a:	eb41 0105 	adc.w	r1, r1, r5
    5b0e:	fa25 fc0c 	lsr.w	ip, r5, ip
    5b12:	ea44 040e 	orr.w	r4, r4, lr
    5b16:	ea44 040c 	orr.w	r4, r4, ip
    5b1a:	40f5      	lsrs	r5, r6
    5b1c:	f1a6 0c20 	sub.w	ip, r6, #32
    5b20:	f1c6 0320 	rsb	r3, r6, #32
    5b24:	fa05 f206 	lsl.w	r2, r5, r6
    5b28:	fa04 fc0c 	lsl.w	ip, r4, ip
    5b2c:	fa24 f303 	lsr.w	r3, r4, r3
    5b30:	ea42 020c 	orr.w	r2, r2, ip
    5b34:	431a      	orrs	r2, r3
    5b36:	fa04 f306 	lsl.w	r3, r4, r6
    5b3a:	1ac0      	subs	r0, r0, r3
    5b3c:	eb61 0102 	sbc.w	r1, r1, r2
    5b40:	b10f      	cbz	r7, 5b46 <__udivmoddi4+0xea>
    5b42:	e9c7 4500 	strd	r4, r5, [r7]
    5b46:	e8bd 83f0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, pc}
    5b4a:	fab4 f184 	clz	r1, r4
    5b4e:	3120      	adds	r1, #32
    5b50:	e799      	b.n	5a86 <__udivmoddi4+0x2a>
    5b52:	fab2 f682 	clz	r6, r2
    5b56:	fab5 f185 	clz	r1, r5
    5b5a:	3620      	adds	r6, #32
    5b5c:	2d00      	cmp	r5, #0
    5b5e:	d192      	bne.n	5a86 <__udivmoddi4+0x2a>
    5b60:	e7f3      	b.n	5b4a <__udivmoddi4+0xee>
    5b62:	bf00      	nop

00005b64 <exit>:
    5b64:	b508      	push	{r3, lr}
    5b66:	2100      	movs	r1, #0
    5b68:	4604      	mov	r4, r0
    5b6a:	f000 fc15 	bl	6398 <__call_exitprocs>
    5b6e:	f241 536c 	movw	r3, #5484	@ 0x156c
    5b72:	f2c0 0301 	movt	r3, #1
    5b76:	681b      	ldr	r3, [r3, #0]
    5b78:	b103      	cbz	r3, 5b7c <exit+0x18>
    5b7a:	4798      	blx	r3
    5b7c:	4620      	mov	r0, r4
    5b7e:	f000 ec64 	blx	6448 <_exit>
    5b82:	bf00      	nop

00005b84 <memset>:
    5b84:	b530      	push	{r4, r5, lr}
    5b86:	0783      	lsls	r3, r0, #30
    5b88:	d04b      	beq.n	5c22 <memset+0x9e>
    5b8a:	1e54      	subs	r4, r2, #1
    5b8c:	2a00      	cmp	r2, #0
    5b8e:	d043      	beq.n	5c18 <memset+0x94>
    5b90:	b2ca      	uxtb	r2, r1
    5b92:	4603      	mov	r3, r0
    5b94:	e001      	b.n	5b9a <memset+0x16>
    5b96:	3c01      	subs	r4, #1
    5b98:	d33e      	bcc.n	5c18 <memset+0x94>
    5b9a:	f803 2b01 	strb.w	r2, [r3], #1
    5b9e:	079d      	lsls	r5, r3, #30
    5ba0:	d1f9      	bne.n	5b96 <memset+0x12>
    5ba2:	2c03      	cmp	r4, #3
    5ba4:	d931      	bls.n	5c0a <memset+0x86>
    5ba6:	b2cd      	uxtb	r5, r1
    5ba8:	f04f 3201 	mov.w	r2, #16843009	@ 0x1010101
    5bac:	2c0f      	cmp	r4, #15
    5bae:	fb02 f505 	mul.w	r5, r2, r5
    5bb2:	d939      	bls.n	5c28 <memset+0xa4>
    5bb4:	f1a4 0210 	sub.w	r2, r4, #16
    5bb8:	f103 0c10 	add.w	ip, r3, #16
    5bbc:	f022 0e0f 	bic.w	lr, r2, #15
    5bc0:	44f4      	add	ip, lr
    5bc2:	ea4f 1e12 	mov.w	lr, r2, lsr #4
    5bc6:	461a      	mov	r2, r3
    5bc8:	e9c2 5500 	strd	r5, r5, [r2]
    5bcc:	e9c2 5502 	strd	r5, r5, [r2, #8]
    5bd0:	3210      	adds	r2, #16
    5bd2:	4562      	cmp	r2, ip
    5bd4:	d1f8      	bne.n	5bc8 <memset+0x44>
    5bd6:	f10e 0201 	add.w	r2, lr, #1
    5bda:	f014 0f0c 	tst.w	r4, #12
    5bde:	f004 0e0f 	and.w	lr, r4, #15
    5be2:	eb03 1302 	add.w	r3, r3, r2, lsl #4
    5be6:	d018      	beq.n	5c1a <memset+0x96>
    5be8:	461a      	mov	r2, r3
    5bea:	eb03 0c0e 	add.w	ip, r3, lr
    5bee:	f842 5b04 	str.w	r5, [r2], #4
    5bf2:	ebac 0402 	sub.w	r4, ip, r2
    5bf6:	2c03      	cmp	r4, #3
    5bf8:	d8f9      	bhi.n	5bee <memset+0x6a>
    5bfa:	f1ae 0204 	sub.w	r2, lr, #4
    5bfe:	f00e 0403 	and.w	r4, lr, #3
    5c02:	f022 0203 	bic.w	r2, r2, #3
    5c06:	3204      	adds	r2, #4
    5c08:	4413      	add	r3, r2
    5c0a:	b12c      	cbz	r4, 5c18 <memset+0x94>
    5c0c:	b2c9      	uxtb	r1, r1
    5c0e:	441c      	add	r4, r3
    5c10:	f803 1b01 	strb.w	r1, [r3], #1
    5c14:	42a3      	cmp	r3, r4
    5c16:	d1fb      	bne.n	5c10 <memset+0x8c>
    5c18:	bd30      	pop	{r4, r5, pc}
    5c1a:	4674      	mov	r4, lr
    5c1c:	2c00      	cmp	r4, #0
    5c1e:	d1f5      	bne.n	5c0c <memset+0x88>
    5c20:	e7fa      	b.n	5c18 <memset+0x94>
    5c22:	4603      	mov	r3, r0
    5c24:	4614      	mov	r4, r2
    5c26:	e7bc      	b.n	5ba2 <memset+0x1e>
    5c28:	46a6      	mov	lr, r4
    5c2a:	e7dd      	b.n	5be8 <memset+0x64>

00005c2c <__libc_init_array>:
    5c2c:	b570      	push	{r4, r5, r6, lr}
    5c2e:	f240 0308 	movw	r3, #8
    5c32:	f2c0 0301 	movt	r3, #1
    5c36:	f240 0508 	movw	r5, #8
    5c3a:	f2c0 0501 	movt	r5, #1
    5c3e:	1b5e      	subs	r6, r3, r5
    5c40:	42ab      	cmp	r3, r5
    5c42:	d007      	beq.n	5c54 <__libc_init_array+0x28>
    5c44:	10b6      	asrs	r6, r6, #2
    5c46:	2400      	movs	r4, #0
    5c48:	f855 3b04 	ldr.w	r3, [r5], #4
    5c4c:	3401      	adds	r4, #1
    5c4e:	4798      	blx	r3
    5c50:	42a6      	cmp	r6, r4
    5c52:	d8f9      	bhi.n	5c48 <__libc_init_array+0x1c>
    5c54:	f000 fd68 	bl	6728 <_init>
    5c58:	f240 0508 	movw	r5, #8
    5c5c:	f2c0 0501 	movt	r5, #1
    5c60:	f240 030c 	movw	r3, #12
    5c64:	f2c0 0301 	movt	r3, #1
    5c68:	1b5e      	subs	r6, r3, r5
    5c6a:	42ab      	cmp	r3, r5
    5c6c:	ea4f 06a6 	mov.w	r6, r6, asr #2
    5c70:	d006      	beq.n	5c80 <__libc_init_array+0x54>
    5c72:	2400      	movs	r4, #0
    5c74:	f855 3b04 	ldr.w	r3, [r5], #4
    5c78:	3401      	adds	r4, #1
    5c7a:	4798      	blx	r3
    5c7c:	42a6      	cmp	r6, r4
    5c7e:	d8f9      	bhi.n	5c74 <__libc_init_array+0x48>
    5c80:	bd70      	pop	{r4, r5, r6, pc}
    5c82:	bf00      	nop

00005c84 <__libc_fini_array>:
    5c84:	b538      	push	{r3, r4, r5, lr}
    5c86:	f240 0510 	movw	r5, #16
    5c8a:	f2c0 0501 	movt	r5, #1
    5c8e:	f240 040c 	movw	r4, #12
    5c92:	f2c0 0401 	movt	r4, #1
    5c96:	1b2c      	subs	r4, r5, r4
    5c98:	10a4      	asrs	r4, r4, #2
    5c9a:	d005      	beq.n	5ca8 <__libc_fini_array+0x24>
    5c9c:	f855 3d04 	ldr.w	r3, [r5, #-4]!
    5ca0:	3c01      	subs	r4, #1
    5ca2:	4798      	blx	r3
    5ca4:	2c00      	cmp	r4, #0
    5ca6:	d1f9      	bne.n	5c9c <__libc_fini_array+0x18>
    5ca8:	e8bd 4038 	ldmia.w	sp!, {r3, r4, r5, lr}
    5cac:	f000 bd42 	b.w	6734 <_fini>
	...

00005cc0 <memcpy>:
    5cc0:	e1a0c000 	mov	ip, r0
    5cc4:	e3520040 	cmp	r2, #64	@ 0x40
    5cc8:	aa000028 	bge	5d70 <memcpy+0xb0>
    5ccc:	e202303c 	and	r3, r2, #60	@ 0x3c
    5cd0:	e08cc003 	add	ip, ip, r3
    5cd4:	e0811003 	add	r1, r1, r3
    5cd8:	e263303a 	rsb	r3, r3, #58	@ 0x3a
    5cdc:	e08ff083 	add	pc, pc, r3, lsl #1
    5ce0:	e511303c 	ldr	r3, [r1, #-60]	@ 0xffffffc4
    5ce4:	e50c303c 	str	r3, [ip, #-60]	@ 0xffffffc4
    5ce8:	e5113038 	ldr	r3, [r1, #-56]	@ 0xffffffc8
    5cec:	e50c3038 	str	r3, [ip, #-56]	@ 0xffffffc8
    5cf0:	e5113034 	ldr	r3, [r1, #-52]	@ 0xffffffcc
    5cf4:	e50c3034 	str	r3, [ip, #-52]	@ 0xffffffcc
    5cf8:	e5113030 	ldr	r3, [r1, #-48]	@ 0xffffffd0
    5cfc:	e50c3030 	str	r3, [ip, #-48]	@ 0xffffffd0
    5d00:	e511302c 	ldr	r3, [r1, #-44]	@ 0xffffffd4
    5d04:	e50c302c 	str	r3, [ip, #-44]	@ 0xffffffd4
    5d08:	e5113028 	ldr	r3, [r1, #-40]	@ 0xffffffd8
    5d0c:	e50c3028 	str	r3, [ip, #-40]	@ 0xffffffd8
    5d10:	e5113024 	ldr	r3, [r1, #-36]	@ 0xffffffdc
    5d14:	e50c3024 	str	r3, [ip, #-36]	@ 0xffffffdc
    5d18:	e5113020 	ldr	r3, [r1, #-32]	@ 0xffffffe0
    5d1c:	e50c3020 	str	r3, [ip, #-32]	@ 0xffffffe0
    5d20:	e511301c 	ldr	r3, [r1, #-28]	@ 0xffffffe4
    5d24:	e50c301c 	str	r3, [ip, #-28]	@ 0xffffffe4
    5d28:	e5113018 	ldr	r3, [r1, #-24]	@ 0xffffffe8
    5d2c:	e50c3018 	str	r3, [ip, #-24]	@ 0xffffffe8
    5d30:	e5113014 	ldr	r3, [r1, #-20]	@ 0xffffffec
    5d34:	e50c3014 	str	r3, [ip, #-20]	@ 0xffffffec
    5d38:	e5113010 	ldr	r3, [r1, #-16]
    5d3c:	e50c3010 	str	r3, [ip, #-16]
    5d40:	e511300c 	ldr	r3, [r1, #-12]
    5d44:	e50c300c 	str	r3, [ip, #-12]
    5d48:	e5113008 	ldr	r3, [r1, #-8]
    5d4c:	e50c3008 	str	r3, [ip, #-8]
    5d50:	e5113004 	ldr	r3, [r1, #-4]
    5d54:	e50c3004 	str	r3, [ip, #-4]
    5d58:	e1b02f82 	lsls	r2, r2, #31
    5d5c:	20d130b2 	ldrhcs	r3, [r1], #2
    5d60:	15d11000 	ldrbne	r1, [r1]
    5d64:	20cc30b2 	strhcs	r3, [ip], #2
    5d68:	15cc1000 	strbne	r1, [ip]
    5d6c:	e12fff1e 	bx	lr
    5d70:	e52da020 	str	sl, [sp, #-32]!	@ 0xffffffe0
    5d74:	e201a007 	and	sl, r1, #7
    5d78:	e20c3007 	and	r3, ip, #7
    5d7c:	e153000a 	cmp	r3, sl
    5d80:	1a0000f1 	bne	614c <_STACK_SIZE+0x14c>
    5d84:	eeb00a40 	vmov.f32	s0, s0
    5d88:	e1b0ae8c 	lsls	sl, ip, #29
    5d8c:	0a000008 	beq	5db4 <memcpy+0xf4>
    5d90:	e27aa000 	rsbs	sl, sl, #0
    5d94:	e0422eaa 	sub	r2, r2, sl, lsr #29
    5d98:	44913004 	ldrmi	r3, [r1], #4
    5d9c:	448c3004 	strmi	r3, [ip], #4
    5da0:	e1b0a10a 	lsls	sl, sl, #2
    5da4:	20d130b2 	ldrhcs	r3, [r1], #2
    5da8:	14d1a001 	ldrbne	sl, [r1], #1
    5dac:	20cc30b2 	strhcs	r3, [ip], #2
    5db0:	14cca001 	strbne	sl, [ip], #1
    5db4:	e252a040 	subs	sl, r2, #64	@ 0x40
    5db8:	ba000017 	blt	5e1c <memcpy+0x15c>
    5dbc:	e35a0c02 	cmp	sl, #512	@ 0x200
    5dc0:	aa000032 	bge	5e90 <memcpy+0x1d0>
    5dc4:	ed910b00 	vldr	d0, [r1]
    5dc8:	e25aa040 	subs	sl, sl, #64	@ 0x40
    5dcc:	ed911b02 	vldr	d1, [r1, #8]
    5dd0:	ed8c0b00 	vstr	d0, [ip]
    5dd4:	ed910b04 	vldr	d0, [r1, #16]
    5dd8:	ed8c1b02 	vstr	d1, [ip, #8]
    5ddc:	ed911b06 	vldr	d1, [r1, #24]
    5de0:	ed8c0b04 	vstr	d0, [ip, #16]
    5de4:	ed910b08 	vldr	d0, [r1, #32]
    5de8:	ed8c1b06 	vstr	d1, [ip, #24]
    5dec:	ed911b0a 	vldr	d1, [r1, #40]	@ 0x28
    5df0:	ed8c0b08 	vstr	d0, [ip, #32]
    5df4:	ed910b0c 	vldr	d0, [r1, #48]	@ 0x30
    5df8:	ed8c1b0a 	vstr	d1, [ip, #40]	@ 0x28
    5dfc:	ed911b0e 	vldr	d1, [r1, #56]	@ 0x38
    5e00:	ed8c0b0c 	vstr	d0, [ip, #48]	@ 0x30
    5e04:	e2811040 	add	r1, r1, #64	@ 0x40
    5e08:	ed8c1b0e 	vstr	d1, [ip, #56]	@ 0x38
    5e0c:	e28cc040 	add	ip, ip, #64	@ 0x40
    5e10:	aaffffeb 	bge	5dc4 <memcpy+0x104>
    5e14:	e31a003f 	tst	sl, #63	@ 0x3f
    5e18:	0a00001a 	beq	5e88 <memcpy+0x1c8>
    5e1c:	e20a3038 	and	r3, sl, #56	@ 0x38
    5e20:	e08cc003 	add	ip, ip, r3
    5e24:	e0811003 	add	r1, r1, r3
    5e28:	e2633034 	rsb	r3, r3, #52	@ 0x34
    5e2c:	e08ff003 	add	pc, pc, r3
    5e30:	ed110b0e 	vldr	d0, [r1, #-56]	@ 0xffffffc8
    5e34:	ed0c0b0e 	vstr	d0, [ip, #-56]	@ 0xffffffc8
    5e38:	ed110b0c 	vldr	d0, [r1, #-48]	@ 0xffffffd0
    5e3c:	ed0c0b0c 	vstr	d0, [ip, #-48]	@ 0xffffffd0
    5e40:	ed110b0a 	vldr	d0, [r1, #-40]	@ 0xffffffd8
    5e44:	ed0c0b0a 	vstr	d0, [ip, #-40]	@ 0xffffffd8
    5e48:	ed110b08 	vldr	d0, [r1, #-32]	@ 0xffffffe0
    5e4c:	ed0c0b08 	vstr	d0, [ip, #-32]	@ 0xffffffe0
    5e50:	ed110b06 	vldr	d0, [r1, #-24]	@ 0xffffffe8
    5e54:	ed0c0b06 	vstr	d0, [ip, #-24]	@ 0xffffffe8
    5e58:	ed110b04 	vldr	d0, [r1, #-16]
    5e5c:	ed0c0b04 	vstr	d0, [ip, #-16]
    5e60:	ed110b02 	vldr	d0, [r1, #-8]
    5e64:	ed0c0b02 	vstr	d0, [ip, #-8]
    5e68:	e31a0004 	tst	sl, #4
    5e6c:	14913004 	ldrne	r3, [r1], #4
    5e70:	148c3004 	strne	r3, [ip], #4
    5e74:	e1b0af8a 	lsls	sl, sl, #31
    5e78:	20d130b2 	ldrhcs	r3, [r1], #2
    5e7c:	15d1a000 	ldrbne	sl, [r1]
    5e80:	20cc30b2 	strhcs	r3, [ip], #2
    5e84:	15cca000 	strbne	sl, [ip]
    5e88:	e49da020 	ldr	sl, [sp], #32
    5e8c:	e12fff1e 	bx	lr
    5e90:	ed913b00 	vldr	d3, [r1]
    5e94:	ed914b10 	vldr	d4, [r1, #64]	@ 0x40
    5e98:	ed915b20 	vldr	d5, [r1, #128]	@ 0x80
    5e9c:	ed916b30 	vldr	d6, [r1, #192]	@ 0xc0
    5ea0:	ed917b40 	vldr	d7, [r1, #256]	@ 0x100
    5ea4:	ed910b02 	vldr	d0, [r1, #8]
    5ea8:	ed911b04 	vldr	d1, [r1, #16]
    5eac:	ed912b06 	vldr	d2, [r1, #24]
    5eb0:	e2811020 	add	r1, r1, #32
    5eb4:	e25aad0a 	subs	sl, sl, #640	@ 0x280
    5eb8:	ba000055 	blt	6014 <_STACK_SIZE+0x14>
    5ebc:	ed8c3b00 	vstr	d3, [ip]
    5ec0:	ed913b00 	vldr	d3, [r1]
    5ec4:	ed8c0b02 	vstr	d0, [ip, #8]
    5ec8:	ed910b02 	vldr	d0, [r1, #8]
    5ecc:	ed8c1b04 	vstr	d1, [ip, #16]
    5ed0:	ed911b04 	vldr	d1, [r1, #16]
    5ed4:	ed8c2b06 	vstr	d2, [ip, #24]
    5ed8:	ed912b06 	vldr	d2, [r1, #24]
    5edc:	ed8c3b08 	vstr	d3, [ip, #32]
    5ee0:	ed913b48 	vldr	d3, [r1, #288]	@ 0x120
    5ee4:	ed8c0b0a 	vstr	d0, [ip, #40]	@ 0x28
    5ee8:	ed910b0a 	vldr	d0, [r1, #40]	@ 0x28
    5eec:	ed8c1b0c 	vstr	d1, [ip, #48]	@ 0x30
    5ef0:	ed911b0c 	vldr	d1, [r1, #48]	@ 0x30
    5ef4:	ed8c2b0e 	vstr	d2, [ip, #56]	@ 0x38
    5ef8:	ed912b0e 	vldr	d2, [r1, #56]	@ 0x38
    5efc:	ed8c4b10 	vstr	d4, [ip, #64]	@ 0x40
    5f00:	ed914b10 	vldr	d4, [r1, #64]	@ 0x40
    5f04:	ed8c0b12 	vstr	d0, [ip, #72]	@ 0x48
    5f08:	ed910b12 	vldr	d0, [r1, #72]	@ 0x48
    5f0c:	ed8c1b14 	vstr	d1, [ip, #80]	@ 0x50
    5f10:	ed911b14 	vldr	d1, [r1, #80]	@ 0x50
    5f14:	ed8c2b16 	vstr	d2, [ip, #88]	@ 0x58
    5f18:	ed912b16 	vldr	d2, [r1, #88]	@ 0x58
    5f1c:	ed8c4b18 	vstr	d4, [ip, #96]	@ 0x60
    5f20:	ed914b58 	vldr	d4, [r1, #352]	@ 0x160
    5f24:	ed8c0b1a 	vstr	d0, [ip, #104]	@ 0x68
    5f28:	ed910b1a 	vldr	d0, [r1, #104]	@ 0x68
    5f2c:	ed8c1b1c 	vstr	d1, [ip, #112]	@ 0x70
    5f30:	ed911b1c 	vldr	d1, [r1, #112]	@ 0x70
    5f34:	ed8c2b1e 	vstr	d2, [ip, #120]	@ 0x78
    5f38:	ed912b1e 	vldr	d2, [r1, #120]	@ 0x78
    5f3c:	ed8c5b20 	vstr	d5, [ip, #128]	@ 0x80
    5f40:	ed915b20 	vldr	d5, [r1, #128]	@ 0x80
    5f44:	ed8c0b22 	vstr	d0, [ip, #136]	@ 0x88
    5f48:	ed910b22 	vldr	d0, [r1, #136]	@ 0x88
    5f4c:	ed8c1b24 	vstr	d1, [ip, #144]	@ 0x90
    5f50:	ed911b24 	vldr	d1, [r1, #144]	@ 0x90
    5f54:	ed8c2b26 	vstr	d2, [ip, #152]	@ 0x98
    5f58:	ed912b26 	vldr	d2, [r1, #152]	@ 0x98
    5f5c:	ed8c5b28 	vstr	d5, [ip, #160]	@ 0xa0
    5f60:	ed915b68 	vldr	d5, [r1, #416]	@ 0x1a0
    5f64:	ed8c0b2a 	vstr	d0, [ip, #168]	@ 0xa8
    5f68:	ed910b2a 	vldr	d0, [r1, #168]	@ 0xa8
    5f6c:	ed8c1b2c 	vstr	d1, [ip, #176]	@ 0xb0
    5f70:	ed911b2c 	vldr	d1, [r1, #176]	@ 0xb0
    5f74:	ed8c2b2e 	vstr	d2, [ip, #184]	@ 0xb8
    5f78:	ed912b2e 	vldr	d2, [r1, #184]	@ 0xb8
    5f7c:	e28cc0c0 	add	ip, ip, #192	@ 0xc0
    5f80:	e28110c0 	add	r1, r1, #192	@ 0xc0
    5f84:	ed8c6b00 	vstr	d6, [ip]
    5f88:	ed916b00 	vldr	d6, [r1]
    5f8c:	ed8c0b02 	vstr	d0, [ip, #8]
    5f90:	ed910b02 	vldr	d0, [r1, #8]
    5f94:	ed8c1b04 	vstr	d1, [ip, #16]
    5f98:	ed911b04 	vldr	d1, [r1, #16]
    5f9c:	ed8c2b06 	vstr	d2, [ip, #24]
    5fa0:	ed912b06 	vldr	d2, [r1, #24]
    5fa4:	ed8c6b08 	vstr	d6, [ip, #32]
    5fa8:	ed916b48 	vldr	d6, [r1, #288]	@ 0x120
    5fac:	ed8c0b0a 	vstr	d0, [ip, #40]	@ 0x28
    5fb0:	ed910b0a 	vldr	d0, [r1, #40]	@ 0x28
    5fb4:	ed8c1b0c 	vstr	d1, [ip, #48]	@ 0x30
    5fb8:	ed911b0c 	vldr	d1, [r1, #48]	@ 0x30
    5fbc:	ed8c2b0e 	vstr	d2, [ip, #56]	@ 0x38
    5fc0:	ed912b0e 	vldr	d2, [r1, #56]	@ 0x38
    5fc4:	ed8c7b10 	vstr	d7, [ip, #64]	@ 0x40
    5fc8:	ed917b10 	vldr	d7, [r1, #64]	@ 0x40
    5fcc:	ed8c0b12 	vstr	d0, [ip, #72]	@ 0x48
    5fd0:	ed910b12 	vldr	d0, [r1, #72]	@ 0x48
    5fd4:	ed8c1b14 	vstr	d1, [ip, #80]	@ 0x50
    5fd8:	ed911b14 	vldr	d1, [r1, #80]	@ 0x50
    5fdc:	ed8c2b16 	vstr	d2, [ip, #88]	@ 0x58
    5fe0:	ed912b16 	vldr	d2, [r1, #88]	@ 0x58
    5fe4:	ed8c7b18 	vstr	d7, [ip, #96]	@ 0x60
    5fe8:	ed917b58 	vldr	d7, [r1, #352]	@ 0x160
    5fec:	ed8c0b1a 	vstr	d0, [ip, #104]	@ 0x68
    5ff0:	ed910b1a 	vldr	d0, [r1, #104]	@ 0x68
    5ff4:	ed8c1b1c 	vstr	d1, [ip, #112]	@ 0x70
    5ff8:	ed911b1c 	vldr	d1, [r1, #112]	@ 0x70
    5ffc:	ed8c2b1e 	vstr	d2, [ip, #120]	@ 0x78
    6000:	ed912b1e 	vldr	d2, [r1, #120]	@ 0x78
    6004:	e28cc080 	add	ip, ip, #128	@ 0x80
    6008:	e2811080 	add	r1, r1, #128	@ 0x80
    600c:	e25aad05 	subs	sl, sl, #320	@ 0x140
    6010:	aaffffa9 	bge	5ebc <memcpy+0x1fc>
    6014:	ed8c3b00 	vstr	d3, [ip]
    6018:	ed913b00 	vldr	d3, [r1]
    601c:	ed8c0b02 	vstr	d0, [ip, #8]
    6020:	ed910b02 	vldr	d0, [r1, #8]
    6024:	ed8c1b04 	vstr	d1, [ip, #16]
    6028:	ed911b04 	vldr	d1, [r1, #16]
    602c:	ed8c2b06 	vstr	d2, [ip, #24]
    6030:	ed912b06 	vldr	d2, [r1, #24]
    6034:	ed8c3b08 	vstr	d3, [ip, #32]
    6038:	ed8c0b0a 	vstr	d0, [ip, #40]	@ 0x28
    603c:	ed910b0a 	vldr	d0, [r1, #40]	@ 0x28
    6040:	ed8c1b0c 	vstr	d1, [ip, #48]	@ 0x30
    6044:	ed911b0c 	vldr	d1, [r1, #48]	@ 0x30
    6048:	ed8c2b0e 	vstr	d2, [ip, #56]	@ 0x38
    604c:	ed912b0e 	vldr	d2, [r1, #56]	@ 0x38
    6050:	ed8c4b10 	vstr	d4, [ip, #64]	@ 0x40
    6054:	ed914b10 	vldr	d4, [r1, #64]	@ 0x40
    6058:	ed8c0b12 	vstr	d0, [ip, #72]	@ 0x48
    605c:	ed910b12 	vldr	d0, [r1, #72]	@ 0x48
    6060:	ed8c1b14 	vstr	d1, [ip, #80]	@ 0x50
    6064:	ed911b14 	vldr	d1, [r1, #80]	@ 0x50
    6068:	ed8c2b16 	vstr	d2, [ip, #88]	@ 0x58
    606c:	ed912b16 	vldr	d2, [r1, #88]	@ 0x58
    6070:	ed8c4b18 	vstr	d4, [ip, #96]	@ 0x60
    6074:	ed8c0b1a 	vstr	d0, [ip, #104]	@ 0x68
    6078:	ed910b1a 	vldr	d0, [r1, #104]	@ 0x68
    607c:	ed8c1b1c 	vstr	d1, [ip, #112]	@ 0x70
    6080:	ed911b1c 	vldr	d1, [r1, #112]	@ 0x70
    6084:	ed8c2b1e 	vstr	d2, [ip, #120]	@ 0x78
    6088:	ed912b1e 	vldr	d2, [r1, #120]	@ 0x78
    608c:	ed8c5b20 	vstr	d5, [ip, #128]	@ 0x80
    6090:	ed915b20 	vldr	d5, [r1, #128]	@ 0x80
    6094:	ed8c0b22 	vstr	d0, [ip, #136]	@ 0x88
    6098:	ed910b22 	vldr	d0, [r1, #136]	@ 0x88
    609c:	ed8c1b24 	vstr	d1, [ip, #144]	@ 0x90
    60a0:	ed911b24 	vldr	d1, [r1, #144]	@ 0x90
    60a4:	ed8c2b26 	vstr	d2, [ip, #152]	@ 0x98
    60a8:	ed912b26 	vldr	d2, [r1, #152]	@ 0x98
    60ac:	ed8c5b28 	vstr	d5, [ip, #160]	@ 0xa0
    60b0:	ed8c0b2a 	vstr	d0, [ip, #168]	@ 0xa8
    60b4:	ed910b2a 	vldr	d0, [r1, #168]	@ 0xa8
    60b8:	ed8c1b2c 	vstr	d1, [ip, #176]	@ 0xb0
    60bc:	ed911b2c 	vldr	d1, [r1, #176]	@ 0xb0
    60c0:	ed8c2b2e 	vstr	d2, [ip, #184]	@ 0xb8
    60c4:	ed912b2e 	vldr	d2, [r1, #184]	@ 0xb8
    60c8:	e28110c0 	add	r1, r1, #192	@ 0xc0
    60cc:	e28cc0c0 	add	ip, ip, #192	@ 0xc0
    60d0:	ed8c6b00 	vstr	d6, [ip]
    60d4:	ed916b00 	vldr	d6, [r1]
    60d8:	ed8c0b02 	vstr	d0, [ip, #8]
    60dc:	ed910b02 	vldr	d0, [r1, #8]
    60e0:	ed8c1b04 	vstr	d1, [ip, #16]
    60e4:	ed911b04 	vldr	d1, [r1, #16]
    60e8:	ed8c2b06 	vstr	d2, [ip, #24]
    60ec:	ed912b06 	vldr	d2, [r1, #24]
    60f0:	ed8c6b08 	vstr	d6, [ip, #32]
    60f4:	ed8c0b0a 	vstr	d0, [ip, #40]	@ 0x28
    60f8:	ed910b0a 	vldr	d0, [r1, #40]	@ 0x28
    60fc:	ed8c1b0c 	vstr	d1, [ip, #48]	@ 0x30
    6100:	ed911b0c 	vldr	d1, [r1, #48]	@ 0x30
    6104:	ed8c2b0e 	vstr	d2, [ip, #56]	@ 0x38
    6108:	ed912b0e 	vldr	d2, [r1, #56]	@ 0x38
    610c:	ed8c7b10 	vstr	d7, [ip, #64]	@ 0x40
    6110:	ed917b10 	vldr	d7, [r1, #64]	@ 0x40
    6114:	ed8c0b12 	vstr	d0, [ip, #72]	@ 0x48
    6118:	ed910b12 	vldr	d0, [r1, #72]	@ 0x48
    611c:	ed8c1b14 	vstr	d1, [ip, #80]	@ 0x50
    6120:	ed911b14 	vldr	d1, [r1, #80]	@ 0x50
    6124:	ed8c2b16 	vstr	d2, [ip, #88]	@ 0x58
    6128:	ed912b16 	vldr	d2, [r1, #88]	@ 0x58
    612c:	ed8c7b18 	vstr	d7, [ip, #96]	@ 0x60
    6130:	e2811060 	add	r1, r1, #96	@ 0x60
    6134:	ed8c0b1a 	vstr	d0, [ip, #104]	@ 0x68
    6138:	ed8c1b1c 	vstr	d1, [ip, #112]	@ 0x70
    613c:	ed8c2b1e 	vstr	d2, [ip, #120]	@ 0x78
    6140:	e28cc080 	add	ip, ip, #128	@ 0x80
    6144:	e28aad05 	add	sl, sl, #320	@ 0x140
    6148:	eaffff1d 	b	5dc4 <memcpy+0x104>
    614c:	f5d1f000 	pld	[r1]
    6150:	f5d1f040 	pld	[r1, #64]	@ 0x40
    6154:	e1b0ae8c 	lsls	sl, ip, #29
    6158:	f5d1f080 	pld	[r1, #128]	@ 0x80
    615c:	0a000008 	beq	6184 <_STACK_SIZE+0x184>
    6160:	e27aa000 	rsbs	sl, sl, #0
    6164:	e0422eaa 	sub	r2, r2, sl, lsr #29
    6168:	44913004 	ldrmi	r3, [r1], #4
    616c:	448c3004 	strmi	r3, [ip], #4
    6170:	e1b0a10a 	lsls	sl, sl, #2
    6174:	14d13001 	ldrbne	r3, [r1], #1
    6178:	20d1a0b2 	ldrhcs	sl, [r1], #2
    617c:	14cc3001 	strbne	r3, [ip], #1
    6180:	20cca0b2 	strhcs	sl, [ip], #2
    6184:	f5d1f0c0 	pld	[r1, #192]	@ 0xc0
    6188:	e2522040 	subs	r2, r2, #64	@ 0x40
    618c:	449da020 	ldrmi	sl, [sp], #32
    6190:	4afffecd 	bmi	5ccc <memcpy+0xc>
    6194:	f5d1f100 	pld	[r1, #256]	@ 0x100
    6198:	e2411004 	sub	r1, r1, #4
    619c:	e24cc008 	sub	ip, ip, #8
    61a0:	e252a040 	subs	sl, r2, #64	@ 0x40
    61a4:	e5912004 	ldr	r2, [r1, #4]
    61a8:	e5913008 	ldr	r3, [r1, #8]
    61ac:	e1cd40f8 	strd	r4, [sp, #8]
    61b0:	e591400c 	ldr	r4, [r1, #12]
    61b4:	e5915010 	ldr	r5, [r1, #16]
    61b8:	e1cd61f0 	strd	r6, [sp, #16]
    61bc:	e5916014 	ldr	r6, [r1, #20]
    61c0:	e5917018 	ldr	r7, [r1, #24]
    61c4:	e1cd81f8 	strd	r8, [sp, #24]
    61c8:	e591801c 	ldr	r8, [r1, #28]
    61cc:	e5b19020 	ldr	r9, [r1, #32]!
    61d0:	ea000018 	b	6238 <_STACK_SIZE+0x238>
    61d4:	e1a00000 	nop			@ (mov r0, r0)
    61d8:	e1a00000 	nop			@ (mov r0, r0)
    61dc:	e1a00000 	nop			@ (mov r0, r0)
    61e0:	e1a00000 	nop			@ (mov r0, r0)
    61e4:	e1a00000 	nop			@ (mov r0, r0)
    61e8:	e1a00000 	nop			@ (mov r0, r0)
    61ec:	e1a00000 	nop			@ (mov r0, r0)
    61f0:	e1a00000 	nop			@ (mov r0, r0)
    61f4:	e1a00000 	nop			@ (mov r0, r0)
    61f8:	e1a00000 	nop			@ (mov r0, r0)
    61fc:	e1a00000 	nop			@ (mov r0, r0)
    6200:	f5d1f124 	pld	[r1, #292]	@ 0x124
    6204:	e1cc22f8 	strd	r2, [ip, #40]	@ 0x28
    6208:	e5912024 	ldr	r2, [r1, #36]	@ 0x24
    620c:	e5913028 	ldr	r3, [r1, #40]	@ 0x28
    6210:	e1cc43f0 	strd	r4, [ip, #48]	@ 0x30
    6214:	e591402c 	ldr	r4, [r1, #44]	@ 0x2c
    6218:	e5915030 	ldr	r5, [r1, #48]	@ 0x30
    621c:	e1cc63f8 	strd	r6, [ip, #56]	@ 0x38
    6220:	e5916034 	ldr	r6, [r1, #52]	@ 0x34
    6224:	e5917038 	ldr	r7, [r1, #56]	@ 0x38
    6228:	e1ec84f0 	strd	r8, [ip, #64]!	@ 0x40
    622c:	e591803c 	ldr	r8, [r1, #60]	@ 0x3c
    6230:	e5b19040 	ldr	r9, [r1, #64]!	@ 0x40
    6234:	e25aa040 	subs	sl, sl, #64	@ 0x40
    6238:	e1cc20f8 	strd	r2, [ip, #8]
    623c:	e5912004 	ldr	r2, [r1, #4]
    6240:	e5913008 	ldr	r3, [r1, #8]
    6244:	e1cc41f0 	strd	r4, [ip, #16]
    6248:	e591400c 	ldr	r4, [r1, #12]
    624c:	e5915010 	ldr	r5, [r1, #16]
    6250:	e1cc61f8 	strd	r6, [ip, #24]
    6254:	e5916014 	ldr	r6, [r1, #20]
    6258:	e5917018 	ldr	r7, [r1, #24]
    625c:	e1cc82f0 	strd	r8, [ip, #32]
    6260:	e591801c 	ldr	r8, [r1, #28]
    6264:	e5919020 	ldr	r9, [r1, #32]
    6268:	2affffe4 	bcs	6200 <_STACK_SIZE+0x200>
    626c:	e1cc22f8 	strd	r2, [ip, #40]	@ 0x28
    6270:	e2811024 	add	r1, r1, #36	@ 0x24
    6274:	e1cc43f0 	strd	r4, [ip, #48]	@ 0x30
    6278:	e1cd40d8 	ldrd	r4, [sp, #8]
    627c:	e1cc63f8 	strd	r6, [ip, #56]	@ 0x38
    6280:	e1cd61d0 	ldrd	r6, [sp, #16]
    6284:	e1cc84f0 	strd	r8, [ip, #64]	@ 0x40
    6288:	e1cd81d8 	ldrd	r8, [sp, #24]
    628c:	e28cc048 	add	ip, ip, #72	@ 0x48
    6290:	e21a203f 	ands	r2, sl, #63	@ 0x3f
    6294:	e49da020 	ldr	sl, [sp], #32
    6298:	1afffe8b 	bne	5ccc <memcpy+0xc>
    629c:	e12fff1e 	bx	lr
	...

000062c0 <strlen>:
    62c0:	b430      	push	{r4, r5}
    62c2:	f890 f000 	pld	[r0]
    62c6:	f020 0107 	bic.w	r1, r0, #7
    62ca:	f06f 0c00 	mvn.w	ip, #0
    62ce:	f010 0407 	ands.w	r4, r0, #7
    62d2:	f891 f020 	pld	[r1, #32]
    62d6:	f040 8048 	bne.w	636a <strlen+0xaa>
    62da:	f04f 0400 	mov.w	r4, #0
    62de:	f06f 0007 	mvn.w	r0, #7
    62e2:	e9d1 2300 	ldrd	r2, r3, [r1]
    62e6:	f891 f040 	pld	[r1, #64]	@ 0x40
    62ea:	f100 0008 	add.w	r0, r0, #8
    62ee:	fa82 f24c 	uadd8	r2, r2, ip
    62f2:	faa4 f28c 	sel	r2, r4, ip
    62f6:	fa83 f34c 	uadd8	r3, r3, ip
    62fa:	faa2 f38c 	sel	r3, r2, ip
    62fe:	bb4b      	cbnz	r3, 6354 <strlen+0x94>
    6300:	e9d1 2302 	ldrd	r2, r3, [r1, #8]
    6304:	fa82 f24c 	uadd8	r2, r2, ip
    6308:	f100 0008 	add.w	r0, r0, #8
    630c:	faa4 f28c 	sel	r2, r4, ip
    6310:	fa83 f34c 	uadd8	r3, r3, ip
    6314:	faa2 f38c 	sel	r3, r2, ip
    6318:	b9e3      	cbnz	r3, 6354 <strlen+0x94>
    631a:	e9d1 2304 	ldrd	r2, r3, [r1, #16]
    631e:	fa82 f24c 	uadd8	r2, r2, ip
    6322:	f100 0008 	add.w	r0, r0, #8
    6326:	faa4 f28c 	sel	r2, r4, ip
    632a:	fa83 f34c 	uadd8	r3, r3, ip
    632e:	faa2 f38c 	sel	r3, r2, ip
    6332:	b97b      	cbnz	r3, 6354 <strlen+0x94>
    6334:	e9d1 2306 	ldrd	r2, r3, [r1, #24]
    6338:	f101 0120 	add.w	r1, r1, #32
    633c:	fa82 f24c 	uadd8	r2, r2, ip
    6340:	f100 0008 	add.w	r0, r0, #8
    6344:	faa4 f28c 	sel	r2, r4, ip
    6348:	fa83 f34c 	uadd8	r3, r3, ip
    634c:	faa2 f38c 	sel	r3, r2, ip
    6350:	2b00      	cmp	r3, #0
    6352:	d0c6      	beq.n	62e2 <strlen+0x22>
    6354:	2a00      	cmp	r2, #0
    6356:	bf04      	itt	eq
    6358:	3004      	addeq	r0, #4
    635a:	461a      	moveq	r2, r3
    635c:	ba12      	rev	r2, r2
    635e:	fab2 f282 	clz	r2, r2
    6362:	eb00 00d2 	add.w	r0, r0, r2, lsr #3
    6366:	bc30      	pop	{r4, r5}
    6368:	4770      	bx	lr
    636a:	e9d1 2300 	ldrd	r2, r3, [r1]
    636e:	f004 0503 	and.w	r5, r4, #3
    6372:	f1c4 0000 	rsb	r0, r4, #0
    6376:	ea4f 05c5 	mov.w	r5, r5, lsl #3
    637a:	f014 0f04 	tst.w	r4, #4
    637e:	f891 f040 	pld	[r1, #64]	@ 0x40
    6382:	fa0c f505 	lsl.w	r5, ip, r5
    6386:	ea62 0205 	orn	r2, r2, r5
    638a:	bf1c      	itt	ne
    638c:	ea63 0305 	ornne	r3, r3, r5
    6390:	4662      	movne	r2, ip
    6392:	f04f 0400 	mov.w	r4, #0
    6396:	e7aa      	b.n	62ee <strlen+0x2e>

00006398 <__call_exitprocs>:
    6398:	e92d 4ff0 	stmdb	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, lr}
    639c:	f241 5770 	movw	r7, #5488	@ 0x1570
    63a0:	f2c0 0701 	movt	r7, #1
    63a4:	b083      	sub	sp, #12
    63a6:	683e      	ldr	r6, [r7, #0]
    63a8:	9001      	str	r0, [sp, #4]
    63aa:	b356      	cbz	r6, 6402 <__call_exitprocs+0x6a>
    63ac:	468b      	mov	fp, r1
    63ae:	f04f 0900 	mov.w	r9, #0
    63b2:	f04f 0801 	mov.w	r8, #1
    63b6:	6874      	ldr	r4, [r6, #4]
    63b8:	1e65      	subs	r5, r4, #1
    63ba:	d422      	bmi.n	6402 <__call_exitprocs+0x6a>
    63bc:	3401      	adds	r4, #1
    63be:	eb06 0484 	add.w	r4, r6, r4, lsl #2
    63c2:	f1bb 0f00 	cmp.w	fp, #0
    63c6:	d11f      	bne.n	6408 <__call_exitprocs+0x70>
    63c8:	6822      	ldr	r2, [r4, #0]
    63ca:	6873      	ldr	r3, [r6, #4]
    63cc:	3b01      	subs	r3, #1
    63ce:	42ab      	cmp	r3, r5
    63d0:	bf0c      	ite	eq
    63d2:	6075      	streq	r5, [r6, #4]
    63d4:	f8c4 9000 	strne.w	r9, [r4]
    63d8:	b17a      	cbz	r2, 63fa <__call_exitprocs+0x62>
    63da:	f8d6 1188 	ldr.w	r1, [r6, #392]	@ 0x188
    63de:	fa08 fc05 	lsl.w	ip, r8, r5
    63e2:	f8d6 a004 	ldr.w	sl, [r6, #4]
    63e6:	ea1c 0f01 	tst.w	ip, r1
    63ea:	d118      	bne.n	641e <__call_exitprocs+0x86>
    63ec:	4790      	blx	r2
    63ee:	6871      	ldr	r1, [r6, #4]
    63f0:	683a      	ldr	r2, [r7, #0]
    63f2:	4551      	cmp	r1, sl
    63f4:	d120      	bne.n	6438 <__call_exitprocs+0xa0>
    63f6:	42b2      	cmp	r2, r6
    63f8:	d11e      	bne.n	6438 <__call_exitprocs+0xa0>
    63fa:	3d01      	subs	r5, #1
    63fc:	3c04      	subs	r4, #4
    63fe:	1c6b      	adds	r3, r5, #1
    6400:	d1df      	bne.n	63c2 <__call_exitprocs+0x2a>
    6402:	b003      	add	sp, #12
    6404:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    6408:	f8d4 3100 	ldr.w	r3, [r4, #256]	@ 0x100
    640c:	455b      	cmp	r3, fp
    640e:	d0db      	beq.n	63c8 <__call_exitprocs+0x30>
    6410:	3d01      	subs	r5, #1
    6412:	3c04      	subs	r4, #4
    6414:	1c6a      	adds	r2, r5, #1
    6416:	d1f7      	bne.n	6408 <__call_exitprocs+0x70>
    6418:	b003      	add	sp, #12
    641a:	e8bd 8ff0 	ldmia.w	sp!, {r4, r5, r6, r7, r8, r9, sl, fp, pc}
    641e:	f8d6 318c 	ldr.w	r3, [r6, #396]	@ 0x18c
    6422:	f8d4 1080 	ldr.w	r1, [r4, #128]	@ 0x80
    6426:	ea1c 0f03 	tst.w	ip, r3
    642a:	d109      	bne.n	6440 <__call_exitprocs+0xa8>
    642c:	9801      	ldr	r0, [sp, #4]
    642e:	4790      	blx	r2
    6430:	6871      	ldr	r1, [r6, #4]
    6432:	683a      	ldr	r2, [r7, #0]
    6434:	4551      	cmp	r1, sl
    6436:	d0de      	beq.n	63f6 <__call_exitprocs+0x5e>
    6438:	2a00      	cmp	r2, #0
    643a:	d0e2      	beq.n	6402 <__call_exitprocs+0x6a>
    643c:	4616      	mov	r6, r2
    643e:	e7ba      	b.n	63b6 <__call_exitprocs+0x1e>
    6440:	4608      	mov	r0, r1
    6442:	4790      	blx	r2
    6444:	e7d3      	b.n	63ee <__call_exitprocs+0x56>
    6446:	bf00      	nop

00006448 <_exit>:
    6448:	eafffffe 	b	6448 <_exit>

0000644c <main>:
    644c:	e92d4070 	push	{r4, r5, r6, lr}
    6450:	ebfff216 	bl	2cb0 <ps7_init>
    6454:	e3500000 	cmp	r0, #0
    6458:	0a000004 	beq	6470 <main+0x24>
    645c:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    6460:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    6464:	e3130008 	tst	r3, #8
    6468:	0afffffc 	beq	6460 <main+0x14>
    646c:	ebffe841 	bl	578 <FsblHookFallback>
    6470:	e30d3f0d 	movw	r3, #57101	@ 0xdf0d
    6474:	e3a0233e 	mov	r2, #-134217728	@ 0xf8000000
    6478:	e34d3f0d 	movt	r3, #57101	@ 0xdf0d
    647c:	e5823008 	str	r3, [r2, #8]
    6480:	ebfff834 	bl	4558 <Xil_DCacheFlush>
    6484:	ebfff84a 	bl	45b4 <Xil_DCacheDisable>
    6488:	ebfff9d2 	bl	4bd8 <Xil_ExceptionInit>
    648c:	e3011398 	movw	r1, #5016	@ 0x1398
    6490:	e3a02000 	mov	r2, #0
    6494:	e3401000 	movt	r1, #0
    6498:	e3a00001 	mov	r0, #1
    649c:	ebfff9ce 	bl	4bdc <Xil_ExceptionRegisterHandler>
    64a0:	e30113ac 	movw	r1, #5036	@ 0x13ac
    64a4:	e3a02000 	mov	r2, #0
    64a8:	e3401000 	movt	r1, #0
    64ac:	e3a00002 	mov	r0, #2
    64b0:	ebfff9c9 	bl	4bdc <Xil_ExceptionRegisterHandler>
    64b4:	e30113c0 	movw	r1, #5056	@ 0x13c0
    64b8:	e3a02000 	mov	r2, #0
    64bc:	e3401000 	movt	r1, #0
    64c0:	e3a00003 	mov	r0, #3
    64c4:	ebfff9c4 	bl	4bdc <Xil_ExceptionRegisterHandler>
    64c8:	e30113d4 	movw	r1, #5076	@ 0x13d4
    64cc:	e3a02000 	mov	r2, #0
    64d0:	e3401000 	movt	r1, #0
    64d4:	e3a00004 	mov	r0, #4
    64d8:	ebfff9bf 	bl	4bdc <Xil_ExceptionRegisterHandler>
    64dc:	e3011370 	movw	r1, #4976	@ 0x1370
    64e0:	e3a02000 	mov	r2, #0
    64e4:	e3401000 	movt	r1, #0
    64e8:	e3a00005 	mov	r0, #5
    64ec:	ebfff9ba 	bl	4bdc <Xil_ExceptionRegisterHandler>
    64f0:	e3011384 	movw	r1, #4996	@ 0x1384
    64f4:	e3a02000 	mov	r2, #0
    64f8:	e3401000 	movt	r1, #0
    64fc:	e3a00006 	mov	r0, #6
    6500:	ebfff9b5 	bl	4bdc <Xil_ExceptionRegisterHandler>
    6504:	e10f3000 	mrs	r3, CPSR
    6508:	e3c33080 	bic	r3, r3, #128	@ 0x80
    650c:	e129f003 	msr	CPSR_fc, r3
    6510:	e30a3a55 	movw	r3, #43605	@ 0xaa55
    6514:	e3a02601 	mov	r2, #1048576	@ 0x100000
    6518:	e34a3a55 	movt	r3, #43605	@ 0xaa55
    651c:	e5823000 	str	r3, [r2]
    6520:	e5922000 	ldr	r2, [r2]
    6524:	e1520003 	cmp	r2, r3
    6528:	1a00002b 	bne	65dc <main+0x190>
    652c:	e3a03602 	mov	r3, #2097152	@ 0x200000
    6530:	e5832000 	str	r2, [r3]
    6534:	e5933000 	ldr	r3, [r3]
    6538:	e1530002 	cmp	r3, r2
    653c:	1a000026 	bne	65dc <main+0x190>
    6540:	ebfff004 	bl	2558 <InitPcap>
    6544:	e3500001 	cmp	r0, #1
    6548:	e1a05000 	mov	r5, r0
    654c:	0a00002e 	beq	660c <main+0x1c0>
    6550:	e3013404 	movw	r3, #5124	@ 0x1404
    6554:	e30143f4 	movw	r4, #5108	@ 0x13f4
    6558:	e3403001 	movt	r3, #1
    655c:	e3a0633e 	mov	r6, #-134217728	@ 0xf8000000
    6560:	e5930000 	ldr	r0, [r3]
    6564:	e3404001 	movt	r4, #1
    6568:	e5903004 	ldr	r3, [r0, #4]
    656c:	e5933080 	ldr	r3, [r3, #128]	@ 0x80
    6570:	e1a03e23 	lsr	r3, r3, #28
    6574:	e5843000 	str	r3, [r4]
    6578:	ebfff2f7 	bl	315c <XDcfg_GetControlRegister>
    657c:	e5840008 	str	r0, [r4, #8]
    6580:	e5963258 	ldr	r3, [r6, #600]	@ 0x258
    6584:	e3833206 	orr	r3, r3, #1610612736	@ 0x60000000
    6588:	e5863258 	str	r3, [r6, #600]	@ 0x258
    658c:	e596325c 	ldr	r3, [r6, #604]	@ 0x25c
    6590:	e2033007 	and	r3, r3, #7
    6594:	e3530002 	cmp	r3, #2
    6598:	0a000043 	beq	66ac <main+0x260>
    659c:	e3530000 	cmp	r3, #0
    65a0:	1a00001f 	bne	6624 <main+0x1d8>
    65a4:	e3a03a07 	mov	r3, #28672	@ 0x7000
    65a8:	e34f3800 	movt	r3, #63488	@ 0xf800
    65ac:	e593300c 	ldr	r3, [r3, #12]
    65b0:	e3130004 	tst	r3, #4
    65b4:	1a000043 	bne	66c8 <main+0x27c>
    65b8:	e3a0333e 	mov	r3, #-134217728	@ 0xf8000000
    65bc:	e307167b 	movw	r1, #30331	@ 0x767b
    65c0:	e5932258 	ldr	r2, [r3, #600]	@ 0x258
    65c4:	e347167b 	movt	r1, #30331	@ 0x767b
    65c8:	e3c2220f 	bic	r2, r2, #-268435456	@ 0xf0000000
    65cc:	e5832258 	str	r2, [r3, #600]	@ 0x258
    65d0:	e5831004 	str	r1, [r3, #4]
    65d4:	eb000040 	bl	66dc <FsblHandoffJtagExit>
    65d8:	ea000016 	b	6638 <main+0x1ec>
    65dc:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    65e0:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    65e4:	e3130008 	tst	r3, #8
    65e8:	1a000002 	bne	65f8 <main+0x1ac>
    65ec:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    65f0:	e3130008 	tst	r3, #8
    65f4:	0afffffc 	beq	65ec <main+0x1a0>
    65f8:	ebffe7de 	bl	578 <FsblHookFallback>
    65fc:	ebffefd5 	bl	2558 <InitPcap>
    6600:	e3500001 	cmp	r0, #1
    6604:	e1a05000 	mov	r5, r0
    6608:	1affffd0 	bne	6550 <main+0x104>
    660c:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    6610:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    6614:	e3130008 	tst	r3, #8
    6618:	0afffffc 	beq	6610 <main+0x1c4>
    661c:	ebffe7d5 	bl	578 <FsblHookFallback>
    6620:	eaffffca 	b	6550 <main+0x104>
    6624:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    6628:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    662c:	e3130008 	tst	r3, #8
    6630:	0afffffc 	beq	6628 <main+0x1dc>
    6634:	ebffeadb 	bl	11a8 <FsblFallback>
    6638:	e5943004 	ldr	r3, [r4, #4]
    663c:	e3a02000 	mov	r2, #0
    6640:	e34e2010 	movt	r2, #57360	@ 0xe010
    6644:	e283141f 	add	r1, r3, #520093696	@ 0x1f000000
    6648:	e3d11401 	bics	r1, r1, #16777216	@ 0x1000000
    664c:	13a01001 	movne	r1, #1
    6650:	03a01000 	moveq	r1, #0
    6654:	e353033f 	cmp	r3, #-67108864	@ 0xfc000000
    6658:	11530002 	cmpne	r3, r2
    665c:	13a02001 	movne	r2, #1
    6660:	03a02000 	moveq	r2, #0
    6664:	e1110002 	tst	r1, r2
    6668:	1a000008 	bne	6690 <main+0x244>
    666c:	e35304e2 	cmp	r3, #-503316480	@ 0xe2000000
    6670:	03a03001 	moveq	r3, #1
    6674:	05c4300d 	strbeq	r3, [r4, #13]
    6678:	e3a03001 	mov	r3, #1
    667c:	e5c4300c 	strb	r3, [r4, #12]
    6680:	ebffe908 	bl	aa8 <LoadBootImage>
    6684:	ebffeb08 	bl	12ac <FsblHandoff>
    6688:	e1a00005 	mov	r0, r5
    668c:	e8bd8070 	pop	{r4, r5, r6, pc}
    6690:	e3a0220e 	mov	r2, #-536870912	@ 0xe0000000
    6694:	e592302c 	ldr	r3, [r2, #44]	@ 0x2c
    6698:	e3130008 	tst	r3, #8
    669c:	0afffffc 	beq	6694 <main+0x248>
    66a0:	ebffeac0 	bl	11a8 <FsblFallback>
    66a4:	e5943004 	ldr	r3, [r4, #4]
    66a8:	eaffffef 	b	666c <main+0x220>
    66ac:	ebffef91 	bl	24f8 <InitNor>
    66b0:	e3013060 	movw	r3, #4192	@ 0x1060
    66b4:	e302250c 	movw	r2, #9484	@ 0x250c
    66b8:	e3403001 	movt	r3, #1
    66bc:	e3402000 	movt	r2, #0
    66c0:	e5832000 	str	r2, [r3]
    66c4:	eaffffdb 	b	6638 <main+0x1ec>
    66c8:	ebfff158 	bl	2c30 <ps7_post_config>
    66cc:	e30d3f0d 	movw	r3, #57101	@ 0xdf0d
    66d0:	e34d3f0d 	movt	r3, #57101	@ 0xdf0d
    66d4:	e5863008 	str	r3, [r6, #8]
    66d8:	eaffffb6 	b	65b8 <main+0x16c>

Disassembly of section .handoff:

000066dc <FsblHandoffJtagExit>:
    66dc:	ee070f15 	mcr	15, 0, r0, cr7, cr5, {0}
    66e0:	ee070fd5 	mcr	15, 0, r0, cr7, cr5, {6}
    66e4:	f57ff04f 	dsb	sy
    66e8:	f57ff06f 	isb	sy
    66ec:	e3a04000 	mov	r4, #0
    66f0:	ee014f10 	mcr	15, 0, r4, cr1, cr0, {0}
    66f4:	f57ff06f 	isb	sy

000066f8 <Loop>:
    66f8:	e320f002 	wfe
    66fc:	eafffffd 	b	66f8 <Loop>

00006700 <FsblHandoffExit>:
    6700:	e1a0e000 	mov	lr, r0
    6704:	ee070f15 	mcr	15, 0, r0, cr7, cr5, {0}
    6708:	ee070fd5 	mcr	15, 0, r0, cr7, cr5, {6}
    670c:	f57ff04f 	dsb	sy
    6710:	f57ff06f 	isb	sy
    6714:	e3a04000 	mov	r4, #0
    6718:	ee014f10 	mcr	15, 0, r4, cr1, cr0, {0}
    671c:	f57ff06f 	isb	sy
    6720:	e12fff1e 	bx	lr
    6724:	eafffffe 	b	6724 <FsblHandoffExit+0x24>

Disassembly of section .init:

00006728 <_init>:
    6728:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    672a:	bf00      	nop
    672c:	bcf8      	pop	{r3, r4, r5, r6, r7}
    672e:	bc08      	pop	{r3}
    6730:	469e      	mov	lr, r3
    6732:	4770      	bx	lr

Disassembly of section .fini:

00006734 <_fini>:
    6734:	b5f8      	push	{r3, r4, r5, r6, r7, lr}
    6736:	bf00      	nop
    6738:	bcf8      	pop	{r3, r4, r5, r6, r7}
    673a:	bc08      	pop	{r3}
    673c:	469e      	mov	lr, r3
    673e:	4770      	bx	lr
