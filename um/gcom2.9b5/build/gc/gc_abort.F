!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:48 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

#include "gc_prolog.h"

      SUBROUTINE GC_ABORT (ME, NPROC, MESG)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Aborts program execution on all processors and clean up
!     *  the parallel system.
!     *
!     * Input:
!     *  ME      - my node ID, 0..NPROC-1
!     *  NPROC   - number of nodes
!     *  MESG    - abort message to be printed on stdout
!     *
!     * Output:
!     *
!     * NOTES:       
!     *
!     ******************************************************************

      IMPLICIT NONE
      INTEGER ME, NPROC, I, INFO
      CHARACTER*(*) MESG

#if defined(MPI_SRC)
      INCLUDE 'mpif.h'
#endif


#if !defined(_CRAYMPP)
      WRITE(*,*) 'gc_abort: ', MESG
#endif
#if !defined(_CRAY) && !defined(__hpux) && !defined(__linux)
      CALL FLUSH(6)
#endif

#if defined(SHM_SRC)
#if defined(_CRAYMPP)
      CALL TRBK()
      CALL STOP_ALL(MESG)
#else
!---  CRAY PVP MPT Fortran lacks a globalexit() or stopall facility.
      CALL KILL(0,6)
#endif
#endif

#if defined(MPI_SRC)
      CALL MPI_ABORT(MPI_COMM_WORLD, 9, INFO)
#endif

!     We should never reach this point ...
#if !defined(__hpux)
      CALL EXIT(1)
#endif

      RETURN
      END

