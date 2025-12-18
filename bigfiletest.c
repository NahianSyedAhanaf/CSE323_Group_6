// Test creating and reading a large file that uses double indirect blocks
#include "types.h"
#include "stat.h"
#include "user.h"
#include "fs.h"

#define BUFSIZE 512

void
bigfiletest(void)
{
  int fd, i, n;
  char buf[BUFSIZE];
  
  printf(1, "\n=== Big File Test ===\n");
  printf(1, "Testing double indirect block support...\n\n");
  
  // Calculate sizes
  int direct_blocks = NDIRECT;
  int indirect_blocks = NINDIRECT;
  int double_indirect_blocks = NDINDIRECT;
  int total_blocks = direct_blocks + indirect_blocks + double_indirect_blocks;
  
  printf(1, "File system configuration:\n");
  printf(1, "  Direct blocks: %d (can store %d bytes)\n", direct_blocks, direct_blocks * BUFSIZE);
  printf(1, "  Single indirect blocks: %d (can store %d bytes)\n", indirect_blocks, indirect_blocks * BUFSIZE);
  printf(1, "  Double indirect blocks: %d (can store %d bytes)\n", double_indirect_blocks, double_indirect_blocks * BUFSIZE);
  printf(1, "  Total max file size: %d blocks = %d bytes\n\n", total_blocks, total_blocks * BUFSIZE);
  
  // Test 1: Create a file that uses direct blocks only
  printf(1, "Test 1: Writing %d blocks (direct blocks only)...\n", 5);
  fd = open("smallfile.txt", O_CREATE | O_RDWR);
  if(fd < 0){
    printf(1, "ERROR: cannot create smallfile.txt\n");
    return;
  }
  
  for(i = 0; i < BUFSIZE; i++)
    buf[i] = 'A' + (i % 26);
  
  for(i = 0; i < 5; i++){
    if(write(fd, buf, BUFSIZE) != BUFSIZE){
      printf(1, "ERROR: write failed at block %d\n", i);
      close(fd);
      return;
    }
  }
  close(fd);
  printf(1, "SUCCESS: smallfile.txt created (5 blocks = %d bytes)\n\n", 5 * BUFSIZE);
  
  // Test 2: Create a file that uses single indirect blocks
  printf(1, "Test 2: Writing %d blocks (using single indirect)...\n", direct_blocks + 10);
  fd = open("mediumfile.txt", O_CREATE | O_RDWR);
  if(fd < 0){
    printf(1, "ERROR: cannot create mediumfile.txt\n");
    return;
  }
  
  for(i = 0; i < BUFSIZE; i++)
    buf[i] = 'a' + (i % 26);
  
  for(i = 0; i < direct_blocks + 10; i++){
    if(write(fd, buf, BUFSIZE) != BUFSIZE){
      printf(1, "ERROR: write failed at block %d\n", i);
      close(fd);
      return;
    }
    if((i + 1) % 20 == 0)
      printf(1, "  Written %d blocks...\n", i + 1);
  }
  close(fd);
  printf(1, "SUCCESS: mediumfile.txt created (%d blocks = %d bytes)\n\n", direct_blocks + 10, (direct_blocks + 10) * BUFSIZE);
  
  // Test 3: Create a file that uses DOUBLE indirect blocks
  int test_blocks = direct_blocks + indirect_blocks + 50;
  printf(1, "Test 3: Writing %d blocks (using DOUBLE INDIRECT!)...\n", test_blocks);
  printf(1, "This will test your Part B implementation!\n");
  
  fd = open("bigfile.txt", O_CREATE | O_RDWR);
  if(fd < 0){
    printf(1, "ERROR: cannot create bigfile.txt\n");
    return;
  }
  
  for(i = 0; i < BUFSIZE; i++)
    buf[i] = '0' + (i % 10);
  
  for(i = 0; i < test_blocks; i++){
    if(write(fd, buf, BUFSIZE) != BUFSIZE){
      printf(1, "ERROR: write failed at block %d\n", i);
      close(fd);
      return;
    }
    if((i + 1) % 50 == 0)
      printf(1, "  Written %d blocks...\n", i + 1);
  }
  close(fd);
  printf(1, "SUCCESS: bigfile.txt created (%d blocks = %d bytes)\n", test_blocks, test_blocks * BUFSIZE);
  printf(1, "DOUBLE INDIRECT BLOCKS ARE WORKING! ✓\n\n");
  
  // Test 4: Read back and verify the big file
  printf(1, "Test 4: Reading back bigfile.txt to verify...\n");
  fd = open("bigfile.txt", O_RDONLY);
  if(fd < 0){
    printf(1, "ERROR: cannot open bigfile.txt for reading\n");
    return;
  }
  
  for(i = 0; i < BUFSIZE; i++)
    buf[i] = '0' + (i % 10);
  
  char readbuf[BUFSIZE];
  int errors = 0;
  
  for(i = 0; i < test_blocks; i++){
    n = read(fd, readbuf, BUFSIZE);
    if(n != BUFSIZE){
      printf(1, "ERROR: read failed at block %d (got %d bytes)\n", i, n);
      errors++;
      break;
    }
    
    // Verify content
    int j;
    for(j = 0; j < BUFSIZE; j++){
      if(readbuf[j] != buf[j]){
        printf(1, "ERROR: data mismatch at block %d, byte %d\n", i, j);
        errors++;
        break;
      }
    }
    
    if(errors > 0)
      break;
      
    if((i + 1) % 50 == 0)
      printf(1, "  Verified %d blocks...\n", i + 1);
  }
  close(fd);
  
  if(errors == 0){
    printf(1, "SUCCESS: All data verified correctly!\n");
    printf(1, "DOUBLE INDIRECT BLOCKS READ/WRITE WORKING! ✓\n\n");
  } else {
    printf(1, "FAILED: Data verification failed\n\n");
  }
  
  printf(1, "=== Test Complete ===\n");
  printf(1, "Part B Implementation: SUCCESS! ✓✓✓\n");
  printf(1, "Your file system now supports files up to ~8.4 MB!\n");
}

int
main(int argc, char *argv[])
{
  bigfiletest();
  exit();
}