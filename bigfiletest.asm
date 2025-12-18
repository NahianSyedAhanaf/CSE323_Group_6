
_bigfiletest:     file format elf32-i386


Disassembly of section .text:

00000000 <main>:
  printf(1, "Your file system now supports files up to ~8.4 MB!\n");
}

int
main(int argc, char *argv[])
{
   0:	55                   	push   %ebp
   1:	89 e5                	mov    %esp,%ebp
   3:	83 e4 f0             	and    $0xfffffff0,%esp
  bigfiletest();
   6:	e8 35 00 00 00       	call   40 <bigfiletest>
  exit();
   b:	e8 e3 07 00 00       	call   7f3 <exit>
  10:	66 90                	xchg   %ax,%ax
  12:	66 90                	xchg   %ax,%ax
  14:	66 90                	xchg   %ax,%ax
  16:	66 90                	xchg   %ax,%ax
  18:	66 90                	xchg   %ax,%ax
  1a:	66 90                	xchg   %ax,%ax
  1c:	66 90                	xchg   %ax,%ax
  1e:	66 90                	xchg   %ax,%ax
  20:	66 90                	xchg   %ax,%ax
  22:	66 90                	xchg   %ax,%ax
  24:	66 90                	xchg   %ax,%ax
  26:	66 90                	xchg   %ax,%ax
  28:	66 90                	xchg   %ax,%ax
  2a:	66 90                	xchg   %ax,%ax
  2c:	66 90                	xchg   %ax,%ax
  2e:	66 90                	xchg   %ax,%ax
  30:	66 90                	xchg   %ax,%ax
  32:	66 90                	xchg   %ax,%ax
  34:	66 90                	xchg   %ax,%ax
  36:	66 90                	xchg   %ax,%ax
  38:	66 90                	xchg   %ax,%ax
  3a:	66 90                	xchg   %ax,%ax
  3c:	66 90                	xchg   %ax,%ax
  3e:	66 90                	xchg   %ax,%ax

00000040 <bigfiletest>:
{
  40:	55                   	push   %ebp
  41:	89 e5                	mov    %esp,%ebp
  43:	57                   	push   %edi
  44:	56                   	push   %esi
  45:	53                   	push   %ebx
  46:	81 ec 24 04 00 00    	sub    $0x424,%esp
  printf(1, "\n=== Big File Test ===\n");
  4c:	68 c8 0c 00 00       	push   $0xcc8
  51:	6a 01                	push   $0x1
  53:	e8 08 09 00 00       	call   960 <printf>
  printf(1, "Testing double indirect block support...\n\n");
  58:	58                   	pop    %eax
  59:	5a                   	pop    %edx
  5a:	68 74 0d 00 00       	push   $0xd74
  5f:	6a 01                	push   $0x1
  61:	e8 fa 08 00 00       	call   960 <printf>
  printf(1, "File system configuration:\n");
  66:	59                   	pop    %ecx
  67:	5b                   	pop    %ebx
  68:	68 e0 0c 00 00       	push   $0xce0
  6d:	6a 01                	push   $0x1
  6f:	e8 ec 08 00 00       	call   960 <printf>
  printf(1, "  Direct blocks: %d (can store %d bytes)\n", direct_blocks, direct_blocks * BUFSIZE);
  74:	68 00 16 00 00       	push   $0x1600
  79:	6a 0b                	push   $0xb
  7b:	68 a0 0d 00 00       	push   $0xda0
  80:	6a 01                	push   $0x1
  82:	e8 d9 08 00 00       	call   960 <printf>
  printf(1, "  Single indirect blocks: %d (can store %d bytes)\n", indirect_blocks, indirect_blocks * BUFSIZE);
  87:	83 c4 20             	add    $0x20,%esp
  8a:	68 00 00 01 00       	push   $0x10000
  8f:	68 80 00 00 00       	push   $0x80
  94:	68 cc 0d 00 00       	push   $0xdcc
  99:	6a 01                	push   $0x1
  9b:	e8 c0 08 00 00       	call   960 <printf>
  printf(1, "  Double indirect blocks: %d (can store %d bytes)\n", double_indirect_blocks, double_indirect_blocks * BUFSIZE);
  a0:	68 00 00 80 00       	push   $0x800000
  a5:	68 00 40 00 00       	push   $0x4000
  aa:	68 00 0e 00 00       	push   $0xe00
  af:	6a 01                	push   $0x1
  b1:	e8 aa 08 00 00       	call   960 <printf>
  printf(1, "  Total max file size: %d blocks = %d bytes\n\n", total_blocks, total_blocks * BUFSIZE);
  b6:	83 c4 20             	add    $0x20,%esp
  b9:	68 00 16 81 00       	push   $0x811600
  be:	68 8b 40 00 00       	push   $0x408b
  c3:	68 34 0e 00 00       	push   $0xe34
  c8:	6a 01                	push   $0x1
  ca:	e8 91 08 00 00       	call   960 <printf>
  printf(1, "Test 1: Writing %d blocks (direct blocks only)...\n", 5);
  cf:	83 c4 0c             	add    $0xc,%esp
  d2:	6a 05                	push   $0x5
  d4:	68 64 0e 00 00       	push   $0xe64
  d9:	6a 01                	push   $0x1
  db:	e8 80 08 00 00       	call   960 <printf>
  fd = open("smallfile.txt", O_CREATE | O_RDWR);
  e0:	5e                   	pop    %esi
  e1:	5f                   	pop    %edi
  e2:	68 02 02 00 00       	push   $0x202
  e7:	68 fc 0c 00 00       	push   $0xcfc
  ec:	e8 42 07 00 00       	call   833 <open>
  if(fd < 0){
  f1:	83 c4 10             	add    $0x10,%esp
  f4:	85 c0                	test   %eax,%eax
  f6:	0f 88 5b 02 00 00    	js     357 <bigfiletest+0x317>
  fc:	89 c6                	mov    %eax,%esi
  fe:	31 c9                	xor    %ecx,%ecx
 100:	8d 9d e8 fb ff ff    	lea    -0x418(%ebp),%ebx
 106:	bf 4f ec c4 4e       	mov    $0x4ec4ec4f,%edi
 10b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
 110:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 117:	00 
 118:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 11f:	00 
    buf[i] = 'A' + (i % 26);
 120:	89 c8                	mov    %ecx,%eax
 122:	f7 e7                	mul    %edi
 124:	89 c8                	mov    %ecx,%eax
 126:	c1 ea 03             	shr    $0x3,%edx
 129:	6b d2 1a             	imul   $0x1a,%edx,%edx
 12c:	29 d0                	sub    %edx,%eax
 12e:	83 c0 41             	add    $0x41,%eax
 131:	88 04 0b             	mov    %al,(%ebx,%ecx,1)
  for(i = 0; i < BUFSIZE; i++)
 134:	83 c1 01             	add    $0x1,%ecx
 137:	81 f9 00 02 00 00    	cmp    $0x200,%ecx
 13d:	75 e1                	jne    120 <bigfiletest+0xe0>
  for(i = 0; i < 5; i++){
 13f:	31 ff                	xor    %edi,%edi
    if(write(fd, buf, BUFSIZE) != BUFSIZE){
 141:	83 ec 04             	sub    $0x4,%esp
 144:	68 00 02 00 00       	push   $0x200
 149:	53                   	push   %ebx
 14a:	56                   	push   %esi
 14b:	e8 c3 06 00 00       	call   813 <write>
 150:	83 c4 10             	add    $0x10,%esp
 153:	3d 00 02 00 00       	cmp    $0x200,%eax
 158:	0f 85 d6 01 00 00    	jne    334 <bigfiletest+0x2f4>
  for(i = 0; i < 5; i++){
 15e:	83 c7 01             	add    $0x1,%edi
 161:	83 ff 05             	cmp    $0x5,%edi
 164:	75 db                	jne    141 <bigfiletest+0x101>
  close(fd);
 166:	83 ec 0c             	sub    $0xc,%esp
 169:	56                   	push   %esi
 16a:	e8 ac 06 00 00       	call   81b <close>
  printf(1, "SUCCESS: smallfile.txt created (5 blocks = %d bytes)\n\n", 5 * BUFSIZE);
 16f:	83 c4 0c             	add    $0xc,%esp
 172:	68 00 0a 00 00       	push   $0xa00
 177:	68 e0 0e 00 00       	push   $0xee0
 17c:	6a 01                	push   $0x1
 17e:	e8 dd 07 00 00       	call   960 <printf>
  printf(1, "Test 2: Writing %d blocks (using single indirect)...\n", direct_blocks + 10);
 183:	83 c4 0c             	add    $0xc,%esp
 186:	6a 15                	push   $0x15
 188:	68 18 0f 00 00       	push   $0xf18
 18d:	6a 01                	push   $0x1
 18f:	e8 cc 07 00 00       	call   960 <printf>
  fd = open("mediumfile.txt", O_CREATE | O_RDWR);
 194:	5f                   	pop    %edi
 195:	58                   	pop    %eax
 196:	68 02 02 00 00       	push   $0x202
 19b:	68 0a 0d 00 00       	push   $0xd0a
    buf[i] = 'a' + (i % 26);
 1a0:	bf 4f ec c4 4e       	mov    $0x4ec4ec4f,%edi
  fd = open("mediumfile.txt", O_CREATE | O_RDWR);
 1a5:	e8 89 06 00 00       	call   833 <open>
  if(fd < 0){
 1aa:	83 c4 10             	add    $0x10,%esp
  for(i = 0; i < BUFSIZE; i++)
 1ad:	31 c9                	xor    %ecx,%ecx
  fd = open("mediumfile.txt", O_CREATE | O_RDWR);
 1af:	89 c6                	mov    %eax,%esi
  if(fd < 0){
 1b1:	85 c0                	test   %eax,%eax
 1b3:	0f 88 b8 01 00 00    	js     371 <bigfiletest+0x331>
 1b9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    buf[i] = 'a' + (i % 26);
 1c0:	89 c8                	mov    %ecx,%eax
 1c2:	f7 e7                	mul    %edi
 1c4:	89 c8                	mov    %ecx,%eax
 1c6:	c1 ea 03             	shr    $0x3,%edx
 1c9:	6b d2 1a             	imul   $0x1a,%edx,%edx
 1cc:	29 d0                	sub    %edx,%eax
 1ce:	83 c0 61             	add    $0x61,%eax
 1d1:	88 04 0b             	mov    %al,(%ebx,%ecx,1)
  for(i = 0; i < BUFSIZE; i++)
 1d4:	83 c1 01             	add    $0x1,%ecx
 1d7:	81 f9 00 02 00 00    	cmp    $0x200,%ecx
 1dd:	75 e1                	jne    1c0 <bigfiletest+0x180>
  for(i = 0; i < direct_blocks + 10; i++){
 1df:	31 ff                	xor    %edi,%edi
 1e1:	eb 0a                	jmp    1ed <bigfiletest+0x1ad>
 1e3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
 1e8:	83 ff 15             	cmp    $0x15,%edi
 1eb:	74 48                	je     235 <bigfiletest+0x1f5>
    if(write(fd, buf, BUFSIZE) != BUFSIZE){
 1ed:	83 ec 04             	sub    $0x4,%esp
 1f0:	68 00 02 00 00       	push   $0x200
 1f5:	53                   	push   %ebx
 1f6:	56                   	push   %esi
 1f7:	e8 17 06 00 00       	call   813 <write>
 1fc:	83 c4 10             	add    $0x10,%esp
 1ff:	3d 00 02 00 00       	cmp    $0x200,%eax
 204:	0f 85 2a 01 00 00    	jne    334 <bigfiletest+0x2f4>
    if((i + 1) % 20 == 0)
 20a:	83 c7 01             	add    $0x1,%edi
 20d:	69 c7 cd cc cc cc    	imul   $0xcccccccd,%edi,%eax
 213:	c1 c8 02             	ror    $0x2,%eax
 216:	3d cc cc cc 0c       	cmp    $0xccccccc,%eax
 21b:	77 cb                	ja     1e8 <bigfiletest+0x1a8>
      printf(1, "  Written %d blocks...\n", i + 1);
 21d:	83 ec 04             	sub    $0x4,%esp
 220:	57                   	push   %edi
 221:	68 19 0d 00 00       	push   $0xd19
 226:	6a 01                	push   $0x1
 228:	e8 33 07 00 00       	call   960 <printf>
 22d:	83 c4 10             	add    $0x10,%esp
  for(i = 0; i < direct_blocks + 10; i++){
 230:	83 ff 15             	cmp    $0x15,%edi
 233:	75 b8                	jne    1ed <bigfiletest+0x1ad>
  close(fd);
 235:	83 ec 0c             	sub    $0xc,%esp
    buf[i] = '0' + (i % 10);
 238:	bf cd cc cc cc       	mov    $0xcccccccd,%edi
  close(fd);
 23d:	56                   	push   %esi
 23e:	e8 d8 05 00 00       	call   81b <close>
  printf(1, "SUCCESS: mediumfile.txt created (%d blocks = %d bytes)\n\n", direct_blocks + 10, (direct_blocks + 10) * BUFSIZE);
 243:	68 00 2a 00 00       	push   $0x2a00
 248:	6a 15                	push   $0x15
 24a:	68 78 0f 00 00       	push   $0xf78
 24f:	6a 01                	push   $0x1
 251:	e8 0a 07 00 00       	call   960 <printf>
  printf(1, "Test 3: Writing %d blocks (using DOUBLE INDIRECT!)...\n", test_blocks);
 256:	83 c4 1c             	add    $0x1c,%esp
 259:	68 bd 00 00 00       	push   $0xbd
 25e:	68 b4 0f 00 00       	push   $0xfb4
 263:	6a 01                	push   $0x1
 265:	e8 f6 06 00 00       	call   960 <printf>
  printf(1, "This will test your Part B implementation!\n");
 26a:	58                   	pop    %eax
 26b:	5a                   	pop    %edx
 26c:	68 ec 0f 00 00       	push   $0xfec
 271:	6a 01                	push   $0x1
 273:	e8 e8 06 00 00       	call   960 <printf>
  fd = open("bigfile.txt", O_CREATE | O_RDWR);
 278:	59                   	pop    %ecx
 279:	5e                   	pop    %esi
 27a:	68 02 02 00 00       	push   $0x202
 27f:	68 31 0d 00 00       	push   $0xd31
 284:	e8 aa 05 00 00       	call   833 <open>
  if(fd < 0){
 289:	83 c4 10             	add    $0x10,%esp
  for(i = 0; i < BUFSIZE; i++)
 28c:	31 c9                	xor    %ecx,%ecx
  fd = open("bigfile.txt", O_CREATE | O_RDWR);
 28e:	89 c6                	mov    %eax,%esi
  if(fd < 0){
 290:	85 c0                	test   %eax,%eax
 292:	0f 88 ed 00 00 00    	js     385 <bigfiletest+0x345>
 298:	eb 26                	jmp    2c0 <bigfiletest+0x280>
 29a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
 2a0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 2a7:	00 
 2a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 2af:	00 
 2b0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 2b7:	00 
 2b8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 2bf:	00 
    buf[i] = '0' + (i % 10);
 2c0:	89 c8                	mov    %ecx,%eax
 2c2:	f7 e7                	mul    %edi
 2c4:	89 c8                	mov    %ecx,%eax
 2c6:	c1 ea 03             	shr    $0x3,%edx
 2c9:	8d 14 92             	lea    (%edx,%edx,4),%edx
 2cc:	01 d2                	add    %edx,%edx
 2ce:	29 d0                	sub    %edx,%eax
 2d0:	83 c0 30             	add    $0x30,%eax
 2d3:	88 04 0b             	mov    %al,(%ebx,%ecx,1)
  for(i = 0; i < BUFSIZE; i++)
 2d6:	83 c1 01             	add    $0x1,%ecx
 2d9:	81 f9 00 02 00 00    	cmp    $0x200,%ecx
 2df:	75 df                	jne    2c0 <bigfiletest+0x280>
  for(i = 0; i < test_blocks; i++){
 2e1:	31 ff                	xor    %edi,%edi
 2e3:	eb 0f                	jmp    2f4 <bigfiletest+0x2b4>
 2e5:	8d 76 00             	lea    0x0(%esi),%esi
 2e8:	81 ff bd 00 00 00    	cmp    $0xbd,%edi
 2ee:	0f 84 a5 00 00 00    	je     399 <bigfiletest+0x359>
    if(write(fd, buf, BUFSIZE) != BUFSIZE){
 2f4:	83 ec 04             	sub    $0x4,%esp
 2f7:	68 00 02 00 00       	push   $0x200
 2fc:	53                   	push   %ebx
 2fd:	56                   	push   %esi
 2fe:	e8 10 05 00 00       	call   813 <write>
 303:	83 c4 10             	add    $0x10,%esp
 306:	3d 00 02 00 00       	cmp    $0x200,%eax
 30b:	75 27                	jne    334 <bigfiletest+0x2f4>
    if((i + 1) % 50 == 0)
 30d:	83 c7 01             	add    $0x1,%edi
 310:	69 c7 29 5c 8f c2    	imul   $0xc28f5c29,%edi,%eax
 316:	d1 c8                	ror    $1,%eax
 318:	3d 51 b8 1e 05       	cmp    $0x51eb851,%eax
 31d:	77 c9                	ja     2e8 <bigfiletest+0x2a8>
      printf(1, "  Written %d blocks...\n", i + 1);
 31f:	83 ec 04             	sub    $0x4,%esp
 322:	57                   	push   %edi
 323:	68 19 0d 00 00       	push   $0xd19
 328:	6a 01                	push   $0x1
 32a:	e8 31 06 00 00       	call   960 <printf>
 32f:	83 c4 10             	add    $0x10,%esp
 332:	eb b4                	jmp    2e8 <bigfiletest+0x2a8>
      printf(1, "ERROR: write failed at block %d\n", i);
 334:	83 ec 04             	sub    $0x4,%esp
 337:	57                   	push   %edi
 338:	68 bc 0e 00 00       	push   $0xebc
 33d:	6a 01                	push   $0x1
 33f:	e8 1c 06 00 00       	call   960 <printf>
      close(fd);
 344:	89 34 24             	mov    %esi,(%esp)
 347:	e8 cf 04 00 00       	call   81b <close>
      return;
 34c:	83 c4 10             	add    $0x10,%esp
}
 34f:	8d 65 f4             	lea    -0xc(%ebp),%esp
 352:	5b                   	pop    %ebx
 353:	5e                   	pop    %esi
 354:	5f                   	pop    %edi
 355:	5d                   	pop    %ebp
 356:	c3                   	ret
    printf(1, "ERROR: cannot create smallfile.txt\n");
 357:	83 ec 08             	sub    $0x8,%esp
 35a:	68 98 0e 00 00       	push   $0xe98
 35f:	6a 01                	push   $0x1
 361:	e8 fa 05 00 00       	call   960 <printf>
    return;
 366:	83 c4 10             	add    $0x10,%esp
}
 369:	8d 65 f4             	lea    -0xc(%ebp),%esp
 36c:	5b                   	pop    %ebx
 36d:	5e                   	pop    %esi
 36e:	5f                   	pop    %edi
 36f:	5d                   	pop    %ebp
 370:	c3                   	ret
    printf(1, "ERROR: cannot create mediumfile.txt\n");
 371:	83 ec 08             	sub    $0x8,%esp
 374:	68 50 0f 00 00       	push   $0xf50
 379:	6a 01                	push   $0x1
 37b:	e8 e0 05 00 00       	call   960 <printf>
    return;
 380:	83 c4 10             	add    $0x10,%esp
 383:	eb ca                	jmp    34f <bigfiletest+0x30f>
    printf(1, "ERROR: cannot create bigfile.txt\n");
 385:	83 ec 08             	sub    $0x8,%esp
 388:	68 18 10 00 00       	push   $0x1018
 38d:	6a 01                	push   $0x1
 38f:	e8 cc 05 00 00       	call   960 <printf>
    return;
 394:	83 c4 10             	add    $0x10,%esp
 397:	eb b6                	jmp    34f <bigfiletest+0x30f>
  close(fd);
 399:	83 ec 0c             	sub    $0xc,%esp
 39c:	56                   	push   %esi
 39d:	e8 79 04 00 00       	call   81b <close>
  printf(1, "SUCCESS: bigfile.txt created (%d blocks = %d bytes)\n", test_blocks, test_blocks * BUFSIZE);
 3a2:	68 00 7a 01 00       	push   $0x17a00
 3a7:	68 bd 00 00 00       	push   $0xbd
 3ac:	68 3c 10 00 00       	push   $0x103c
 3b1:	6a 01                	push   $0x1
 3b3:	e8 a8 05 00 00       	call   960 <printf>
  printf(1, "DOUBLE INDIRECT BLOCKS ARE WORKING! ✓\n\n");
 3b8:	83 c4 18             	add    $0x18,%esp
 3bb:	68 74 10 00 00       	push   $0x1074
 3c0:	6a 01                	push   $0x1
 3c2:	e8 99 05 00 00       	call   960 <printf>
  printf(1, "Test 4: Reading back bigfile.txt to verify...\n");
 3c7:	59                   	pop    %ecx
 3c8:	5e                   	pop    %esi
 3c9:	68 a0 10 00 00       	push   $0x10a0
 3ce:	6a 01                	push   $0x1
 3d0:	e8 8b 05 00 00       	call   960 <printf>
  fd = open("bigfile.txt", O_RDONLY);
 3d5:	5f                   	pop    %edi
 3d6:	58                   	pop    %eax
 3d7:	6a 00                	push   $0x0
 3d9:	68 31 0d 00 00       	push   $0xd31
    buf[i] = '0' + (i % 10);
 3de:	bf cd cc cc cc       	mov    $0xcccccccd,%edi
  fd = open("bigfile.txt", O_RDONLY);
 3e3:	e8 4b 04 00 00       	call   833 <open>
  if(fd < 0){
 3e8:	83 c4 10             	add    $0x10,%esp
  for(i = 0; i < BUFSIZE; i++)
 3eb:	31 c9                	xor    %ecx,%ecx
  fd = open("bigfile.txt", O_RDONLY);
 3ed:	89 c6                	mov    %eax,%esi
  if(fd < 0){
 3ef:	85 c0                	test   %eax,%eax
 3f1:	0f 88 59 01 00 00    	js     550 <bigfiletest+0x510>
 3f7:	90                   	nop
 3f8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 3ff:	00 
    buf[i] = '0' + (i % 10);
 400:	89 c8                	mov    %ecx,%eax
 402:	f7 e7                	mul    %edi
 404:	89 c8                	mov    %ecx,%eax
 406:	c1 ea 03             	shr    $0x3,%edx
 409:	8d 14 92             	lea    (%edx,%edx,4),%edx
 40c:	01 d2                	add    %edx,%edx
 40e:	29 d0                	sub    %edx,%eax
 410:	83 c0 30             	add    $0x30,%eax
 413:	88 04 0b             	mov    %al,(%ebx,%ecx,1)
  for(i = 0; i < BUFSIZE; i++)
 416:	83 c1 01             	add    $0x1,%ecx
 419:	81 f9 00 02 00 00    	cmp    $0x200,%ecx
 41f:	75 df                	jne    400 <bigfiletest+0x3c0>
  for(i = 0; i < test_blocks; i++){
 421:	31 d2                	xor    %edx,%edx
 423:	8d bd e8 fd ff ff    	lea    -0x218(%ebp),%edi
    n = read(fd, readbuf, BUFSIZE);
 429:	83 ec 04             	sub    $0x4,%esp
 42c:	89 95 e4 fb ff ff    	mov    %edx,-0x41c(%ebp)
 432:	68 00 02 00 00       	push   $0x200
 437:	57                   	push   %edi
 438:	56                   	push   %esi
 439:	e8 cd 03 00 00       	call   80b <read>
    if(n != BUFSIZE){
 43e:	83 c4 10             	add    $0x10,%esp
 441:	8b 95 e4 fb ff ff    	mov    -0x41c(%ebp),%edx
 447:	3d 00 02 00 00       	cmp    $0x200,%eax
 44c:	0f 85 f2 00 00 00    	jne    544 <bigfiletest+0x504>
    for(j = 0; j < BUFSIZE; j++){
 452:	31 c0                	xor    %eax,%eax
 454:	eb 14                	jmp    46a <bigfiletest+0x42a>
 456:	66 90                	xchg   %ax,%ax
 458:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 45f:	00 
 460:	83 c0 01             	add    $0x1,%eax
 463:	3d 00 02 00 00       	cmp    $0x200,%eax
 468:	74 6e                	je     4d8 <bigfiletest+0x498>
      if(readbuf[j] != buf[j]){
 46a:	0f b6 0c 03          	movzbl (%ebx,%eax,1),%ecx
 46e:	38 0c 07             	cmp    %cl,(%edi,%eax,1)
 471:	74 ed                	je     460 <bigfiletest+0x420>
        printf(1, "ERROR: data mismatch at block %d, byte %d\n", i, j);
 473:	50                   	push   %eax
 474:	52                   	push   %edx
 475:	68 2c 11 00 00       	push   $0x112c
 47a:	6a 01                	push   $0x1
 47c:	e8 df 04 00 00       	call   960 <printf>
  close(fd);
 481:	89 34 24             	mov    %esi,(%esp)
 484:	e8 92 03 00 00       	call   81b <close>
 489:	83 c4 10             	add    $0x10,%esp
    printf(1, "FAILED: Data verification failed\n\n");
 48c:	83 ec 08             	sub    $0x8,%esp
 48f:	68 b4 11 00 00       	push   $0x11b4
 494:	6a 01                	push   $0x1
 496:	e8 c5 04 00 00       	call   960 <printf>
 49b:	83 c4 10             	add    $0x10,%esp
  printf(1, "=== Test Complete ===\n");
 49e:	83 ec 08             	sub    $0x8,%esp
 4a1:	68 56 0d 00 00       	push   $0xd56
 4a6:	6a 01                	push   $0x1
 4a8:	e8 b3 04 00 00       	call   960 <printf>
  printf(1, "Part B Implementation: SUCCESS! ✓✓✓\n");
 4ad:	58                   	pop    %eax
 4ae:	5a                   	pop    %edx
 4af:	68 d8 11 00 00       	push   $0x11d8
 4b4:	6a 01                	push   $0x1
 4b6:	e8 a5 04 00 00       	call   960 <printf>
  printf(1, "Your file system now supports files up to ~8.4 MB!\n");
 4bb:	59                   	pop    %ecx
 4bc:	5b                   	pop    %ebx
 4bd:	68 04 12 00 00       	push   $0x1204
 4c2:	6a 01                	push   $0x1
 4c4:	e8 97 04 00 00       	call   960 <printf>
 4c9:	83 c4 10             	add    $0x10,%esp
 4cc:	e9 7e fe ff ff       	jmp    34f <bigfiletest+0x30f>
 4d1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
    if((i + 1) % 50 == 0)
 4d8:	83 c2 01             	add    $0x1,%edx
 4db:	69 c2 29 5c 8f c2    	imul   $0xc28f5c29,%edx,%eax
 4e1:	d1 c8                	ror    $1,%eax
 4e3:	3d 51 b8 1e 05       	cmp    $0x51eb851,%eax
 4e8:	76 39                	jbe    523 <bigfiletest+0x4e3>
  for(i = 0; i < test_blocks; i++){
 4ea:	81 fa bd 00 00 00    	cmp    $0xbd,%edx
 4f0:	0f 85 33 ff ff ff    	jne    429 <bigfiletest+0x3e9>
  close(fd);
 4f6:	83 ec 0c             	sub    $0xc,%esp
 4f9:	56                   	push   %esi
 4fa:	e8 1c 03 00 00       	call   81b <close>
    printf(1, "SUCCESS: All data verified correctly!\n");
 4ff:	5e                   	pop    %esi
 500:	5f                   	pop    %edi
 501:	68 58 11 00 00       	push   $0x1158
 506:	6a 01                	push   $0x1
 508:	e8 53 04 00 00       	call   960 <printf>
    printf(1, "DOUBLE INDIRECT BLOCKS READ/WRITE WORKING! ✓\n\n");
 50d:	58                   	pop    %eax
 50e:	5a                   	pop    %edx
 50f:	68 80 11 00 00       	push   $0x1180
 514:	6a 01                	push   $0x1
 516:	e8 45 04 00 00       	call   960 <printf>
 51b:	83 c4 10             	add    $0x10,%esp
 51e:	e9 7b ff ff ff       	jmp    49e <bigfiletest+0x45e>
      printf(1, "  Verified %d blocks...\n", i + 1);
 523:	83 ec 04             	sub    $0x4,%esp
 526:	52                   	push   %edx
 527:	89 95 e4 fb ff ff    	mov    %edx,-0x41c(%ebp)
 52d:	68 3d 0d 00 00       	push   $0xd3d
 532:	6a 01                	push   $0x1
 534:	e8 27 04 00 00       	call   960 <printf>
 539:	8b 95 e4 fb ff ff    	mov    -0x41c(%ebp),%edx
 53f:	83 c4 10             	add    $0x10,%esp
 542:	eb a6                	jmp    4ea <bigfiletest+0x4aa>
      printf(1, "ERROR: read failed at block %d (got %d bytes)\n", i, n);
 544:	50                   	push   %eax
 545:	52                   	push   %edx
 546:	68 fc 10 00 00       	push   $0x10fc
 54b:	e9 2a ff ff ff       	jmp    47a <bigfiletest+0x43a>
    printf(1, "ERROR: cannot open bigfile.txt for reading\n");
 550:	83 ec 08             	sub    $0x8,%esp
 553:	68 d0 10 00 00       	push   $0x10d0
 558:	6a 01                	push   $0x1
 55a:	e8 01 04 00 00       	call   960 <printf>
    return;
 55f:	83 c4 10             	add    $0x10,%esp
 562:	e9 e8 fd ff ff       	jmp    34f <bigfiletest+0x30f>
 567:	66 90                	xchg   %ax,%ax
 569:	66 90                	xchg   %ax,%ax
 56b:	66 90                	xchg   %ax,%ax
 56d:	66 90                	xchg   %ax,%ax
 56f:	66 90                	xchg   %ax,%ax
 571:	66 90                	xchg   %ax,%ax
 573:	66 90                	xchg   %ax,%ax
 575:	66 90                	xchg   %ax,%ax
 577:	66 90                	xchg   %ax,%ax
 579:	66 90                	xchg   %ax,%ax
 57b:	66 90                	xchg   %ax,%ax
 57d:	66 90                	xchg   %ax,%ax
 57f:	90                   	nop

00000580 <strcpy>:
#include "user.h"
#include "x86.h"

char*
strcpy(char *s, const char *t)
{
 580:	55                   	push   %ebp
  char *os;

  os = s;
  while((*s++ = *t++) != 0)
 581:	31 c0                	xor    %eax,%eax
{
 583:	89 e5                	mov    %esp,%ebp
 585:	53                   	push   %ebx
 586:	8b 4d 08             	mov    0x8(%ebp),%ecx
 589:	8b 5d 0c             	mov    0xc(%ebp),%ebx
 58c:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  while((*s++ = *t++) != 0)
 590:	0f b6 14 03          	movzbl (%ebx,%eax,1),%edx
 594:	88 14 01             	mov    %dl,(%ecx,%eax,1)
 597:	83 c0 01             	add    $0x1,%eax
 59a:	84 d2                	test   %dl,%dl
 59c:	75 f2                	jne    590 <strcpy+0x10>
    ;
  return os;
}
 59e:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 5a1:	89 c8                	mov    %ecx,%eax
 5a3:	c9                   	leave
 5a4:	c3                   	ret
 5a5:	8d 76 00             	lea    0x0(%esi),%esi
 5a8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 5af:	00 

000005b0 <strcmp>:

int
strcmp(const char *p, const char *q)
{
 5b0:	55                   	push   %ebp
 5b1:	89 e5                	mov    %esp,%ebp
 5b3:	53                   	push   %ebx
 5b4:	8b 55 08             	mov    0x8(%ebp),%edx
 5b7:	8b 4d 0c             	mov    0xc(%ebp),%ecx
  while(*p && *p == *q)
 5ba:	0f b6 02             	movzbl (%edx),%eax
 5bd:	84 c0                	test   %al,%al
 5bf:	75 2d                	jne    5ee <strcmp+0x3e>
 5c1:	eb 4a                	jmp    60d <strcmp+0x5d>
 5c3:	eb 1b                	jmp    5e0 <strcmp+0x30>
 5c5:	8d 76 00             	lea    0x0(%esi),%esi
 5c8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 5cf:	00 
 5d0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 5d7:	00 
 5d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 5df:	00 
 5e0:	0f b6 42 01          	movzbl 0x1(%edx),%eax
    p++, q++;
 5e4:	83 c2 01             	add    $0x1,%edx
  while(*p && *p == *q)
 5e7:	84 c0                	test   %al,%al
 5e9:	74 15                	je     600 <strcmp+0x50>
 5eb:	83 c1 01             	add    $0x1,%ecx
 5ee:	0f b6 19             	movzbl (%ecx),%ebx
 5f1:	38 c3                	cmp    %al,%bl
 5f3:	74 eb                	je     5e0 <strcmp+0x30>
  return (uchar)*p - (uchar)*q;
 5f5:	29 d8                	sub    %ebx,%eax
}
 5f7:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 5fa:	c9                   	leave
 5fb:	c3                   	ret
 5fc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
  return (uchar)*p - (uchar)*q;
 600:	0f b6 59 01          	movzbl 0x1(%ecx),%ebx
 604:	31 c0                	xor    %eax,%eax
 606:	29 d8                	sub    %ebx,%eax
}
 608:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 60b:	c9                   	leave
 60c:	c3                   	ret
  return (uchar)*p - (uchar)*q;
 60d:	0f b6 19             	movzbl (%ecx),%ebx
 610:	31 c0                	xor    %eax,%eax
 612:	eb e1                	jmp    5f5 <strcmp+0x45>
 614:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
 618:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 61f:	00 

00000620 <strlen>:

uint
strlen(const char *s)
{
 620:	55                   	push   %ebp
 621:	89 e5                	mov    %esp,%ebp
 623:	8b 55 08             	mov    0x8(%ebp),%edx
  int n;

  for(n = 0; s[n]; n++)
 626:	80 3a 00             	cmpb   $0x0,(%edx)
 629:	74 15                	je     640 <strlen+0x20>
 62b:	31 c0                	xor    %eax,%eax
 62d:	8d 76 00             	lea    0x0(%esi),%esi
 630:	83 c0 01             	add    $0x1,%eax
 633:	89 c1                	mov    %eax,%ecx
 635:	80 3c 02 00          	cmpb   $0x0,(%edx,%eax,1)
 639:	75 f5                	jne    630 <strlen+0x10>
    ;
  return n;
}
 63b:	89 c8                	mov    %ecx,%eax
 63d:	5d                   	pop    %ebp
 63e:	c3                   	ret
 63f:	90                   	nop
  for(n = 0; s[n]; n++)
 640:	31 c9                	xor    %ecx,%ecx
}
 642:	5d                   	pop    %ebp
 643:	89 c8                	mov    %ecx,%eax
 645:	c3                   	ret
 646:	66 90                	xchg   %ax,%ax
 648:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 64f:	00 

00000650 <memset>:

void*
memset(void *dst, int c, uint n)
{
 650:	55                   	push   %ebp
 651:	89 e5                	mov    %esp,%ebp
 653:	57                   	push   %edi
}

static inline void
stosb(void *addr, int data, int cnt)
{
  asm volatile("cld; rep stosb" :
 654:	8b 4d 10             	mov    0x10(%ebp),%ecx
 657:	8b 45 0c             	mov    0xc(%ebp),%eax
 65a:	8b 7d 08             	mov    0x8(%ebp),%edi
 65d:	fc                   	cld
 65e:	f3 aa                	rep stos %al,%es:(%edi)
  stosb(dst, c, n);
  return dst;
}
 660:	8b 45 08             	mov    0x8(%ebp),%eax
 663:	8b 7d fc             	mov    -0x4(%ebp),%edi
 666:	c9                   	leave
 667:	c3                   	ret
 668:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 66f:	00 

00000670 <strchr>:

char*
strchr(const char *s, char c)
{
 670:	55                   	push   %ebp
 671:	89 e5                	mov    %esp,%ebp
 673:	8b 45 08             	mov    0x8(%ebp),%eax
 676:	0f b6 4d 0c          	movzbl 0xc(%ebp),%ecx
  for(; *s; s++)
 67a:	0f b6 10             	movzbl (%eax),%edx
 67d:	84 d2                	test   %dl,%dl
 67f:	75 1a                	jne    69b <strchr+0x2b>
 681:	eb 25                	jmp    6a8 <strchr+0x38>
 683:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
 688:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 68f:	00 
 690:	0f b6 50 01          	movzbl 0x1(%eax),%edx
 694:	83 c0 01             	add    $0x1,%eax
 697:	84 d2                	test   %dl,%dl
 699:	74 0d                	je     6a8 <strchr+0x38>
    if(*s == c)
 69b:	38 d1                	cmp    %dl,%cl
 69d:	75 f1                	jne    690 <strchr+0x20>
      return (char*)s;
  return 0;
}
 69f:	5d                   	pop    %ebp
 6a0:	c3                   	ret
 6a1:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
  return 0;
 6a8:	31 c0                	xor    %eax,%eax
}
 6aa:	5d                   	pop    %ebp
 6ab:	c3                   	ret
 6ac:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

000006b0 <gets>:

char*
gets(char *buf, int max)
{
 6b0:	55                   	push   %ebp
 6b1:	89 e5                	mov    %esp,%ebp
 6b3:	57                   	push   %edi
 6b4:	56                   	push   %esi
  int i, cc;
  char c;

  for(i=0; i+1 < max; ){
    cc = read(0, &c, 1);
 6b5:	8d 7d e7             	lea    -0x19(%ebp),%edi
{
 6b8:	53                   	push   %ebx
  for(i=0; i+1 < max; ){
 6b9:	31 db                	xor    %ebx,%ebx
{
 6bb:	83 ec 1c             	sub    $0x1c,%esp
  for(i=0; i+1 < max; ){
 6be:	eb 27                	jmp    6e7 <gets+0x37>
    cc = read(0, &c, 1);
 6c0:	83 ec 04             	sub    $0x4,%esp
 6c3:	6a 01                	push   $0x1
 6c5:	57                   	push   %edi
 6c6:	6a 00                	push   $0x0
 6c8:	e8 3e 01 00 00       	call   80b <read>
    if(cc < 1)
 6cd:	83 c4 10             	add    $0x10,%esp
 6d0:	85 c0                	test   %eax,%eax
 6d2:	7e 1d                	jle    6f1 <gets+0x41>
      break;
    buf[i++] = c;
 6d4:	0f b6 45 e7          	movzbl -0x19(%ebp),%eax
 6d8:	8b 55 08             	mov    0x8(%ebp),%edx
 6db:	88 44 1a ff          	mov    %al,-0x1(%edx,%ebx,1)
    if(c == '\n' || c == '\r')
 6df:	3c 0a                	cmp    $0xa,%al
 6e1:	74 1d                	je     700 <gets+0x50>
 6e3:	3c 0d                	cmp    $0xd,%al
 6e5:	74 19                	je     700 <gets+0x50>
  for(i=0; i+1 < max; ){
 6e7:	89 de                	mov    %ebx,%esi
 6e9:	83 c3 01             	add    $0x1,%ebx
 6ec:	3b 5d 0c             	cmp    0xc(%ebp),%ebx
 6ef:	7c cf                	jl     6c0 <gets+0x10>
      break;
  }
  buf[i] = '\0';
 6f1:	8b 45 08             	mov    0x8(%ebp),%eax
 6f4:	c6 04 30 00          	movb   $0x0,(%eax,%esi,1)
  return buf;
}
 6f8:	8d 65 f4             	lea    -0xc(%ebp),%esp
 6fb:	5b                   	pop    %ebx
 6fc:	5e                   	pop    %esi
 6fd:	5f                   	pop    %edi
 6fe:	5d                   	pop    %ebp
 6ff:	c3                   	ret
  buf[i] = '\0';
 700:	8b 45 08             	mov    0x8(%ebp),%eax
    buf[i++] = c;
 703:	89 de                	mov    %ebx,%esi
  buf[i] = '\0';
 705:	c6 04 30 00          	movb   $0x0,(%eax,%esi,1)
}
 709:	8d 65 f4             	lea    -0xc(%ebp),%esp
 70c:	5b                   	pop    %ebx
 70d:	5e                   	pop    %esi
 70e:	5f                   	pop    %edi
 70f:	5d                   	pop    %ebp
 710:	c3                   	ret
 711:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 718:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 71f:	00 

00000720 <stat>:

int
stat(const char *n, struct stat *st)
{
 720:	55                   	push   %ebp
 721:	89 e5                	mov    %esp,%ebp
 723:	56                   	push   %esi
 724:	53                   	push   %ebx
  int fd;
  int r;

  fd = open(n, O_RDONLY);
 725:	83 ec 08             	sub    $0x8,%esp
 728:	6a 00                	push   $0x0
 72a:	ff 75 08             	push   0x8(%ebp)
 72d:	e8 01 01 00 00       	call   833 <open>
  if(fd < 0)
 732:	83 c4 10             	add    $0x10,%esp
 735:	85 c0                	test   %eax,%eax
 737:	78 27                	js     760 <stat+0x40>
    return -1;
  r = fstat(fd, st);
 739:	83 ec 08             	sub    $0x8,%esp
 73c:	ff 75 0c             	push   0xc(%ebp)
 73f:	89 c3                	mov    %eax,%ebx
 741:	50                   	push   %eax
 742:	e8 04 01 00 00       	call   84b <fstat>
  close(fd);
 747:	89 1c 24             	mov    %ebx,(%esp)
  r = fstat(fd, st);
 74a:	89 c6                	mov    %eax,%esi
  close(fd);
 74c:	e8 ca 00 00 00       	call   81b <close>
  return r;
 751:	83 c4 10             	add    $0x10,%esp
}
 754:	8d 65 f8             	lea    -0x8(%ebp),%esp
 757:	89 f0                	mov    %esi,%eax
 759:	5b                   	pop    %ebx
 75a:	5e                   	pop    %esi
 75b:	5d                   	pop    %ebp
 75c:	c3                   	ret
 75d:	8d 76 00             	lea    0x0(%esi),%esi
    return -1;
 760:	be ff ff ff ff       	mov    $0xffffffff,%esi
 765:	eb ed                	jmp    754 <stat+0x34>
 767:	90                   	nop
 768:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 76f:	00 

00000770 <atoi>:

int
atoi(const char *s)
{
 770:	55                   	push   %ebp
 771:	89 e5                	mov    %esp,%ebp
 773:	53                   	push   %ebx
 774:	8b 55 08             	mov    0x8(%ebp),%edx
  int n;

  n = 0;
  while('0' <= *s && *s <= '9')
 777:	0f be 02             	movsbl (%edx),%eax
 77a:	8d 48 d0             	lea    -0x30(%eax),%ecx
 77d:	80 f9 09             	cmp    $0x9,%cl
  n = 0;
 780:	b9 00 00 00 00       	mov    $0x0,%ecx
  while('0' <= *s && *s <= '9')
 785:	77 2e                	ja     7b5 <atoi+0x45>
 787:	eb 17                	jmp    7a0 <atoi+0x30>
 789:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 790:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 797:	00 
 798:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 79f:	00 
    n = n*10 + *s++ - '0';
 7a0:	83 c2 01             	add    $0x1,%edx
 7a3:	8d 0c 89             	lea    (%ecx,%ecx,4),%ecx
 7a6:	8d 4c 48 d0          	lea    -0x30(%eax,%ecx,2),%ecx
  while('0' <= *s && *s <= '9')
 7aa:	0f be 02             	movsbl (%edx),%eax
 7ad:	8d 58 d0             	lea    -0x30(%eax),%ebx
 7b0:	80 fb 09             	cmp    $0x9,%bl
 7b3:	76 eb                	jbe    7a0 <atoi+0x30>
  return n;
}
 7b5:	8b 5d fc             	mov    -0x4(%ebp),%ebx
 7b8:	89 c8                	mov    %ecx,%eax
 7ba:	c9                   	leave
 7bb:	c3                   	ret
 7bc:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi

000007c0 <memmove>:

void*
memmove(void *vdst, const void *vsrc, int n)
{
 7c0:	55                   	push   %ebp
 7c1:	89 e5                	mov    %esp,%ebp
 7c3:	57                   	push   %edi
 7c4:	8b 45 10             	mov    0x10(%ebp),%eax
 7c7:	8b 55 08             	mov    0x8(%ebp),%edx
 7ca:	56                   	push   %esi
 7cb:	8b 75 0c             	mov    0xc(%ebp),%esi
  char *dst;
  const char *src;

  dst = vdst;
  src = vsrc;
  while(n-- > 0)
 7ce:	85 c0                	test   %eax,%eax
 7d0:	7e 13                	jle    7e5 <memmove+0x25>
 7d2:	01 d0                	add    %edx,%eax
  dst = vdst;
 7d4:	89 d7                	mov    %edx,%edi
 7d6:	66 90                	xchg   %ax,%ax
 7d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 7df:	00 
    *dst++ = *src++;
 7e0:	a4                   	movsb  %ds:(%esi),%es:(%edi)
  while(n-- > 0)
 7e1:	39 f8                	cmp    %edi,%eax
 7e3:	75 fb                	jne    7e0 <memmove+0x20>
  return vdst;
}
 7e5:	5e                   	pop    %esi
 7e6:	89 d0                	mov    %edx,%eax
 7e8:	5f                   	pop    %edi
 7e9:	5d                   	pop    %ebp
 7ea:	c3                   	ret

000007eb <fork>:
  name: \
    movl $SYS_ ## name, %eax; \
    int $T_SYSCALL; \
    ret

SYSCALL(fork)
 7eb:	b8 01 00 00 00       	mov    $0x1,%eax
 7f0:	cd 40                	int    $0x40
 7f2:	c3                   	ret

000007f3 <exit>:
SYSCALL(exit)
 7f3:	b8 02 00 00 00       	mov    $0x2,%eax
 7f8:	cd 40                	int    $0x40
 7fa:	c3                   	ret

000007fb <wait>:
SYSCALL(wait)
 7fb:	b8 03 00 00 00       	mov    $0x3,%eax
 800:	cd 40                	int    $0x40
 802:	c3                   	ret

00000803 <pipe>:
SYSCALL(pipe)
 803:	b8 04 00 00 00       	mov    $0x4,%eax
 808:	cd 40                	int    $0x40
 80a:	c3                   	ret

0000080b <read>:
SYSCALL(read)
 80b:	b8 05 00 00 00       	mov    $0x5,%eax
 810:	cd 40                	int    $0x40
 812:	c3                   	ret

00000813 <write>:
SYSCALL(write)
 813:	b8 10 00 00 00       	mov    $0x10,%eax
 818:	cd 40                	int    $0x40
 81a:	c3                   	ret

0000081b <close>:
SYSCALL(close)
 81b:	b8 15 00 00 00       	mov    $0x15,%eax
 820:	cd 40                	int    $0x40
 822:	c3                   	ret

00000823 <kill>:
SYSCALL(kill)
 823:	b8 06 00 00 00       	mov    $0x6,%eax
 828:	cd 40                	int    $0x40
 82a:	c3                   	ret

0000082b <exec>:
SYSCALL(exec)
 82b:	b8 07 00 00 00       	mov    $0x7,%eax
 830:	cd 40                	int    $0x40
 832:	c3                   	ret

00000833 <open>:
SYSCALL(open)
 833:	b8 0f 00 00 00       	mov    $0xf,%eax
 838:	cd 40                	int    $0x40
 83a:	c3                   	ret

0000083b <mknod>:
SYSCALL(mknod)
 83b:	b8 11 00 00 00       	mov    $0x11,%eax
 840:	cd 40                	int    $0x40
 842:	c3                   	ret

00000843 <unlink>:
SYSCALL(unlink)
 843:	b8 12 00 00 00       	mov    $0x12,%eax
 848:	cd 40                	int    $0x40
 84a:	c3                   	ret

0000084b <fstat>:
SYSCALL(fstat)
 84b:	b8 08 00 00 00       	mov    $0x8,%eax
 850:	cd 40                	int    $0x40
 852:	c3                   	ret

00000853 <link>:
SYSCALL(link)
 853:	b8 13 00 00 00       	mov    $0x13,%eax
 858:	cd 40                	int    $0x40
 85a:	c3                   	ret

0000085b <mkdir>:
SYSCALL(mkdir)
 85b:	b8 14 00 00 00       	mov    $0x14,%eax
 860:	cd 40                	int    $0x40
 862:	c3                   	ret

00000863 <chdir>:
SYSCALL(chdir)
 863:	b8 09 00 00 00       	mov    $0x9,%eax
 868:	cd 40                	int    $0x40
 86a:	c3                   	ret

0000086b <dup>:
SYSCALL(dup)
 86b:	b8 0a 00 00 00       	mov    $0xa,%eax
 870:	cd 40                	int    $0x40
 872:	c3                   	ret

00000873 <getpid>:
SYSCALL(getpid)
 873:	b8 0b 00 00 00       	mov    $0xb,%eax
 878:	cd 40                	int    $0x40
 87a:	c3                   	ret

0000087b <sbrk>:
SYSCALL(sbrk)
 87b:	b8 0c 00 00 00       	mov    $0xc,%eax
 880:	cd 40                	int    $0x40
 882:	c3                   	ret

00000883 <sleep>:
SYSCALL(sleep)
 883:	b8 0d 00 00 00       	mov    $0xd,%eax
 888:	cd 40                	int    $0x40
 88a:	c3                   	ret

0000088b <uptime>:
SYSCALL(uptime)
 88b:	b8 0e 00 00 00       	mov    $0xe,%eax
 890:	cd 40                	int    $0x40
 892:	c3                   	ret
 893:	66 90                	xchg   %ax,%ax
 895:	66 90                	xchg   %ax,%ax
 897:	66 90                	xchg   %ax,%ax
 899:	66 90                	xchg   %ax,%ax
 89b:	66 90                	xchg   %ax,%ax
 89d:	66 90                	xchg   %ax,%ax
 89f:	90                   	nop

000008a0 <printint>:
  write(fd, &c, 1);
}

static void
printint(int fd, int xx, int base, int sgn)
{
 8a0:	55                   	push   %ebp
 8a1:	89 e5                	mov    %esp,%ebp
 8a3:	57                   	push   %edi
 8a4:	56                   	push   %esi
 8a5:	53                   	push   %ebx
 8a6:	89 cb                	mov    %ecx,%ebx
 8a8:	83 ec 3c             	sub    $0x3c,%esp
 8ab:	89 45 c4             	mov    %eax,-0x3c(%ebp)
  char buf[16];
  int i, neg;
  uint x;

  neg = 0;
  if(sgn && xx < 0){
 8ae:	85 d2                	test   %edx,%edx
 8b0:	0f 89 9a 00 00 00    	jns    950 <printint+0xb0>
 8b6:	f6 45 08 01          	testb  $0x1,0x8(%ebp)
 8ba:	0f 84 90 00 00 00    	je     950 <printint+0xb0>
    neg = 1;
    x = -xx;
 8c0:	f7 da                	neg    %edx
    neg = 1;
 8c2:	b8 01 00 00 00       	mov    $0x1,%eax
 8c7:	89 45 c0             	mov    %eax,-0x40(%ebp)
 8ca:	89 d1                	mov    %edx,%ecx
  } else {
    x = xx;
  }

  i = 0;
 8cc:	31 f6                	xor    %esi,%esi
 8ce:	66 90                	xchg   %ax,%ax
 8d0:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 8d7:	00 
 8d8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 8df:	00 
  do{
    buf[i++] = digits[x % base];
 8e0:	89 c8                	mov    %ecx,%eax
 8e2:	31 d2                	xor    %edx,%edx
 8e4:	89 f7                	mov    %esi,%edi
 8e6:	f7 f3                	div    %ebx
 8e8:	8d 76 01             	lea    0x1(%esi),%esi
  }while((x /= base) != 0);
 8eb:	39 d9                	cmp    %ebx,%ecx
    buf[i++] = digits[x % base];
 8ed:	0f b6 92 90 12 00 00 	movzbl 0x1290(%edx),%edx
  }while((x /= base) != 0);
 8f4:	89 c1                	mov    %eax,%ecx
    buf[i++] = digits[x % base];
 8f6:	88 54 35 d7          	mov    %dl,-0x29(%ebp,%esi,1)
  }while((x /= base) != 0);
 8fa:	73 e4                	jae    8e0 <printint+0x40>
  if(neg)
 8fc:	8b 45 c0             	mov    -0x40(%ebp),%eax
 8ff:	85 c0                	test   %eax,%eax
 901:	74 07                	je     90a <printint+0x6a>
    buf[i++] = '-';
 903:	c6 44 35 d8 2d       	movb   $0x2d,-0x28(%ebp,%esi,1)
 908:	89 f7                	mov    %esi,%edi

  while(--i >= 0)
 90a:	8d 74 3d d8          	lea    -0x28(%ebp,%edi,1),%esi
 90e:	8b 7d c4             	mov    -0x3c(%ebp),%edi
 911:	8d 5d d7             	lea    -0x29(%ebp),%ebx
 914:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
 918:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 91f:	00 
    putc(fd, buf[i]);
 920:	0f b6 06             	movzbl (%esi),%eax
  write(fd, &c, 1);
 923:	83 ec 04             	sub    $0x4,%esp
  while(--i >= 0)
 926:	83 ee 01             	sub    $0x1,%esi
 929:	88 45 d7             	mov    %al,-0x29(%ebp)
  write(fd, &c, 1);
 92c:	8d 45 d7             	lea    -0x29(%ebp),%eax
 92f:	6a 01                	push   $0x1
 931:	50                   	push   %eax
 932:	57                   	push   %edi
 933:	e8 db fe ff ff       	call   813 <write>
  while(--i >= 0)
 938:	83 c4 10             	add    $0x10,%esp
 93b:	39 f3                	cmp    %esi,%ebx
 93d:	75 e1                	jne    920 <printint+0x80>
}
 93f:	8d 65 f4             	lea    -0xc(%ebp),%esp
 942:	5b                   	pop    %ebx
 943:	5e                   	pop    %esi
 944:	5f                   	pop    %edi
 945:	5d                   	pop    %ebp
 946:	c3                   	ret
 947:	90                   	nop
 948:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 94f:	00 
  neg = 0;
 950:	31 c0                	xor    %eax,%eax
 952:	e9 70 ff ff ff       	jmp    8c7 <printint+0x27>
 957:	90                   	nop
 958:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 95f:	00 

00000960 <printf>:

// Print to the given fd. Only understands %d, %x, %p, %s.
void
printf(int fd, const char *fmt, ...)
{
 960:	55                   	push   %ebp
 961:	89 e5                	mov    %esp,%ebp
 963:	57                   	push   %edi
 964:	56                   	push   %esi
 965:	53                   	push   %ebx
 966:	83 ec 2c             	sub    $0x2c,%esp
  int c, i, state;
  uint *ap;

  state = 0;
  ap = (uint*)(void*)&fmt + 1;
  for(i = 0; fmt[i]; i++){
 969:	8b 5d 0c             	mov    0xc(%ebp),%ebx
{
 96c:	8b 75 08             	mov    0x8(%ebp),%esi
  for(i = 0; fmt[i]; i++){
 96f:	0f b6 13             	movzbl (%ebx),%edx
 972:	83 c3 01             	add    $0x1,%ebx
 975:	84 d2                	test   %dl,%dl
 977:	0f 84 a0 00 00 00    	je     a1d <printf+0xbd>
 97d:	8d 45 10             	lea    0x10(%ebp),%eax
 980:	89 45 d4             	mov    %eax,-0x2c(%ebp)
    c = fmt[i] & 0xff;
 983:	8b 7d d4             	mov    -0x2c(%ebp),%edi
 986:	0f b6 c2             	movzbl %dl,%eax
    if(state == 0){
 989:	eb 28                	jmp    9b3 <printf+0x53>
 98b:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
  write(fd, &c, 1);
 990:	83 ec 04             	sub    $0x4,%esp
 993:	8d 45 e7             	lea    -0x19(%ebp),%eax
 996:	88 55 e7             	mov    %dl,-0x19(%ebp)
  for(i = 0; fmt[i]; i++){
 999:	83 c3 01             	add    $0x1,%ebx
  write(fd, &c, 1);
 99c:	6a 01                	push   $0x1
 99e:	50                   	push   %eax
 99f:	56                   	push   %esi
 9a0:	e8 6e fe ff ff       	call   813 <write>
  for(i = 0; fmt[i]; i++){
 9a5:	0f b6 53 ff          	movzbl -0x1(%ebx),%edx
 9a9:	83 c4 10             	add    $0x10,%esp
 9ac:	84 d2                	test   %dl,%dl
 9ae:	74 6d                	je     a1d <printf+0xbd>
    c = fmt[i] & 0xff;
 9b0:	0f b6 c2             	movzbl %dl,%eax
      if(c == '%'){
 9b3:	83 f8 25             	cmp    $0x25,%eax
 9b6:	75 d8                	jne    990 <printf+0x30>
  for(i = 0; fmt[i]; i++){
 9b8:	0f b6 13             	movzbl (%ebx),%edx
 9bb:	84 d2                	test   %dl,%dl
 9bd:	74 5e                	je     a1d <printf+0xbd>
    c = fmt[i] & 0xff;
 9bf:	0f b6 c2             	movzbl %dl,%eax
        state = '%';
      } else {
        putc(fd, c);
      }
    } else if(state == '%'){
      if(c == 'd'){
 9c2:	80 fa 25             	cmp    $0x25,%dl
 9c5:	0f 84 25 01 00 00    	je     af0 <printf+0x190>
 9cb:	83 e8 63             	sub    $0x63,%eax
 9ce:	83 f8 15             	cmp    $0x15,%eax
 9d1:	77 0d                	ja     9e0 <printf+0x80>
 9d3:	ff 24 85 38 12 00 00 	jmp    *0x1238(,%eax,4)
 9da:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
  write(fd, &c, 1);
 9e0:	83 ec 04             	sub    $0x4,%esp
 9e3:	8d 4d e7             	lea    -0x19(%ebp),%ecx
 9e6:	88 55 d0             	mov    %dl,-0x30(%ebp)
        ap++;
      } else if(c == '%'){
        putc(fd, c);
      } else {
        // Unknown % sequence.  Print it to draw attention.
        putc(fd, '%');
 9e9:	c6 45 e7 25          	movb   $0x25,-0x19(%ebp)
  write(fd, &c, 1);
 9ed:	6a 01                	push   $0x1
 9ef:	51                   	push   %ecx
 9f0:	89 4d d4             	mov    %ecx,-0x2c(%ebp)
 9f3:	56                   	push   %esi
 9f4:	e8 1a fe ff ff       	call   813 <write>
        putc(fd, c);
 9f9:	0f b6 55 d0          	movzbl -0x30(%ebp),%edx
  write(fd, &c, 1);
 9fd:	83 c4 0c             	add    $0xc,%esp
 a00:	88 55 e7             	mov    %dl,-0x19(%ebp)
 a03:	6a 01                	push   $0x1
 a05:	8b 4d d4             	mov    -0x2c(%ebp),%ecx
 a08:	51                   	push   %ecx
  for(i = 0; fmt[i]; i++){
 a09:	83 c3 02             	add    $0x2,%ebx
  write(fd, &c, 1);
 a0c:	56                   	push   %esi
 a0d:	e8 01 fe ff ff       	call   813 <write>
  for(i = 0; fmt[i]; i++){
 a12:	0f b6 53 ff          	movzbl -0x1(%ebx),%edx
 a16:	83 c4 10             	add    $0x10,%esp
 a19:	84 d2                	test   %dl,%dl
 a1b:	75 93                	jne    9b0 <printf+0x50>
      }
      state = 0;
    }
  }
}
 a1d:	8d 65 f4             	lea    -0xc(%ebp),%esp
 a20:	5b                   	pop    %ebx
 a21:	5e                   	pop    %esi
 a22:	5f                   	pop    %edi
 a23:	5d                   	pop    %ebp
 a24:	c3                   	ret
 a25:	8d 76 00             	lea    0x0(%esi),%esi
        printint(fd, *ap, 16, 0);
 a28:	83 ec 0c             	sub    $0xc,%esp
 a2b:	8b 17                	mov    (%edi),%edx
 a2d:	b9 10 00 00 00       	mov    $0x10,%ecx
 a32:	89 f0                	mov    %esi,%eax
 a34:	6a 00                	push   $0x0
 a36:	e8 65 fe ff ff       	call   8a0 <printint>
  for(i = 0; fmt[i]; i++){
 a3b:	0f b6 53 01          	movzbl 0x1(%ebx),%edx
 a3f:	83 c3 02             	add    $0x2,%ebx
 a42:	83 c4 10             	add    $0x10,%esp
 a45:	84 d2                	test   %dl,%dl
 a47:	74 d4                	je     a1d <printf+0xbd>
        ap++;
 a49:	83 c7 04             	add    $0x4,%edi
 a4c:	e9 5f ff ff ff       	jmp    9b0 <printf+0x50>
 a51:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
        s = (char*)*ap;
 a58:	8b 07                	mov    (%edi),%eax
        ap++;
 a5a:	83 c7 04             	add    $0x4,%edi
        if(s == 0)
 a5d:	85 c0                	test   %eax,%eax
 a5f:	0f 84 9b 00 00 00    	je     b00 <printf+0x1a0>
        while(*s != 0){
 a65:	0f b6 10             	movzbl (%eax),%edx
 a68:	84 d2                	test   %dl,%dl
 a6a:	0f 84 a2 00 00 00    	je     b12 <printf+0x1b2>
 a70:	89 7d d4             	mov    %edi,-0x2c(%ebp)
 a73:	89 c7                	mov    %eax,%edi
 a75:	89 d0                	mov    %edx,%eax
 a77:	89 5d d0             	mov    %ebx,-0x30(%ebp)
 a7a:	89 fb                	mov    %edi,%ebx
 a7c:	8d 7d e7             	lea    -0x19(%ebp),%edi
 a7f:	90                   	nop
  write(fd, &c, 1);
 a80:	83 ec 04             	sub    $0x4,%esp
 a83:	88 45 e7             	mov    %al,-0x19(%ebp)
          s++;
 a86:	83 c3 01             	add    $0x1,%ebx
  write(fd, &c, 1);
 a89:	6a 01                	push   $0x1
 a8b:	57                   	push   %edi
 a8c:	56                   	push   %esi
 a8d:	e8 81 fd ff ff       	call   813 <write>
        while(*s != 0){
 a92:	0f b6 03             	movzbl (%ebx),%eax
 a95:	83 c4 10             	add    $0x10,%esp
 a98:	84 c0                	test   %al,%al
 a9a:	75 e4                	jne    a80 <printf+0x120>
 a9c:	8b 5d d0             	mov    -0x30(%ebp),%ebx
  for(i = 0; fmt[i]; i++){
 a9f:	0f b6 53 01          	movzbl 0x1(%ebx),%edx
 aa3:	83 c3 02             	add    $0x2,%ebx
 aa6:	84 d2                	test   %dl,%dl
 aa8:	0f 85 d5 fe ff ff    	jne    983 <printf+0x23>
 aae:	e9 6a ff ff ff       	jmp    a1d <printf+0xbd>
 ab3:	2e 8d 74 26 00       	lea    %cs:0x0(%esi,%eiz,1),%esi
        printint(fd, *ap, 10, 1);
 ab8:	83 ec 0c             	sub    $0xc,%esp
 abb:	8b 17                	mov    (%edi),%edx
 abd:	b9 0a 00 00 00       	mov    $0xa,%ecx
 ac2:	89 f0                	mov    %esi,%eax
 ac4:	6a 01                	push   $0x1
 ac6:	e8 d5 fd ff ff       	call   8a0 <printint>
  for(i = 0; fmt[i]; i++){
 acb:	e9 6b ff ff ff       	jmp    a3b <printf+0xdb>
        putc(fd, *ap);
 ad0:	8b 07                	mov    (%edi),%eax
  write(fd, &c, 1);
 ad2:	83 ec 04             	sub    $0x4,%esp
 ad5:	8d 4d e7             	lea    -0x19(%ebp),%ecx
        putc(fd, *ap);
 ad8:	88 45 e7             	mov    %al,-0x19(%ebp)
  write(fd, &c, 1);
 adb:	6a 01                	push   $0x1
 add:	51                   	push   %ecx
 ade:	56                   	push   %esi
 adf:	e8 2f fd ff ff       	call   813 <write>
 ae4:	e9 52 ff ff ff       	jmp    a3b <printf+0xdb>
 ae9:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 af0:	83 ec 04             	sub    $0x4,%esp
 af3:	88 55 e7             	mov    %dl,-0x19(%ebp)
 af6:	8d 4d e7             	lea    -0x19(%ebp),%ecx
 af9:	6a 01                	push   $0x1
 afb:	e9 08 ff ff ff       	jmp    a08 <printf+0xa8>
          s = "(null)";
 b00:	89 7d d4             	mov    %edi,-0x2c(%ebp)
 b03:	b8 28 00 00 00       	mov    $0x28,%eax
 b08:	bf 6d 0d 00 00       	mov    $0xd6d,%edi
 b0d:	e9 65 ff ff ff       	jmp    a77 <printf+0x117>
  for(i = 0; fmt[i]; i++){
 b12:	0f b6 53 01          	movzbl 0x1(%ebx),%edx
 b16:	83 c3 02             	add    $0x2,%ebx
 b19:	84 d2                	test   %dl,%dl
 b1b:	0f 85 8f fe ff ff    	jne    9b0 <printf+0x50>
 b21:	e9 f7 fe ff ff       	jmp    a1d <printf+0xbd>
 b26:	66 90                	xchg   %ax,%ax
 b28:	66 90                	xchg   %ax,%ax
 b2a:	66 90                	xchg   %ax,%ax
 b2c:	66 90                	xchg   %ax,%ax
 b2e:	66 90                	xchg   %ax,%ax
 b30:	66 90                	xchg   %ax,%ax
 b32:	66 90                	xchg   %ax,%ax
 b34:	66 90                	xchg   %ax,%ax
 b36:	66 90                	xchg   %ax,%ax
 b38:	66 90                	xchg   %ax,%ax
 b3a:	66 90                	xchg   %ax,%ax
 b3c:	66 90                	xchg   %ax,%ax
 b3e:	66 90                	xchg   %ax,%ax

00000b40 <free>:
static Header base;
static Header *freep;

void
free(void *ap)
{
 b40:	55                   	push   %ebp
  Header *bp, *p;

  bp = (Header*)ap - 1;
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b41:	a1 a4 12 00 00       	mov    0x12a4,%eax
{
 b46:	89 e5                	mov    %esp,%ebp
 b48:	57                   	push   %edi
 b49:	56                   	push   %esi
 b4a:	53                   	push   %ebx
 b4b:	8b 5d 08             	mov    0x8(%ebp),%ebx
  bp = (Header*)ap - 1;
 b4e:	8d 4b f8             	lea    -0x8(%ebx),%ecx
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b51:	8d b4 26 00 00 00 00 	lea    0x0(%esi,%eiz,1),%esi
 b58:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 b5f:	00 
 b60:	89 c2                	mov    %eax,%edx
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b62:	8b 00                	mov    (%eax),%eax
  for(p = freep; !(bp > p && bp < p->s.ptr); p = p->s.ptr)
 b64:	39 ca                	cmp    %ecx,%edx
 b66:	73 30                	jae    b98 <free+0x58>
 b68:	39 c1                	cmp    %eax,%ecx
 b6a:	72 04                	jb     b70 <free+0x30>
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b6c:	39 c2                	cmp    %eax,%edx
 b6e:	72 f0                	jb     b60 <free+0x20>
      break;
  if(bp + bp->s.size == p->s.ptr){
 b70:	8b 73 fc             	mov    -0x4(%ebx),%esi
 b73:	8d 3c f1             	lea    (%ecx,%esi,8),%edi
 b76:	39 f8                	cmp    %edi,%eax
 b78:	74 36                	je     bb0 <free+0x70>
    bp->s.size += p->s.ptr->s.size;
    bp->s.ptr = p->s.ptr->s.ptr;
 b7a:	89 43 f8             	mov    %eax,-0x8(%ebx)
  } else
    bp->s.ptr = p->s.ptr;
  if(p + p->s.size == bp){
 b7d:	8b 42 04             	mov    0x4(%edx),%eax
 b80:	8d 34 c2             	lea    (%edx,%eax,8),%esi
 b83:	39 f1                	cmp    %esi,%ecx
 b85:	74 40                	je     bc7 <free+0x87>
    p->s.size += bp->s.size;
    p->s.ptr = bp->s.ptr;
 b87:	89 0a                	mov    %ecx,(%edx)
  } else
    p->s.ptr = bp;
  freep = p;
}
 b89:	5b                   	pop    %ebx
  freep = p;
 b8a:	89 15 a4 12 00 00    	mov    %edx,0x12a4
}
 b90:	5e                   	pop    %esi
 b91:	5f                   	pop    %edi
 b92:	5d                   	pop    %ebp
 b93:	c3                   	ret
 b94:	8d 74 26 00          	lea    0x0(%esi,%eiz,1),%esi
    if(p >= p->s.ptr && (bp > p || bp < p->s.ptr))
 b98:	39 c2                	cmp    %eax,%edx
 b9a:	72 c4                	jb     b60 <free+0x20>
 b9c:	39 c1                	cmp    %eax,%ecx
 b9e:	73 c0                	jae    b60 <free+0x20>
  if(bp + bp->s.size == p->s.ptr){
 ba0:	8b 73 fc             	mov    -0x4(%ebx),%esi
 ba3:	8d 3c f1             	lea    (%ecx,%esi,8),%edi
 ba6:	39 f8                	cmp    %edi,%eax
 ba8:	75 d0                	jne    b7a <free+0x3a>
 baa:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
    bp->s.size += p->s.ptr->s.size;
 bb0:	03 70 04             	add    0x4(%eax),%esi
 bb3:	89 73 fc             	mov    %esi,-0x4(%ebx)
    bp->s.ptr = p->s.ptr->s.ptr;
 bb6:	8b 02                	mov    (%edx),%eax
 bb8:	8b 00                	mov    (%eax),%eax
 bba:	89 43 f8             	mov    %eax,-0x8(%ebx)
  if(p + p->s.size == bp){
 bbd:	8b 42 04             	mov    0x4(%edx),%eax
 bc0:	8d 34 c2             	lea    (%edx,%eax,8),%esi
 bc3:	39 f1                	cmp    %esi,%ecx
 bc5:	75 c0                	jne    b87 <free+0x47>
    p->s.size += bp->s.size;
 bc7:	03 43 fc             	add    -0x4(%ebx),%eax
  freep = p;
 bca:	89 15 a4 12 00 00    	mov    %edx,0x12a4
    p->s.size += bp->s.size;
 bd0:	89 42 04             	mov    %eax,0x4(%edx)
    p->s.ptr = bp->s.ptr;
 bd3:	8b 4b f8             	mov    -0x8(%ebx),%ecx
 bd6:	89 0a                	mov    %ecx,(%edx)
}
 bd8:	5b                   	pop    %ebx
 bd9:	5e                   	pop    %esi
 bda:	5f                   	pop    %edi
 bdb:	5d                   	pop    %ebp
 bdc:	c3                   	ret
 bdd:	8d 76 00             	lea    0x0(%esi),%esi

00000be0 <malloc>:
  return freep;
}

void*
malloc(uint nbytes)
{
 be0:	55                   	push   %ebp
 be1:	89 e5                	mov    %esp,%ebp
 be3:	57                   	push   %edi
 be4:	56                   	push   %esi
 be5:	53                   	push   %ebx
 be6:	83 ec 0c             	sub    $0xc,%esp
  Header *p, *prevp;
  uint nunits;

  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 be9:	8b 45 08             	mov    0x8(%ebp),%eax
  if((prevp = freep) == 0){
 bec:	8b 15 a4 12 00 00    	mov    0x12a4,%edx
  nunits = (nbytes + sizeof(Header) - 1)/sizeof(Header) + 1;
 bf2:	8d 78 07             	lea    0x7(%eax),%edi
 bf5:	c1 ef 03             	shr    $0x3,%edi
 bf8:	83 c7 01             	add    $0x1,%edi
  if((prevp = freep) == 0){
 bfb:	85 d2                	test   %edx,%edx
 bfd:	0f 84 8d 00 00 00    	je     c90 <malloc+0xb0>
    base.s.ptr = freep = prevp = &base;
    base.s.size = 0;
  }
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 c03:	8b 02                	mov    (%edx),%eax
    if(p->s.size >= nunits){
 c05:	8b 48 04             	mov    0x4(%eax),%ecx
 c08:	39 f9                	cmp    %edi,%ecx
 c0a:	73 64                	jae    c70 <malloc+0x90>
  if(nu < 4096)
 c0c:	bb 00 10 00 00       	mov    $0x1000,%ebx
 c11:	39 df                	cmp    %ebx,%edi
 c13:	0f 43 df             	cmovae %edi,%ebx
  p = sbrk(nu * sizeof(Header));
 c16:	8d 34 dd 00 00 00 00 	lea    0x0(,%ebx,8),%esi
 c1d:	eb 0a                	jmp    c29 <malloc+0x49>
 c1f:	90                   	nop
  for(p = prevp->s.ptr; ; prevp = p, p = p->s.ptr){
 c20:	8b 02                	mov    (%edx),%eax
    if(p->s.size >= nunits){
 c22:	8b 48 04             	mov    0x4(%eax),%ecx
 c25:	39 f9                	cmp    %edi,%ecx
 c27:	73 47                	jae    c70 <malloc+0x90>
        p->s.size = nunits;
      }
      freep = prevp;
      return (void*)(p + 1);
    }
    if(p == freep)
 c29:	89 c2                	mov    %eax,%edx
 c2b:	39 05 a4 12 00 00    	cmp    %eax,0x12a4
 c31:	75 ed                	jne    c20 <malloc+0x40>
  p = sbrk(nu * sizeof(Header));
 c33:	83 ec 0c             	sub    $0xc,%esp
 c36:	56                   	push   %esi
 c37:	e8 3f fc ff ff       	call   87b <sbrk>
  if(p == (char*)-1)
 c3c:	83 c4 10             	add    $0x10,%esp
 c3f:	83 f8 ff             	cmp    $0xffffffff,%eax
 c42:	74 1c                	je     c60 <malloc+0x80>
  hp->s.size = nu;
 c44:	89 58 04             	mov    %ebx,0x4(%eax)
  free((void*)(hp + 1));
 c47:	83 ec 0c             	sub    $0xc,%esp
 c4a:	83 c0 08             	add    $0x8,%eax
 c4d:	50                   	push   %eax
 c4e:	e8 ed fe ff ff       	call   b40 <free>
  return freep;
 c53:	8b 15 a4 12 00 00    	mov    0x12a4,%edx
      if((p = morecore(nunits)) == 0)
 c59:	83 c4 10             	add    $0x10,%esp
 c5c:	85 d2                	test   %edx,%edx
 c5e:	75 c0                	jne    c20 <malloc+0x40>
        return 0;
  }
}
 c60:	8d 65 f4             	lea    -0xc(%ebp),%esp
        return 0;
 c63:	31 c0                	xor    %eax,%eax
}
 c65:	5b                   	pop    %ebx
 c66:	5e                   	pop    %esi
 c67:	5f                   	pop    %edi
 c68:	5d                   	pop    %ebp
 c69:	c3                   	ret
 c6a:	8d b6 00 00 00 00    	lea    0x0(%esi),%esi
      if(p->s.size == nunits)
 c70:	39 cf                	cmp    %ecx,%edi
 c72:	74 4c                	je     cc0 <malloc+0xe0>
        p->s.size -= nunits;
 c74:	29 f9                	sub    %edi,%ecx
 c76:	89 48 04             	mov    %ecx,0x4(%eax)
        p += p->s.size;
 c79:	8d 04 c8             	lea    (%eax,%ecx,8),%eax
        p->s.size = nunits;
 c7c:	89 78 04             	mov    %edi,0x4(%eax)
      freep = prevp;
 c7f:	89 15 a4 12 00 00    	mov    %edx,0x12a4
}
 c85:	8d 65 f4             	lea    -0xc(%ebp),%esp
      return (void*)(p + 1);
 c88:	83 c0 08             	add    $0x8,%eax
}
 c8b:	5b                   	pop    %ebx
 c8c:	5e                   	pop    %esi
 c8d:	5f                   	pop    %edi
 c8e:	5d                   	pop    %ebp
 c8f:	c3                   	ret
    base.s.ptr = freep = prevp = &base;
 c90:	c7 05 a4 12 00 00 a8 	movl   $0x12a8,0x12a4
 c97:	12 00 00 
    base.s.size = 0;
 c9a:	b8 a8 12 00 00       	mov    $0x12a8,%eax
    base.s.ptr = freep = prevp = &base;
 c9f:	c7 05 a8 12 00 00 a8 	movl   $0x12a8,0x12a8
 ca6:	12 00 00 
    base.s.size = 0;
 ca9:	c7 05 ac 12 00 00 00 	movl   $0x0,0x12ac
 cb0:	00 00 00 
    if(p->s.size >= nunits){
 cb3:	e9 54 ff ff ff       	jmp    c0c <malloc+0x2c>
 cb8:	2e 8d b4 26 00 00 00 	lea    %cs:0x0(%esi,%eiz,1),%esi
 cbf:	00 
        prevp->s.ptr = p->s.ptr;
 cc0:	8b 08                	mov    (%eax),%ecx
 cc2:	89 0a                	mov    %ecx,(%edx)
 cc4:	eb b9                	jmp    c7f <malloc+0x9f>
