!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:42 $]
!   Author       [$Author: frpb $]
!=======================================================================
      INTEGER GCG_SHM_WAIT(0:MAX_GROUP), GCG_SHM_WAIT_VALUE,
     $     GCG_SHM_CONT_VALUE, 
     $     PAD_W1(GC__STREAM_PAD),PAD_W2(GC__STREAM_PAD)
      COMMON /GCG_WAIT/ PAD_W1, GCG_SHM_WAIT, PAD_W2,
     $     GCG_SHM_WAIT_VALUE, GCG_SHM_CONT_VALUE
