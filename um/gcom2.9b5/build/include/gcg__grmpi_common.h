!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:40 $]
!   Author       [$Author: frpb $]
!=======================================================================
      INTEGER RANKS(0:MAX_PROC-1,2), GIDW
      LOGICAL INITMPI
      COMMON /GC__GRMPI/RANKS, GIDW, INITMPI
