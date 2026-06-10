!==============================================================================
! RCS Header:
!   File         [$Source: /home/fr0600/frpb/Projects/GCOM/GCOM_arch/test/gcgibcast_test.F,v $]
!   Revision     [$Revision: 1.2.1.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:41 $]
!   Author       [$Author: frpb $]
!==============================================================================



      SUBROUTINE GCGIBCAST_TEST(NPROC,ME,GID,COLOUR,NCOLOURS,
     &                          PROCS_IN_GROUP,SEQ,SIZE,PADSIZE)
      
      IMPLICIT NONE
      
      INTEGER 
     &  NPROC    ! Number of processors
     &, ME       ! My processor ID
     &, GID      ! Group ID
     &, colour   ! Which group I'm in
     &, NCOLOURS ! Number of groups there are
     &, PROCS_IN_GROUP(0:NCOLOURS) ! procs in group
     &, SEQ      ! Output line number
     &, SIZE     ! size of message
     &, PADSIZE  ! Size of padding
     
      INTEGER
     &  iproc    ! Processor loop counter
     &, istat    ! GCOM return code
     
      LOGICAL
     &  pass
     
      

      CALL GC_GSYNC(NPROC,istat)
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** GCGIBCAST test'
      SEQ=SEQ+1
      
      DO iproc=1,PROCS_IN_GROUP(COLOUR)
        CALL DO_GCGIBCAST_TEST(NPROC,ME,GID,COLOUR,
     &                         NCOLOURS,PROCS_IN_GROUP,
     &                         SEQ,
     &                         size,PADSIZE,iproc)
      ENDDO
      
      
      RETURN
      END
      
      SUBROUTINE DO_GCGIBCAST_TEST(NPROC,ME,GID,COLOUR,NCOLOURS,
     &                          PROCS_IN_GROUP,SEQ,size,
     &                          PADSIZE,iproc)
      
      IMPLICIT NONE
      
      INTEGER 
     &  NPROC    ! Number of processors
     &, ME       ! My processor ID
     &, GID      ! Group ID
     &, COLOUR   ! which group I'm in
     &, NCOLOURS ! number of groups
     &, PROCS_IN_GROUP(0:NCOLOURS)
     &, SEQ      ! Output line number
     &, PADSIZE  ! Size of padding
     &, size     ! size of message
     &, iproc    ! test number
     &, iproc_pe ! PE number to do bcast
     
      LOGICAL
     &  pass     ! did we succeed?
     
      INTEGER
     &  test_array(PADSIZE+size+PADSIZE)
     
      INTEGER
     &  i,info

      iproc_pe=(iproc-1)*NCOLOURS+COLOUR

      test_array=-1
      IF (iproc_pe .EQ. ME) THEN
        DO i=1,size
          test_array(PADSIZE+i)=(iproc_pe+1)*i
        ENDDO
      ENDIF

      CALL GCG_IBCAST(100+COLOUR,size,iproc_pe,GID,info,
     &                test_array(PADSIZE+1))
     
      
 ! Check answers
 
      DO i=1,PADSIZE
        IF (test_array(i) .NE. -1)
     &    CALL GC_ABORT(ME,NPROC,"Start of send array overwritten")
      ENDDO
      
      DO i=1,size
        IF (test_array(PADSIZE+i) .NE. (iproc_pe+1)*i)
     &    CALL GC_ABORT(ME,NPROC,"Received data incorrect")
      ENDDO
      
      DO i=PADSIZE+size+1,PADSIZE*2+size
        IF (test_array(i) .NE. -1) 
     &    CALL GC_ABORT(ME,NPROC,"End of send array overwritten")
      ENDDO
      
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** GCG_IBCAST test ',iproc,
     &                          ' PASSED'  
      SEQ=SEQ+1
      
      RETURN
      END
     
