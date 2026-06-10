!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:20 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

#include "gcg_prolog.h"    

      SUBROUTINE GCG_RVECSUMF(LVL, LSL, LSO, NV, FIELD, GID, 
     $           ISTAT, SUMS)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Calculate fast, but not necessarily reproducible, the real sum 
!     *  of a set of vectors across all members of a group, and 
!     *  distribute the results to all members of the group.
!     *
!     * Input:
!     *  LVL     - Local Vector Length
!     *  LSL     - Local Sum Length (the length of the subsection to be
!     *            summed for each vector)
!     *  LSO     - Local Sum Offset (element where the summation start)
!     *  NV      - Number of Vectors
!     *  FIELD   - local array containing the vectors to be summed
!     *  GID     - processor group ID
!     *
!     * Output:
!     *  SUMS    - array containing the sums across the nodes
!     *  ISTAT   - status of rsum. 0 is OK (MPI_SRC only),
!     *            refer to the header files for nonzero status codes
!     *
!     * NOTES:       
!     *
!     ******************************************************************

      IMPLICIT NONE
      INTEGER LVL, LSL, LSO, NV, GID, ISTAT
      REAL FIELD(LVL,NV), SUMS(NV)

      INTEGER I, J


      ISTAT = GC__OK

!---  Set all sums to zero
      DO J = 1, NV
         SUMS(J) = 0.0
      ENDDO

!---  Not necessary to verify GID in this routine, as this is done
!     in GCG_RSUM


#if defined(SERIAL_SRC)
      DO J = 1, NV
         DO I = LSO, LSL+LSO-1
            SUMS(J) = SUMS(J) + FIELD(I,J)
         ENDDO
      ENDDO
#else

!---  Find my sums
      DO J = 1, NV
         DO I = LSO, LSL+LSO-1
            SUMS(J) = SUMS(J) + FIELD(I,J)
         ENDDO
      ENDDO

!---  Call RSUM to do the global sums
      CALL GCG_RSUM(NV, GID, ISTAT, SUMS)

#endif

      RETURN
      END
