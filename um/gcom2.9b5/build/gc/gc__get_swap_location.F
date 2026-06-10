!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.6.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:08 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

!=======================================================================
!  This is an INTERNAL routine to be used within the GC interface ONLY.
!=======================================================================

#include "gc_prolog.h"   
 
#if defined(SHM_SRC)

      SUBROUTINE GC__GET_SWAP_LOCATION (NAM_FLAG, ME, REM_PE,
     &           OWNER_PE, VALUE, IZERO)

      IMPLICIT NONE
      INTEGER ME, REM_PE, OWNER_PE, VALUE, IZERO
      INTEGER NAM_FLAG(0:MAX_PROC-1)

      INCLUDE 'mpp/shmem.fh'
      INTEGER LOCAL_FLAG, RECEIPT_FLAG, IOSTAT
      REAL R_TIME, TSECND
      INTEGER NPROC, GC_NPROC, I, J
      INTEGER SHMEM_SWAP
#include "gc__timeout_common.h"

      INTEGER nfails, max_fails, start_fail
      PARAMETER (max_fails=100000)

!--FETCH THE QUEUE DETAILS FROM THE REMOTE PROCESSOR
      nfails=0
      start_fail=0
 1000 CONTINUE
      LOCAL_FLAG = SHMEM_SYNC_VALUE
!DIR$ SUPPRESS
      RECEIPT_FLAG = SHMEM_SWAP(NAM_FLAG(OWNER_PE), LOCAL_FLAG, REM_PE)

!--CHECK THAT WE HAVE THE FLAG
      IF (RECEIPT_FLAG .EQ. SHMEM_SYNC_VALUE .OR.
     &   (IZERO .EQ. 0) .AND. (RECEIPT_FLAG .NE. 0) .OR.
     &   (IZERO .NE. 0) .AND. (RECEIPT_FLAG .EQ. 0)) THEN
         nfails=nfails+1
         if(nfails.gt.max_fails) then
           if(start_fail.eq.0) then
             r_time=tsecnd()
             start_fail=1
           else
             IF (TSECND()-R_TIME .GT. NAM_MAX_SECONDS) THEN
                WRITE(0,9945) ME, REM_PE, OWNER_PE, IZERO, RECEIPT_FLAG
                WRITE(6,9945) ME, REM_PE, OWNER_PE, IZERO, RECEIPT_FLAG
 9945           FORMAT(/'PE ',I4,
     &            ' Timed out trying to get a lock/value',
     &            ' FROM PE ',I4,' for the slot for PE ',I4//
     &            'IZERO = ',I2,' and value = ',Z17/)
                CALL FLUSH(6, IOSTAT)

                NPROC=GC_NPROC()
                WRITE(0,9921) ME, (J, NAM_FLAG(J), J=0, NPROC-1)
 9921           FORMAT(/'Status of lock flag on PE ',I4//
     &            (4(I4,Z17)))

                DO I=0, NPROC-1
                   IF (ME .NE. I) THEN
                      CALL SHMEM_GET(NAM_FLAG, NAM_FLAG, NPROC, I)
                      WRITE(0,9921) I, (J, NAM_FLAG(J), J=0, NPROC-1)
                   ENDIF
                END DO
                CALL GC_ABORT(ME, NPROC, 'SHM_NAM time out')
             ENDIF
           endif
           nfails=0
         endif

!--IF THE FLAG IS NOT THE LOCK WORD, WE NEED TO RERWRITE IT
         IF (RECEIPT_FLAG .NE. SHMEM_SYNC_VALUE) THEN
            LOCAL_FLAG = RECEIPT_FLAG
!DIR$ SUPPRESS
            RECEIPT_FLAG = SHMEM_SWAP(NAM_FLAG(OWNER_PE),
     &                     LOCAL_FLAG, REM_PE)
            IF (RECEIPT_FLAG .NE. SHMEM_SYNC_VALUE) THEN
               NPROC=GC_NPROC()
               WRITE(0,9921) ME, (J, NAM_FLAG(J), J=0, NPROC-1)

               DO I=0, NPROC-1
                  IF (ME .NE. I) THEN
                     CALL SHMEM_GET(NAM_FLAG, NAM_FLAG, NPROC, I)
                     WRITE(0,9921) I, (J, NAM_FLAG(J), J=0, NPROC-1)
                  ENDIF
               END DO
               CALL GC__LOST_LOCK(REM_PE, OWNER_PE, RECEIPT_FLAG)
            ENDIF
         ENDIF
         GOTO 1000
      ENDIF
      VALUE = RECEIPT_FLAG

      RETURN
      END    
#else

      SUBROUTINE GC__GET_SWAP_LOCATION(dummy1,dummy2,dummy3,
     &                                 dummy4,dummy5,dummy6)
     
      IMPLICIT NONE
      
      INTEGER dummy1,dummy2,dummy3,dummy4,dummy5,dummy6
      
#include "gc__init_common.h"
      
      CALL GC_ABORT(GC__ME,GC__NPROC,
     &              'GC__GET_SWAP_LOCATION called for non-SHMEM')
      
      RETURN
      END
#endif
