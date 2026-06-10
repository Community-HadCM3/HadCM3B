!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:35 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GCG.mtags
!   Message tags reserved by GCOM GCG
!   All MPI tags must be below 2^15
!   Tags 99999960-80 are reserved for GCG (groups)
#if defined (MPI_SRC)
#define GCGID__VEC0 32720
#define GCGID__VEC1 32721
#define GCGID__ROT0 32722
#define GCGID__ROT1 32723
#define GCGID__ROT2 32724
#define GCGID__ROT3 32725
#define GCGID__A2A  32726
#define GCGID__RSUM 32727
#define GCGID__RMIN 32728
#define GCGID__RMAX 32729
#define GCGID__ISUM 32727
#define GCGID__IMIN 32728
#define GCGID__IMAX 32729
#define GCGID__NEW  32730
#else
#define GCGID__VEC0 999999970
#define GCGID__VEC1 999999971
#define GCGID__ROT0 999999972
#define GCGID__ROT1 999999973
#define GCGID__ROT2 999999974
#define GCGID__ROT3 999999975
#define GCGID__A2A  999999976
#define GCGID__RSUM 999999977
#define GCGID__RMIN 999999978
#define GCGID__RMAX 999999979
#define GCGID__ISUM 999999977
#define GCGID__IMIN 999999978
#define GCGID__IMAX 999999979
#define GCGID__NEW  999999980
#endif

!============================================================
