!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:38 $]
!   Author       [$Author: frpb $]
!=======================================================================
      INTEGER NAM_IWORK(MAX_COLL)
      REAL NAM_RWORK(MAX_COLL)
      EQUIVALENCE (NAM_RWORK,NAM_IWORK)
      INTEGER PAD_N1(GC__STREAM_PAD),PAD_N2(GC__STREAM_PAD)
      COMMON /GC__NAM/ PAD_N1, NAM_RWORK, PAD_N2
