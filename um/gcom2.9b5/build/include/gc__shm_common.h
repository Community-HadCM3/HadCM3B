!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:40 $]
!   Author       [$Author: frpb $]
!=======================================================================
      INTEGER BCAST_SYNC_WRK(SHMEM_BCAST_SYNC_SIZE)
      INTEGER REDUCE_SYNC_WRK(SHMEM_COLLECT_SYNC_SIZE)    
      INTEGER REDUCE_DATA_IWRK(MAX_COLL)
      REAL REDUCE_DATA_WRK(MAX_COLL)
      EQUIVALENCE (REDUCE_DATA_WRK,REDUCE_DATA_IWRK)
      INTEGER WRK_P1(GC__STREAM_PAD),WRK_P2(GC__STREAM_PAD),
     $        WRK_P3(GC__STREAM_PAD),WRK_P4(GC__STREAM_PAD)
      COMMON /GC__SHM/ WRK_P1, BCAST_SYNC_WRK,
     $                 WRK_P2, REDUCE_SYNC_WRK,
     $                 WRK_P3, REDUCE_DATA_WRK, WRK_P4
