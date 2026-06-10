!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:26 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

!=======================================================================
!  This is an INTERNAL routine to be used within the GCG interface ONLY.
!=======================================================================

#include "gcg_prolog.h"    

#if defined(SHM_SRC) 
      SUBROUTINE GCG__SHMSYNC(GRANK,ILOC,IGID)

      IMPLICIT NONE
      INTEGER GRANK, ILOC, IGID

#include "gcg__grstore_common.h"

      INTEGER ME, GCG_PE_ZERO, LOCAL_FLAG, 
     $ RECEIPT_FLAG, SHMEM_SWAP, GC_ME, IOSTAT, NEXT_PE,
     $ JLOC, GC_NPROC
      REAL R_TIME, TSECND

      INCLUDE 'mpp/shmem.fh'

#include "gcg__barrier_common.h"
#include "gc__timeout_common.h"

      integer nfails, max_fails, start_fail
      parameter (max_fails=100000)

      IF (IGID .EQ. 0) THEN
         CALL BARRIER()
         RETURN
      ENDIF

!-- Find out who I am
      ME = GC_ME()

!-- Find the logical PE zero for this group
      GCG_PE_ZERO = GR_MEM(GR_LOC(IGID))
      LOCAL_FLAG = SHMEM_SYNC_VALUE

!-- Fetch the queue details from the remote processor
      start_fail=0
      nfails=0
1000  CONTINUE
!DIR$ SUPPRESS GCG_SYNC_FLAG
      RECEIPT_FLAG=SHMEM_SWAP(GCG_SYNC_FLAG(IGID), 
     $   LOCAL_FLAG, GCG_PE_ZERO)

!-- Check that we have the flag
      IF (RECEIPT_FLAG .EQ. SHMEM_SYNC_VALUE) THEN 
         nfails=nfails+1
         if(nfails.gt.max_fails) then
           if(start_fail.eq.0) then
             r_time=tsecnd()
             start_fail=1
           else
             IF (TSECND()-R_TIME .GT. NAM_MAX_SECONDS) THEN
                 WRITE(0,9945) ME, GCG_PE_ZERO, IGID
                 WRITE(6,9945) ME, GCG_PE_ZERO, IGID
 9945            FORMAT(/'PE ',i4,' Timed Out trying to decrement',
     $             ' Group Barrier Counter from PE ',i4,' for Group ',
     $             i4/)
                 CALL FLUSH(6, IOSTAT)
                 CALL GC_ABORT(ME, GC_NPROC(), 'SHM_NAM Time Out')
             ENDIF
           endif
           nfails=0
         endif
         GOTO 1000
      ENDIF

!-- Check if all the PE's in the group have got to the barrier
      RECEIPT_FLAG = RECEIPT_FLAG-1
      IF (RECEIPT_FLAG .EQ. 0) THEN

!-- Loop over PE's in the group, releasing them
         DO JLOC = GR_LOC(IGID), GR_LOC(IGID)+GR_SZ(IGID)-1
            NEXT_PE = GR_MEM(JLOC)
            LOCAL_FLAG = 0

!-- Tell the next remote PE it can leave the barrier
!DIR$ SUPPRESS GCG_SYNC_BARRIER
            RECEIPT_FLAG = SHMEM_SWAP(GCG_SYNC_BARRIER(IGID),
     $                     LOCAL_FLAG, NEXT_PE)
            IF (RECEIPT_FLAG .NE. SHMEM_SYNC_VALUE)
     $         CALL GC__LOST_LOCK(NEXT_PE, NEXT_PE, RECEIPT_FLAG)
         ENDDO

!-- Now rewrite the group barrier control word
         LOCAL_FLAG=GR_SZ(IGID)
!DIR$ SUPPRESS GCG_SYNC_FLAG
         RECEIPT_FLAG = SHMEM_SWAP(GCG_SYNC_FLAG(IGID),
     $                  LOCAL_FLAG, GCG_PE_ZERO)
         IF (RECEIPT_FLAG .NE. SHMEM_SYNC_VALUE)
     $      CALL GC__LOST_LOCK(GCG_PE_ZERO, GCG_PE_ZERO, RECEIPT_FLAG)

      ELSE

!-- We have decremented the flag - rewrite it
         LOCAL_FLAG = RECEIPT_FLAG
!DIR$ SUPPRESS GCG_SYNC_FLAG
         RECEIPT_FLAG = SHMEM_SWAP(GCG_SYNC_FLAG(IGID),
     $                  LOCAL_FLAG, GCG_PE_ZERO)
         IF (RECEIPT_FLAG .NE. SHMEM_SYNC_VALUE)
     $      CALL GC__LOST_LOCK(GCG_PE_ZERO, GCG_PE_ZERO, RECEIPT_FLAG)
      ENDIF

      LOCAL_FLAG = SHMEM_SYNC_VALUE

!-- Fetch the queue status and wait to be released
      start_fail=0
      nfails=0
 1100 CONTINUE
!DIR$ SUPPRESS GCG_SYNC_BARRIER
      RECEIPT_FLAG = SHMEM_SWAP(GCG_SYNC_BARRIER(IGID), 
     $               LOCAL_FLAG, ME)

!-- Check that we have the flag
      IF (RECEIPT_FLAG .EQ. SHMEM_SYNC_VALUE) THEN 
         nfails=nfails+1
         if(nfails.gt.max_fails) then
           if(start_fail.eq.0) then
             r_time=tsecnd()
             start_fail=1
           else
             IF (TSECND()-R_TIME .GT. NAM_MAX_SECONDS) THEN
                WRITE(0,9944) ME, IGID
                WRITE(6,9944) ME, IGID
 9944           FORMAT(/'PE ',I4,' Timed out in Group Barrier',
     $          ' for Group ',I4,' while waiting to be released'/)
                CALL FLUSH(6, IOSTAT)
                CALL GC_ABORT(ME, GC_NPROC(), 'SHM_NAM Time Out')
             ENDIF
           endif
           nfails=0
         endif
         GOTO 1100
      ENDIF

      RETURN
      END

#else

      SUBROUTINE GCG__SHMSYNC(dummy1,dummy2,dummy3)
     
      IMPLICIT NONE
      
      INTEGER dummy1,dummy2,dummy3
      
#include "gc__init_common.h"
      
      CALL GC_ABORT(GC__ME,GC__NPROC,
     &              'GCG__SHMSYNC called for non-SHMEM')
      
      RETURN
      END
#endif
