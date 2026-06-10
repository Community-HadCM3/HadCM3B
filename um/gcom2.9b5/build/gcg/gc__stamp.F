!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.3 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2003/03/14 11:51:09 $]
!   Author       [$Author: frpb $]
!=======================================================================

      SUBROUTINE GC__STAMP()
      
      IMPLICIT NONE

#include "gc_precision.h"      

      WRITE(6,*)      
      WRITE(6,*) '====================================================='
      WRITE(6,*) 'GCOM Version ',
     & GC_VERSION
      WRITE(6,*)
     & GC_DESCRIP
      WRITE(6,*) 'Using precision : ',
     & GC_INT_TYPE , ' and ', GC_REAL_TYPE
      WRITE(6,*) 'Built at ',
     & GC_BUILD_DATE
      WRITE(6,*) '====================================================='
      WRITE(6,*)

      RETURN
      END
