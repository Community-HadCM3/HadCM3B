!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.7.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:07 $]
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

      SUBROUTINE GC__INIT_INTERNALS(INIT)

!     Support function to initialize GC internals. Block data can
!     not be used with CRI MPP f90.

      IMPLICIT NONE
      LOGICAL INIT
#include "gc__init_common.h"
#include "gc__opts_common.h"
#if defined(SHM_SRC)
      INCLUDE 'mpp/shmem.fh'
#include "gc__shm_common.h"
      INTEGER SHMEM_MY_PE, SHMEM_N_PES
#include "gc__nam_flags_common.h"
#endif

#if defined(SHM_SRC) 
      INTEGER I


!     Initialize the synchronization workspace 
!     with SHMEM_SYNC_VALUE from  'mpp/shmem.h'.

      DO I = 1, SHMEM_BCAST_SYNC_SIZE
         BCAST_SYNC_WRK(I) = SHMEM_SYNC_VALUE
      ENDDO
      DO I = 1, SHMEM_COLLECT_SYNC_SIZE
         REDUCE_SYNC_WRK(I) = SHMEM_SYNC_VALUE
      ENDDO
      DO I = 0, MAX_PROC-1
         NAM_FLAG(I) = 0
      ENDDO
#endif
      GC__NPROC = -1
      GC__ME = -1
      GC__INITED = .FALSE.
      SHM_DIR = GC__DONTCARE
      SHM_SAFE = GC__FAIL
      NAM_SAFE = GC__NAM_UNA
      INIT = .TRUE.
      
      RETURN
      END
