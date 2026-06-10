!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:32 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GC.mtags
!   Message tags reserved by GCOM
!   All MPI tags must be below 2^15
!   Tags 99999960-80 are reserved for GCG (groups)
#if defined (MPI_SRC)
#define GCID__TASK  32767
#define GCID__SYNC0 32766
#define GCID__SYNC1 32765
#define GCID__BCAST 32764
#define GCID__RSUM0 32763
#define GCID__RSUM1 32762
#define GCID__RMIN0 32761
#define GCID__RMIN1 32760
#define GCID__RMAX0 32759
#define GCID__RMAX1 32758
#define GCID__ISUM0 32757
#define GCID__ISUM1 32756
#define GCID__IMIN0 32755
#define GCID__IMIN1 32754
#define GCID__IMAX0 32753
#define GCID__IMAX1 32752
#define GCID__ARCH  32751
#define GCID__NXAMB 32750
#define GCID__FIRST 32701
#define GCID__LAST  GCID__TASK
#else
#define GCID__TASK  999999999
#define GCID__SYNC0 999999998
#define GCID__SYNC1 999999997
#define GCID__BCAST 999999996
#define GCID__RSUM0 999999995
#define GCID__RSUM1 999999994
#define GCID__RMIN0 999999993
#define GCID__RMIN1 999999992
#define GCID__RMAX0 999999991
#define GCID__RMAX1 999999990
#define GCID__ISUM0 999999989
#define GCID__ISUM1 999999988
#define GCID__IMIN0 999999987
#define GCID__IMIN1 999999986
#define GCID__IMAX0 999999985
#define GCID__IMAX1 999999984
#define GCID__ARCH  999999983
#define GCID__NXAMB 999999982
#define GCID__FIRST 999999901
#define GCID__LAST  GCID__TASK
#endif
!============================================================
