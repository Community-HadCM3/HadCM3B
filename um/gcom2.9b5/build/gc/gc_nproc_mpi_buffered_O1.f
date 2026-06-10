# 1 "gc_nproc.F"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "gc_nproc.F"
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

# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc__init_common.h" 1
!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:37 $]
!   Author       [$Author: frpb $]
!=======================================================================
      INTEGER GC__NPROC, GC__ME
      LOGICAL GC__INITED
      COMMON /GC__INIT/ GC__NPROC, GC__ME, GC__INITED
# 30 "gc_nproc.F" 2


      GC_NPROC = GC__NPROC
      
      RETURN
      END
