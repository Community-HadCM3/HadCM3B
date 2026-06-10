!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:44 $]
!   Author       [$Author: frpb $]
!=======================================================================
      INTEGER GCG_SYNC_FLAG(MAX_GROUP), GCG_SYNC_BARRIER(MAX_GROUP),
     $ APAD1(GC__STREAM_PAD), APAD2(GC__STREAM_PAD), 
     $ APAD3(GC__STREAM_PAD)
      COMMON/GCG_BARRIER_COMMON/APAD1, GCG_SYNC_FLAG, APAD2,
     $ GCG_SYNC_BARRIER, APAD3
