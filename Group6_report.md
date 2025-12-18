# CSE 323 Operating Systems Project Report
## Group 6

---

## 1. Project Goals

We picked two features from the xv6 project list for this semester. The first one is Multi-Level Feedback Queue scheduler from Section H.2 and the second one is Extent-Based File System from Section H.8. We thought combining scheduling and file system would give us a complete picture of how an OS works internally.

The default xv6 uses a simple round-robin scheduler. It just loops through all processes and runs whichever one is ready. This is fair in a basic sense but it does not care about what kind of process is running. A user typing in terminal gets the same treatment as a heavy computation job. This causes problems in shared environments like computer labs where multiple users work on the same machine.

Our MLFQ implementation fixes this by having three priority queues. Short interactive jobs stay in the high priority queue and get quick response. CPU heavy jobs gradually move to lower queues where they get longer time slices but have to wait more. This way everyone gets fair treatment based on their actual behavior rather than just taking turns blindly.

For the file system part, xv6 uses direct block pointers in inodes. Each file stores a list of individual block numbers. This works fine for small files but becomes inefficient for large sequential files because you need many pointers. Our extent-based approach stores start block and length pairs instead. A file that uses blocks 100 to 150 only needs one extent entry instead of 50 separate pointers. By switching to an extent-based approach disk fragmentation is significantly reduced, sequential read and write performance improves, block translation logic becomes simpler, and the file system structure aligns better with real-world designs.

---

## 2. Modifications

### 2.1 MLFQ Scheduler

The MLFQ implementation required changes in three main files. In proc.h we added definitions for three queue levels and time quantum values. We also added three new fields to the process structure to track which queue a process belongs to and how many ticks it has used.

The main challenge was designing the queue data structure. We created an array of three queues where each queue holds process pointers. The tricky part was making sure processes do not get added twice and handling the case when a process exits or sleeps.

We wrote several functions to manage the queues. The enqueue function adds a process to a specific queue. It first checks if the process is already there to avoid duplicates. The dequeue function finds and removes the first runnable process from a queue. We had to shift all remaining elements when removing from the middle. The movement functions handle promotion and demotion. When a process uses up its time quantum it gets demoted to a lower queue. When a process wakes up from sleeping it can get promoted because sleeping usually means it was waiting for IO which indicates interactive behavior. The priority boost function prevents starvation. Without it a process stuck in the lowest queue might never run if higher queues always have work. Every 100 ticks we move all processes back to the highest queue. This gives everyone a fresh start periodically.

We had to modify existing xv6 functions to integrate our queue system. The pinit function now calls our queue initialization. The allocproc function sets up MLFQ fields for new processes. The fork function adds child processes to the high priority queue. The exit function removes processes from their queue. The wakeup function re-adds sleeping processes to their queue.

### 2.2 Extent-Based File System

During implementation, several challenges were encountered. Modifying the on-disk inode format without breaking compatibility was difficult. Maintaining consistency between inode metadata and the block bitmap required careful attention. Correctly freeing disk space when files are deleted or truncated was another challenge. Debugging file system behavior with limited tooling made things harder. All changes were tested incrementally to avoid corruption of the file system image.

The on-disk inode structure was extended to store extents instead of individual block pointers. Each extent records a starting block number and the number of contiguous blocks. An extent count field tracks how many extents are currently active for a file.

The mkfs utility was updated accordingly. During file system creation inodes are initialized with zero extents. File size and metadata fields are set consistently. Bitmap blocks are written correctly using the existing balloc logic in mkfs. The helper routines winode, rinode, and ialloc are responsible for inode initialization and disk writes. These functions ensure that the modified inode format is written to and read from disk correctly.

The block allocation logic was redesigned to support contiguous allocation. In the original xv6 implementation, block allocation occurs one block at a time by scanning the bitmap. In the modified design, the allocator searches for a sequence of free blocks large enough to satisfy an extent request. For deallocation, the logic frees an entire extent rather than a single block. All blocks belonging to the extent are marked free in the bitmap, ensuring correct reuse of disk space.

The readi and writei routines were updated to work with extents. Instead of indexing direct or indirect block pointers, logical block numbers are translated by walking through the inode's extent list. This approach allows read and write operations to seamlessly cross extent boundaries. When writing data, new extents are allocated only when existing extents are full.

---

## 3. Evaluation

### 3.1 MLFQ Testing

We wrote test programs to verify our implementation works correctly. The mlfq_test program runs five different tests. It creates an interactive process that sleeps frequently. It creates a CPU heavy process that does continuous computation. It creates a process that yields voluntarily. It runs all three types together to see how they interact. It mixes interactive and batch workloads.

We also wrote a graph_data program that outputs CSV formatted data showing how processes move between queues over time. Running this program produces output that we used to create graphs. The data shows processes starting in Q0 then getting demoted to Q1 and Q2 as they use CPU. When the boost happens all processes return to Q0. We plotted this data to visualize the queue distribution over time.

When xv6 boots with our modifications it prints "MLFQ: Initialized 3 priority queues" which confirms the queue system is active. The mlfq_status function can be called to see detailed information about all processes including their current queue level and tick counts.

Comparing to default xv6, our version gives better response time to interactive processes. In the default scheduler a user typing commands has to wait while CPU heavy jobs run. In our version the typing process stays in Q0 and gets scheduled quickly while the heavy job moves to Q2.

### 3.2 File System Testing

The modified file system was evaluated against the default xv6 file system using the following tests. Writing large sequential files. Reading back data to verify correctness. Creating and deleting files repeatedly to test block reuse. All tests were performed on a fresh file system image to ensure consistency.

Simple user-level programs were written to append data repeatedly to a file, read large files sequentially, and stress test allocation and deallocation by file creation and deletion. These programs confirmed both functional correctness and stability of the modified file system.

Comparing the results, the default xv6 uses single block allocation while our modified version uses contiguous extent allocation. The default has high fragmentation while ours is reduced. Sequential IO is slower in default and faster in our version. Block translation is pointer-based in default and extent-based in ours. Space reuse works correctly in both implementations.

---

## 4. Conclusions

### 4.1 Limitations

Due to time constraints, the following features were not implemented. Dynamic merging of adjacent extents was not done. Online defragmentation was not implemented. Support for unbounded numbers of extents per inode was left out.

### 4.2 Future Improvements

The current implementation can be extended by allowing dynamic extent growth per inode. Improving allocation heuristics to reduce fragmentation further would help. Integrating extent allocation with journaling is another possibility.

### 4.3 Group Contributions

| Member | MLFQ Scheduler | File System |
|--------|----------------|-------------|
| Nahian | Queue architecture, enqueue/dequeue functions, movement logic, priority boost | Extent allocation logic, balloc modification, block-search algorithm |
| Zabir | Time quantum definitions, tick tracking, demotion/promotion rules | Inode structure redesign, extent format, mkfs updates |
| Easir | Main scheduler() loop, process dispatching, queue integration | readi/writei extent-aware implementation, block translation |

All members contributed to testing, debugging, and documentation.

---

**End of Report**
