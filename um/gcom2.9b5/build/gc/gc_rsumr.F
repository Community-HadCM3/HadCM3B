!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.6.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:00 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

#include "gc_prolog.h"    

      SUBROUTINE GC_RSUMR (LEN, NPROC, ISTAT, SSUM)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Calculate in a reproducible way the real sum across all 
!     *  processors and distribute the result to all the processors.
!     *
!     * Input:
!     *  LEN     - number of elements in message
!     *  NPROC   - number of processors
!     *  SSUM    - array with elements to be added up across the nodes
!     *
!     * Output:
!     *  SSUM    - array containing the sums across the nodes
!     *  ISTAT   - status of rsumr. 0 is OK (MPI_SRC only),
!     *            refer to the header files for nonzero status codes
!     *
!     * NOTES:       
!     *
!     ******************************************************************

      IMPLICIT NONE
      INTEGER LEN, NPROC, ISTAT
      REAL SSUM(LEN)
      
      INTEGER OFFSET,TOT_LEN,PART_LEN

      OFFSET=0
      TOT_LEN=LEN
            
 1000 CONTINUE
 
      PART_LEN=MIN(TOT_LEN,MAX_COLL)
      
      CALL GC_RSUMR_batch(PART_LEN,NPROC,ISTAT,SSUM(1+OFFSET))
      
      OFFSET=OFFSET+PART_LEN
      TOT_LEN=TOT_LEN-PART_LEN
      IF (TOT_LEN .GT. 0) GOTO 1000
      
      RETURN
      END
      
      
      SUBROUTINE GC_RSUMR_batch (LEN, NPROC, ISTAT, SSUM)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Calculate in a reproducible way the real sum across all 
!     *  processors and distribute the result to all the processors.
!     *
!     * Input:
!     *  LEN     - number of elements in message
!     *  NPROC   - number of processors
!     *  SSUM    - array with elements to be added up across the nodes
!     *
!     * Output:
!     *  SSUM    - array containing the sums across the nodes
!     *  ISTAT   - status of rsumr. 0 is OK (MPI_SRC only),
!     *            refer to the header files for nonzero status codes
!     *
!     * NOTES:       
!     *
!     ******************************************************************

      IMPLICIT NONE
      INTEGER LEN, NPROC, ISTAT
      REAL SSUM(LEN)
#if defined(SHM_SRC)
      INCLUDE 'mpp/shmem.fh'
#include "gc__shm_common.h"
#include "gc__opts_common.h"
#include "gc__nam_common.h"
      INTEGER I, L
      INTEGER SHMEM_MY_PE
#else
      REAL REDUCE_DATA_WRK(MAX_COLL)
#endif
#if defined(MPI_SRC)
      INCLUDE 'mpif.h'
      INTEGER I, L, ME, GC_ME
      INTEGER STATUS(MPI_STATUS_SIZE)
#endif

#if !defined(SERIAL_SRC)
      IF (LEN .GT. MAX_COLL) CALL GC__ERRLIM(0, 'RSUMR', 'COLL', 
     $                                       MAX_COLL, LEN)
#endif

#if defined(SHM_SRC)
      DO I = 1, LEN
         NAM_RWORK(I) = SSUM(I)
      ENDDO
      CALL BARRIER()
      IF (SHMEM_MY_PE() .EQ. GC__IONODE) THEN
         DO I = 1, NPROC-1
            CALL SHMEM_GET(REDUCE_DATA_WRK, NAM_RWORK, LEN, I)
            DO L = 1, LEN
               NAM_RWORK(L) = NAM_RWORK(L) + REDUCE_DATA_WRK(L)
            ENDDO
         ENDDO
      ENDIF
      CALL BARRIER()
      IF (SHMEM_MY_PE() .NE. GC__IONODE) 
     &     CALL SHMEM_GET(NAM_RWORK, NAM_RWORK, LEN, GC__IONODE)
      DO I = 1, LEN
         SSUM(I) = NAM_RWORK(I)
      ENDDO
      CALL BARRIER()
#endif

#if defined(MPI_SRC)
      ME = GC_ME()
      IF (ME .NE. GC__IONODE) THEN
#if defined(BUFFERED_MPI)
         CALL MPI_BSEND(SSUM, GC__RSIZE*LEN, MPI_BYTE, GC__IONODE,
     $        GCID__RSUM0, MPI_COMM_WORLD, ISTAT)
#else 
         CALL MPI_SEND(SSUM, GC__RSIZE*LEN, MPI_BYTE, GC__IONODE,
     $        GCID__RSUM0, MPI_COMM_WORLD, ISTAT)
#endif
      ELSE
         DO I = 1, NPROC-1
            CALL MPI_RECV(REDUCE_DATA_WRK, GC__RSIZE*LEN, MPI_BYTE, 
     $           I, GCID__RSUM0, MPI_COMM_WORLD, STATUS, ISTAT)
            DO L = 1,LEN
               SSUM(L) = SSUM(L) + REDUCE_DATA_WRK(L)
            ENDDO
         ENDDO
      ENDIF
      CALL MPI_BCAST(SSUM, GC__RSIZE*LEN, MPI_BYTE, 0, 
     $     MPI_COMM_WORLD, ISTAT)
#endif

#if defined(SHM_SRC) || defined(SERIAL_SRC)
      ISTAT = GC__OK
#endif

      RETURN
      END
