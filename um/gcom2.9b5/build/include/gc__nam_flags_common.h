!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:39 $]
!   Author       [$Author: frpb $]
!=======================================================================
      INTEGER NAM_FLAG(0:MAX_PROC-1)
      INTEGER NAM_P1(GC__STREAM_PAD),NAM_P2(GC__STREAM_PAD)
      COMMON /GC__NAM_FLAGS/ NAM_P1, NAM_FLAG, NAM_P2
