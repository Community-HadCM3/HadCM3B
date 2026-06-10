!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:23 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

#include "gcg_prolog.h"    

      SUBROUTINE GCG_SSYNC (GID, ISTAT)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Group synchronisation.
!     *
!     * Input:
!     *  GID     - processor group ID
!     *
!     * Output:
!     *  ISTAT   - status of rsum. 0 is OK (MPI_SRC only),
!     *            refer to the header files for nonzero status codes
!     *
!     * NOTES:       
!     *
!     ******************************************************************

      IMPLICIT NONE
      INTEGER GID, ISTAT

#if defined(SHM_SRC)
      INCLUDE 'mpp/shmem.fh'
#include "gcg__grstore_common.h"
#endif



      INTEGER L, ME, NPROC, IGID, ILOC, GRANK
      INCLUDE 'gc_com.h'
      INTEGER I


      ISTAT = 0

      IF (GID .EQ. 0) THEN
         NPROC = GC_NPROC()
         CALL GC_SSYNC(NPROC, ISTAT)
         RETURN
      ENDIF

#if defined(SHM_SRC)
!---  Verify GID and membership
      IF (GID .GT. 0) THEN
         DO IGID = 1, MAX_GROUP
            IF (GR_ID(IGID) .EQ. GID) THEN
               ILOC = GR_LOC(IGID)
               ME = GC_ME()
               DO I = ILOC, ILOC+GR_SZ(IGID)-1
                  IF (ME .EQ. GR_MEM(I)) THEN
                     GRANK = I - ILOC
                     GOTO 100
                  ENDIF
               ENDDO
            ENDIF
         ENDDO
      ENDIF
      ISTAT = -1
      RETURN
 100  CONTINUE
      
      CALL GCG__SHMSYNC(GRANK, ILOC, IGID)
#endif

      RETURN
      END
