!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:29 $]
!   Author       [$Author: frpb $]
!=======================================================================

#include "gcg_prolog.h"    

      SUBROUTINE GCG_CONFIG (MXGRP, MXROT)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Return information about the GCG configuration.
!     *
!     * Output:
!     *  MXPROC    - maximum number of groups per processor
!     *  MXROT     - maximum number of elements in a rotate (shift)
!     *              operation
!     *
!     * NOTES:
!     *  Refer to GC_CONFIG() for core GC configuration settings.
!     *    
!     ******************************************************************

      IMPLICIT NONE
      INTEGER MXGRP, MXROT


      MXGRP = MAX_GROUP
      MXROT = MAX_ROTATE
      END
