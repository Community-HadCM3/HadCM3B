!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.4.1.1 $]     Named [$Name: release#2_9_b5 $]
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
  
      SUBROUTINE GCG__INIT_INTERNALS(INIT)
      IMPLICIT NONE
      LOGICAL INIT

#if defined(SHM_SRC)
#include "gcg__grstore_common.h"
      INTEGER I,J
      
#include "gcg__wait_common.h"
#include "gc__nam_flags_common.h"
#include "gcg__barrier_common.h"

      INCLUDE 'mpp/shmem.fh'
#endif
#if defined(MPI_SRC)
#include "gcg__grmpi_common.h"
#endif

      LOGICAL GINITED
      DATA GINITED/.FALSE./
      SAVE GINITED


!     Set GINITED to make sure the subroutine body is processed once only.
      INIT = .TRUE.
      IF (GINITED) RETURN

#if defined(SHM_SRC)
      GR_ILOC = 0
      GR_SEQNO = 0
      DO I = 1, MAX_GROUP
         GR_ID(I) = 0
      END DO

      GCG_SHM_WAIT_VALUE = GCG__SHM_WAIT_DEF
      GCG_SHM_CONT_VALUE = GCG__SHM_CONT_DEF
      GCG_SHM_WAIT(0) = GCG__SHM_WAIT_DEF
      DO J = 1,MAX_GROUP
         GCG_SHM_WAIT(J) = GCG__SHM_WAIT_DEF
         GCG_SYNC_FLAG(J) = SHMEM_SYNC_VALUE
         GCG_SYNC_BARRIER(J) = SHMEM_SYNC_VALUE
      ENDDO
      DO J=1, MAX_PROC-1
        NAM_FLAG(J)=0
      END DO
      CALL BARRIER()
#endif

#if defined(MPI_SRC)
      INITMPI = .FALSE.
#endif

      GINITED = .TRUE.
      
      RETURN
      END
