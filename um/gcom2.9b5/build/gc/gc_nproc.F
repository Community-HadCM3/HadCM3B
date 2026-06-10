!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:06 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

      INTEGER FUNCTION GC_NPROC ()
!     ******************************************************************
!     * Purpose:
!     *  
!     *  Return the total number of processors.
!     *
!     * Input:
!     *
!     * Output:
!     *
!     * NOTES:       
!     * 
!     ******************************************************************

      IMPLICIT NONE
#include "gc__init_common.h"


      GC_NPROC = GC__NPROC
      
      RETURN
      END
