!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.1.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:36 $]
!   Author       [$Author: frpb $]
!=======================================================================

      PROGRAM GCOM_TEST
     
! Test for correct functionality of the GCOM library

      IMPLICIT NONE
      INCLUDE 'gc_com.h'

      INTEGER
     &  MAXPROC          ! Maximum number of processors
     &, MAXSIZE          ! Maximum test array size
     &, PADSIZE          ! Size of padding in test array
     &, NCOLOURS         ! Number of groups
     
      PARAMETER (
     &  MAXPROC=1024
     &, MAXSIZE=2000
     &, PADSIZE=1000
     &, NCOLOURS=2
     &  )
     
      INTEGER
     &  SEQ              ! Output line number
     &, ME               ! My processor ID
     &, GID              ! Group ID
     &, colour           ! For setting up groups
     &, procs_in_group(0:NCOLOURS-1) ! number of procs in grp
     &, NPROC            ! How many processors there are
     &, iproc            ! Loop counter over processors
     &, istat            ! GCOM return code

      INTEGER ii


!---------------------------------------------------------------------
! 0) Initialise some variables

      SEQ=10000  
      
!----------------------------------------------------------------------
! 1) Initialisation of GCOM
   
      CALL GC_INIT(' ',ME,NPROC)
      
      IF (NPROC .GT. MAXPROC) THEN
        WRITE(6,*) 'Attempted to use ',NPROC,' processors but ',
     &             'only ',MAXPROC,' are permitted.'
        CALL GC_ABORT(ME,NPROC,"Too many processors")
      ENDIF
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ, NPROC, 'processors started.'
      SEQ=SEQ+1

! Initialise group
      colour=MOD(ME,NCOLOURS)
      CALL GCG_SPLIT(ME,NPROC,colour,istat,GID)
      procs_in_group(0:NCOLOURS-1)=0
      procs_in_group(colour)=1
      IF (ME .EQ. 0) WRITE(6,*) SEQ, NPROC, 'processors started.'
      SEQ=SEQ+1
      CALL GC_ISUM(NCOLOURS,NPROC,istat,procs_in_group(0))
      IF (ME .EQ. 0) WRITE(6,*) SEQ, NPROC, 'processors started.'
      SEQ=SEQ+1
      
!----------------------------------------------------------------------
!     1) GSYNC Test
      
      CALL gsync_test(NPROC,ME,SEQ)
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** SYNC test PASSED'
      SEQ=SEQ+1
      
!----------------------------------------------------------------------
!     1) ISEND Test

      do ii=1,500

         WRITE(6,*) 'LOOP COUNTER: ', ii

         CALL isend_test(NPROC,ME,SEQ,MAXSIZE,PADSIZE)

!     2) IBCAST test

         CALL ibcast_test(NPROC,ME,SEQ,MAXSIZE,PADSIZE)


!     3) IMAX test
      
         CALL imax_test(NPROC,ME,SEQ,MAXSIZE,PADSIZE)

      
!     4) ISUM test
      
         CALL isum_test(NPROC,ME,SEQ,MAXSIZE,PADSIZE)
      
!     5) GCG_IBCAST test
      
      CALL gcgibcast_test(NPROC,ME,GID,COLOUR,NCOLOURS,procs_in_group,
     &     SEQ,MAXSIZE,PADSIZE)
      
!     6) ALL_TO_ALL Test
      
      CALL a2a_test(NPROC,ME,SEQ,PADSIZE,MAXSIZE/100,100)     
      end do 
      
!----------------------------------------------------------------------
!     The End) Test abort and exit
      
      CALL GC_GSYNC(NPROC,istat)
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** ABORT test'
      SEQ=SEQ+1
      IF (ME .EQ. 0) THEN
!        CALL GC_ABORT(ME,NPROC,"Aborted!")
      ELSE
        CALL GC_EXIT()
      ENDIF
      
      END
