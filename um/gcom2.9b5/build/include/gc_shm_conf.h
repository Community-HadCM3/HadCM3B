!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.4.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:34 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GC.shmem_config
!   GCOM internals for SHMEM implementation
#if defined(SHM_SRC)
#define GC__SHM_GET  -9999
#define GC__SHM_PUT  -9998
#define GC__NAM_ALL  -9997
#define GC__NAM_CLEAR -1111

#define GC__SHM_DIR 1
#define GC__SHM_SAFE 2
#define GC__NAM_SAFE 3
#define GC__NAM_TIMEOUT 4

#if defined(FLP_32B)
#define GC__SHM_RECV SHMEM_GET4
#define GC__SHM_SEND SHMEM_PUT4
#else
#define GC__SHM_RECV SHMEM_GET
#define GC__SHM_SEND SHMEM_PUT
#endif
#endif
!============================================================
