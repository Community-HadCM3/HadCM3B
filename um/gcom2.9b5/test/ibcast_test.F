!==============================================================================
! RCS Header:
!   File         [$Source: /home/fr0600/frpb/Projects/GCOM/GCOM_arch/test/ibcast_test.F,v $]
!   Revision     [$Revision: 1.2.1.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:42 $]
!   Author       [$Author: frpb $]
!==============================================================================


      SUBROUTINE IBCAST_TEST(NPROC,ME,SEQ,SIZE,PADSIZE)
      
      IMPLICIT NONE
      
      INTEGER 
     &  NPROC    ! Number of processors
     &, ME       ! My processor ID
     &, SEQ      ! Output line number
     &, SIZE     ! size of message
     &, PADSIZE  ! Size of padding
     
      INTEGER
     &  iproc    ! Processor loop counter
     &, istat    ! GCOM return code
     
      LOGICAL
     &  pass
     
      

      CALL GC_GSYNC(NPROC,istat)
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** IBCAST test'
      SEQ=SEQ+1
      
      DO iproc=0,NPROC-1
        CALL DO_IBCAST_TEST(NPROC,ME,SEQ,size,PADSIZE,iproc)
      ENDDO
      
      
      RETURN
      END
      
      SUBROUTINE DO_IBCAST_TEST(NPROC,ME,SEQ,size,PADSIZE,iproc)
      
      IMPLICIT NONE
      
      INTEGER 
     &  NPROC    ! Number of processors
     &, ME       ! My processor ID
     &, SEQ      ! Output line number
     &, PADSIZE  ! Size of padding
     &, size     ! size of message
     &, iproc    ! test number
     
      LOGICAL
     &  pass     ! did we succeed?
     
      INTEGER
     &  test_array(PADSIZE+size+PADSIZE)
     
      INTEGER
     &  i,info

      test_array=-1
      IF (ME .EQ. iproc) THEN
        DO i=1,size
          test_array(PADSIZE+i)=ME*i
        ENDDO
      ENDIF

      CALL GC_IBCAST(100,size,iproc,NPROC,info,
     &               test_array(PADSIZE+1))
     
      
 ! Check answers
 
      DO i=1,PADSIZE
        IF (test_array(i) .NE. -1)
     &    CALL GC_ABORT(ME,NPROC,"Start of send array overwritten")
      ENDDO
      
      DO i=1,size
        IF (test_array(PADSIZE+i) .NE. iproc*i)
     &    CALL GC_ABORT(ME,NPROC,"Received data incorrect")
      ENDDO
      
      DO i=PADSIZE+size+1,PADSIZE*2+size
        IF (test_array(i) .NE. -1) 
     &    CALL GC_ABORT(ME,NPROC,"End of send array overwritten")
      ENDDO
      
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** IBCAST test ',iproc,
     &                          ' PASSED'  
      SEQ=SEQ+1
      
      RETURN
      END
     
     
