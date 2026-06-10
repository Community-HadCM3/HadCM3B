# 1 "gc__stamp.F"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "gc__stamp.F"
!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.3 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2003/03/14 11:50:51 $]
!   Author       [$Author: frpb $]
!=======================================================================

      SUBROUTINE GC__STAMP()
      
      IMPLICIT NONE


# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_precision.h" 1
!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.3 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2003/03/14 08:49:27 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GC.precision
!   Architecture dependent flags for word length
!   Cray defaults to 64bit REAL, 64bit INTEGER
!   Otherwise default is 32bit REAL, 32bit INTEGER

# 41 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_precision.h"
! Using 64bit INTEGERs






! Using 64bit REALs



! And some derived quantities













# 75 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_precision.h"

!============================================================
# 13 "gc__stamp.F" 2
      
      WRITE(6,*)      
      WRITE(6,*) '====================================================='
      WRITE(6,*) 'GCOM Version ',
     & "2.9b5"
      WRITE(6,*)
     & "Buffered MPI"
      WRITE(6,*) 'Using precision : ',
     & "64bit INTEGERs" , ' and ', "64bit REALs"
      WRITE(6,*) 'Built at ',
     & "Fri May  8 07:32:04 PM BST 2026"
      WRITE(6,*) '====================================================='
      WRITE(6,*)

      RETURN
      END
