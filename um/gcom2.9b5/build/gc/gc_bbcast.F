!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.6.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:58 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

#include "gc_prolog.h"    

      SUBROUTINE GC_BBCAST (MSG, LEN, SEND, NPROC, ISTAT, SARR)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Broadcast a byte array to every processor.
!     *
!     * Input:
!     *  MSG     - message tag
!     *  LEN     - number of BYTES in message
!     *  SEND    - sender of the message
!     *  NPROC   - Number of processors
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
      INTEGER MSG, LEN, SEND, NPROC, ISTAT, SARR(LEN/GC__ISIZE+1)
#if defined(SHM_SRC)
      INTEGER LLEN
      INCLUDE 'mpp/shmem.fh'
#include "gc__shm_common.h"
#include "gc__opts_common.h"
      INTEGER I
      INTEGER OFFSET,TOT_LEN,PART_LEN
#include "gc__nam_common.h"
#endif
#if defined(MPI_SRC)
      INCLUDE 'mpif.h'
#endif

#if defined(SHM_SRC)
      LLEN = LEN/GC__ISIZE
      IF (MOD(LEN, GC__ISIZE) .NE. 0) LLEN = LLEN + 1
      OFFSET=0
      TOT_LEN=LLEN
 1000 CONTINUE
 
      PART_LEN=MIN(TOT_LEN, MAX_COLL)
            
      DO I = 1, PART_LEN
         NAM_IWORK(I) = SARR(I+OFFSET)
      ENDDO
      CALL BARRIER()
      CALL SHMEM_BROADCAST(NAM_IWORK,NAM_IWORK,PART_LEN,SEND,
     &                     0,0,NPROC,BCAST_SYNC_WRK)
      DO I = 1, PART_LEN
         SARR(I+OFFSET) = NAM_IWORK(I)
      ENDDO
      
      OFFSET = OFFSET + PART_LEN
      TOT_LEN = TOT_LEN - PART_LEN
      IF (TOT_LEN .GT. 0) GOTO 1000
       
#endif

#if defined (MPI_SRC)
      CALL MPI_BCAST(SARR, LEN, MPI_BYTE, SEND, MPI_COMM_WORLD, ISTAT)
#endif

#if defined(SHM_SRC) || defined(SERIAL_SRC)
      ISTAT = GC__OK
#endif

      RETURN
      END
