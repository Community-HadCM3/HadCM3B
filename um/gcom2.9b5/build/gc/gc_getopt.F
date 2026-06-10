!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.6.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:49 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

#include "gc_prolog.h"    

      SUBROUTINE GC_GETOPT(VAR, VALUE, ISTAT)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Get a runtime GC configuration option
!     *
!     * Input:
!     *  VAR     - configuration variable to read
!     *
!     * Output:
!     *  VALUE   - present value of VAR
!     *  ISTAT   - status of option read, 0 is OK.
!     *
!     * NOTES:       
!     *
!     ******************************************************************

      IMPLICIT NONE
      INTEGER VAR, VALUE, ISTAT
#include "gc__opts_common.h"
#include "gc__timeout_common.h"

#if defined(SHM_SRC)
      IF (VAR .EQ. GC__SHM_DIR) THEN
         ISTAT = GC__OK
         VALUE = SHM_DIR
      ELSE IF (VAR .EQ. GC__SHM_SAFE) THEN
         ISTAT = GC__OK
         VALUE = SHM_SAFE
      ELSE IF (VAR .EQ. GC__NAM_SAFE) THEN
         ISTAT = GC__OK
         VALUE = NAM_SAFE
      ELSE IF (VAR .EQ. GC__NAM_TIMEOUT) THEN
         VALUE = NAM_MAX_SECONDS
         ISTAT = GC__OK
      ELSE
         ISTAT = GC__FAIL
      ENDIF
#else
      VALUE=GC__OK
      ISTAT=GC__OK
#endif
      RETURN
      END


