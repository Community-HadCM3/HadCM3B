# 1 "gc__stamp.F"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "gc__stamp.F"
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
     & "2.9b5"
      WRITE(6,*)
     & "Buffered MPI"
      WRITE(6,*) 'Built at ',
     & "Wed May  6 08:47:33 PM BST 2026"
      WRITE(6,*) '====================================================='
      WRITE(6,*)

      RETURN
      END
