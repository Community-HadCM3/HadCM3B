!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.4.1.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:12 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

#include "gcg_prolog.h"    

      SUBROUTINE GCG_RBCAST (MSG, LEN, SEND, GID, ISTAT, SARR)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Broadcast a real array to every processor of a group.
!     *
!     * Input:
!     *  MSG     - message tag
!     *  LEN     - number of elements in message
!     *  SEND    - sender of the message (global rank)
!     *  GID     - processor group ID
!     *  SARR    - array to be sent
!     *
!     * Output:
!     *  SARR    - array to be received (on nodes != SEND)
!     *  ISTAT   - status of bcast. 0 is OK (MPI_SRC only),
!     *            refer to the header files for nonzero status codes
!     *
!     * NOTES:       
!     *
!     ******************************************************************

      IMPLICIT NONE
      INTEGER MSG, LEN, SEND, GID, ISTAT
      REAL SARR(LEN)

#if defined(SHM_SRC)
#include "gcg__grstore_common.h"

      INTEGER I, IS, ME, NPROC, IGID, ILOC
      INTEGER GRANK
#endif
#if defined(SHM_SRC)
      INTEGER OFFSET,TOT_LEN,PART_LEN
#include "gc__nam_common.h"
#endif
#if defined(MPI_SRC)
      INCLUDE 'mpif.h'
      INTEGER IGID, RANK, GCG__MPI_RANK
#endif
      INCLUDE 'gc_com.h'


      ISTAT = GC__OK

#if defined(SHM_SRC)
      IF (GID .EQ. GCG__ALLGROUP) THEN
         NPROC = GC_NPROC()
         CALL GC_RBCAST(MSG, LEN, SEND, NPROC, ISTAT, SARR)
         RETURN
      ENDIF

!---  Verify GID
      DO IGID = 1, MAX_GROUP
         IF (GR_ID(IGID) .EQ. GID) GOTO 100
      ENDDO
      ISTAT = -1
      RETURN
 100  CONTINUE

!---  Verify the SEND node is a member of this group
      ME = GC_ME()
      ILOC = GR_LOC(IGID)
      DO I = ILOC, ILOC+GR_SZ(IGID)-1
         IF (GR_MEM(I) .EQ. SEND) GOTO 200
      ENDDO
      ISTAT = -1
      RETURN
 200  CONTINUE
      IS = I

!---  Perform a simple broadcast, the SEND node sends to everybody else
      GRANK = GCG_ME(GID)

      OFFSET=0
      TOT_LEN=LEN
 1000 CONTINUE
 
      PART_LEN=MIN(TOT_LEN, MAX_COLL)
      
      IF (OFFSET .GT. 0) CALL GCG__SHMSYNC(GRANK, ILOC, IGID)      
      IF (ME .EQ. SEND) THEN
         DO I = 1,PART_LEN
            NAM_RWORK(I) = SARR(I+OFFSET)
         ENDDO
      ENDIF
      CALL GCG__SHMSYNC(GRANK, ILOC, IGID)
      IF (ME .NE. SEND) CALL SHMEM_GET(SARR(1+OFFSET),
     &                                 NAM_RWORK(1), 
     &                                 PART_LEN, SEND)
     
      OFFSET = OFFSET + PART_LEN
      TOT_LEN = TOT_LEN - PART_LEN
      IF (TOT_LEN .GT. 0) GOTO 1000
      
      CALL GCG__SHMSYNC(GRANK, ILOC, IGID)
#endif

#if defined(MPI_SRC)
      IF (GID .EQ. GCG__ALLGROUP) THEN
         IGID = MPI_COMM_WORLD
      ELSE
         IGID = GID
      ENDIF
      ISTAT = GCG__MPI_RANK(SEND, IGID)
      IF (ISTAT .EQ. -1) RETURN
      RANK = ISTAT
      CALL MPI_BCAST(SARR, GC__RSIZE*LEN, MPI_BYTE, RANK, IGID, ISTAT)
#endif

      RETURN
      END
