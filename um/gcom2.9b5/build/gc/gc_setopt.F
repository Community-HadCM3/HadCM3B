!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.4.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:48 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

#include "gc_prolog.h"    

      SUBROUTINE GC_SETOPT(VAR, VALUE, ISTAT)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Set a runtime GC configuration option
!     *
!     * Input:
!     *  VAR     - configuration variable to change
!     *  VALUE   - new value of VAR
!     *
!     * Output:
!     *  ISTAT   - status of option setting, 0 is OK.
!     *
!     * NOTES:
!     *  This is a synchronizing call for valid VAR/VALUE pairs, or a
!     *  NO-OP otherwise.
!     *
!     ******************************************************************

      IMPLICIT NONE
      INTEGER VAR, VALUE, ISTAT
#include "gc__opts_common.h"


#if defined(SHM_SRC)
#include "gc__timeout_common.h"

      IF (VAR .EQ. GC__SHM_DIR .AND. VALUE .EQ. SHM_DIR) THEN
!        Return immediately if VALUE == SHM_DIR
         ISTAT = GC__OK
      ELSE IF (VAR .EQ. GC__SHM_DIR .AND.
     $   (VALUE .EQ. GC__SHM_GET .OR. VALUE .EQ. GC__SHM_PUT)) THEN
         SHM_DIR = VALUE
         ISTAT = GC__OK
      ELSE IF (VAR .EQ. GC__SHM_SAFE) THEN
         SHM_SAFE = VALUE
         ISTAT = GC__OK
      ELSE IF (VAR .EQ. GC__NAM_SAFE .AND.
     $   (VALUE .EQ. GC__NAM_ALL .OR. VALUE .EQ. GC__NAM_UNA)) THEN
         NAM_SAFE = VALUE
         ISTAT = GC__OK
      ELSE IF (VAR .EQ. GC__NAM_TIMEOUT) THEN
         NAM_MAX_SECONDS = VALUE
         ISTAT = GC__OK
         IF(MY_PE().EQ.0) WRITE(0,'(''SHM_NAM Timeout Interval Set'',
     2    '' to '',F7.1,'' Seconds'')') NAM_MAX_SECONDS
      ELSE
         ISTAT = GC__FAIL
      ENDIF
#else
      ISTAT = GC__OK
#endif

      RETURN
      END
