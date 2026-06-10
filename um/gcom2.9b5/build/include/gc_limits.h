!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:32 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GC.limits
!   GCOM dimensioning. The user may change this by preprocessor
!   directives on the command line when compiling GCOM. The
!   default setting corresponds to:
!    -DMAX_PROC=1024
!    -DMAX_COLL=1024
!    -DMAX_CHARS=65536
#if defined(MPI_SRC) && defined(BUFFERED_MPI)
!    -DMPI_BSEND_BUFFER_SIZE=160000
#endif

#if !defined(MAX_PROC)
#define MAX_PROC 1024
#endif
! Maximum number of processors is MAX_PROC

#if !defined(MAX_COLL)
#define MAX_COLL 1024
#endif
! Maximum size of the arrays used in collective operations is MAX_COLL

#if !defined(MAX_CHARS)
#define MAX_CHARS 65536 
#endif
! Maximum number of characters to be transmitted by any GCOM routine is
! MAX_CHARS
! (Must be multiple of 8 for work alignment)

#if defined(MPI_SRC) && defined(BUFFERED_MPI)
#if !defined(MPI_BSEND_BUFFER_SIZE)
#define MPI_BSEND_BUFFER_SIZE 160000
#endif
! Size of MPI Send buffer is MPI_BSEND_BUFFER_SIZE
#endif

!============================================================
