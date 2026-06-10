!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:55 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

#include "gc_prolog.h"    

      SUBROUTINE GC_GSYNC (NPROC, ISTAT)                  
!     ******************************************************************
!     * Purpose:
!     *  
!     *  Synchronize the processors. Mainly used in front of
!     *  (asynchronous) communication and in connection with timing.
!     *
!     * Input:
!     *  NPROC   - number of nodes 
!     *
!     * Output:
!     *  ISTAT   - status of send 0 is OK (MPI_SRC only),
!     *            refer to the header files for nonzero status codes
!     *
!     * NOTES:       
!     * 
!     *  No node can continue execution before everybody have reached
!     *  this point.
!     ******************************************************************

      IMPLICIT NONE
      INTEGER NPROC, ISTAT
#if defined(MPI_SRC)
      INCLUDE 'mpif.h'
#endif


#if defined(SHM_SRC)
      CALL BARRIER()
#endif

#if defined(MPI_SRC)
      CALL MPI_BARRIER(MPI_COMM_WORLD, ISTAT)
#endif

#if defined(SHM_SRC) || defined(SERIAL_SRC)
      ISTAT = GC__OK
#endif

      RETURN
      END
