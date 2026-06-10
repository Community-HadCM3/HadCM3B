!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:23 $]
!   Author       [$Author: frpb $]
!=======================================================================

      SUBROUTINE GC__STAMP()
      
      IMPLICIT NONE
      
      WRITE(6,*)      
      WRITE(6,*) '====================================================='
      WRITE(6,*) 'GCOM Version ',
     & GC_VERSION
      WRITE(6,*)
     & GC_DESCRIP
      WRITE(6,*) 'Built at ',
     & GC_BUILD_DATE
      WRITE(6,*) '====================================================='
      WRITE(6,*)

      RETURN
      END
