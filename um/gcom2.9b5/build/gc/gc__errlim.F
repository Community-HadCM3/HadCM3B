!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:10 $]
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

      SUBROUTINE GC__ERRLIM(IABRT, SUB, LIM, MVAL, AVAL)

!     Support function to exit or abort (if IABRT > 0) if an internal
!     limit is exceeded.

!     Currently, only abort is supported (RS 970408)
!
      IMPLICIT NONE
      INTEGER IABRT, MVAL, AVAL
      CHARACTER*(*) SUB, LIM
#include "gc__init_common.h"


         WRITE(*,*) 'GC_', SUB, '(): internal limit MAX_', LIM,
     $        ' exceeded on processor ', GC__ME
         WRITE(*,*) 'Maximum value is ', MVAL, '. Actual value is ',
     $              AVAL, '. Exiting.'

         CALL GC_ABORT(GC__ME, GC__NPROC, 
     $        '*** STATIC LIMIT EXCEEDED ***')

      RETURN
      END
