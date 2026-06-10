!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.3 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2003/03/14 08:49:27 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GC.precision
!   Architecture dependent flags for word length
!   Cray defaults to 64bit REAL, 64bit INTEGER
!   Otherwise default is 32bit REAL, 32bit INTEGER

#if defined(_CRAY)
#if defined(FLP_32B) && !defined(_CRAYMPP)
#undef FLP_32B
#undef I_32B
#endif
#if !defined(FLP_32B)
#define FLP_64B
#endif
#if !defined(I_32B)
#define I_64B
#endif
#else
#if defined(FLP_64B) && defined(FLP_32B)
#undef FLP_32B
#endif
#if defined(I_64B) && defined(I_32B)
#undef I_32B
#endif
#if !defined(FLP_64B) && !defined(FLP_32B)
#define FLP_32B
#endif
#if !defined(I_64B) && !defined(I_32B)
#define I_32B
#endif
#endif
#if defined(I_32B)
! Using 32bit INTEGERs
#define GC_INT_TYPE "32bit INTEGERs"
#else
! Using 64bit INTEGERs
#define GC_INT_TYPE "64bit INTEGERs"
#endif
#if defined(FLP_32B)
! Using 32bit REALs
#define GC_REAL_TYPE "32bit REALs"
#else
! Using 64bit REALs
#define GC_REAL_TYPE "64bit REALs"
#endif

! And some derived quantities

#if defined(_CRAY)
#define GC__STREAM_PAD 24
#else
#define GC__STREAM_PAD 1
#endif

#if defined(I_64B)
#define GC__ISIZE 8
#else
#define GC__ISIZE 4
#endif

#if defined(FLP_64B)
#define GC__RSIZE 8
#if !defined (_CRAYT3E)
#define REAL real*8
#endif
#else
#define GC__RSIZE 4
#define REAL real*4
#endif

!============================================================
