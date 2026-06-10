!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:11 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

#include "gcg_prolog.h"    

      SUBROUTINE GCG_SPLIT(ME, NPROC, COLOR, ISTAT, GID)
!     ******************************************************************
!     * Purpose:
!     *
!     *  GC groups routine. Splits processors in disjoint groups based 
!     *  on a color attribute.  
!     *
!     * Input:
!     *  ME      - my node ID
!     *  NPROC   - number of nodes
!     *  COLOR   - color attribute for this node
!     *
!     * Output:
!     *  GID     - group identifier
!     *  ISTAT   - status of split 0 is OK
!     *
!     * NOTES:
!     *  GCG_SPLIT() is a synchronizing call.
!     *
!     ******************************************************************
      IMPLICIT NONE
      INTEGER ME, NPROC, COLOR, GID, ISTAT

#if defined(SHM_SRC) 
#include "gcg__split_common.h"
#endif
#if defined(MPI_SRC)
      INCLUDE 'mpif.h'
#endif
      LOGICAL GINITED
      DATA GINITED/.FALSE./
      SAVE GINITED


      ISTAT = GC__OK
      IF (.NOT. GINITED) CALL GCG__INIT_INTERNALS(GINITED)

#if defined(SHM_SRC)
      ISTAT = -1
      IF (ME .LT. 0 .OR. NPROC .LT. 1) THEN
         ISTAT = -1
         RETURN
      ENDIF

      DO I = 0, NPROC-1
         COLBUF(I) = 0
      ENDDO
      COLBUF(ME) = COLOR

!---  Merge colors
      CALL GC_ISUM(NPROC, NPROC, ISTAT, COLBUF)

!---  Compact COLBUF to contain only procs sharing my color
      NCOL = 0
      DO I = 0, NPROC-1
         IF (COLBUF(I) .EQ. COLOR) THEN
            COLBUF(NCOL) = I
            NCOL = NCOL + 1
         ENDIF
      ENDDO

!---  Create a group for this processor set using GCG__CREAT() internal
      CALL GCG__CREAT(ME, NCOL, COLBUF, ISTAT, GID)
#endif

#if defined(MPI_SRC)
      CALL MPI_COMM_SPLIT(MPI_COMM_WORLD, COLOR, 0, GID, ISTAT)
#endif

      RETURN
      END
