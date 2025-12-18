struct cpu {
  uchar apicid;
  struct context *scheduler;
  struct taskstate ts;
  struct segdesc gdt[NSEGS];
  volatile uint started;
  int ncli;
  int intena;
  struct proc *proc;
};

extern struct cpu cpus[NCPU];
extern int ncpu;

struct context {
  uint edi;
  uint esi;
  uint ebx;
  uint ebp;
  uint eip;
};

enum procstate { UNUSED, EMBRYO, SLEEPING, RUNNABLE, RUNNING, ZOMBIE };

#define NQUEUE 3
#define QUEUE_HIGH 0
#define QUEUE_MID  1
#define QUEUE_LOW  2

#define QUANTUM_Q0 1
#define QUANTUM_Q1 2
#define QUANTUM_Q2 4

#define BOOST_INTERVAL 100

struct proc {
  uint sz;
  pde_t* pgdir;
  char *kstack;
  enum procstate state;
  int pid;
  struct proc *parent;
  struct trapframe *tf;
  struct context *context;
  void *chan;
  int killed;
  struct file *ofile[NOFILE];
  struct inode *cwd;
  char name[16];
  
  int queue_level;
  int ticks_used;
  int total_ticks;
};