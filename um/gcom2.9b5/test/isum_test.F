!==============================================================================
! RCS Header:
!   File         [$Source: /home/fr0600/frpb/Projects/GCOM/GCOM_arch/test/isum_test.F,v $]
!   Revision     [$Revision: 1.2.1.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:44 $]
!   Author       [$Author: frpb $]
!==============================================================================


      SUBROUTINE ISUM_TEST(NPROC,ME,SEQ,SIZE,PADSIZE)
      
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
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** ISUM test'
      SEQ=SEQ+1
      
        CALL DO_ISUM_TEST(NPROC,ME,SEQ,size,PADSIZE)
      
      
      RETURN
      END
      
      SUBROUTINE DO_ISUM_TEST(NPROC,ME,SEQ,size,PADSIZE)
      
      IMPLICIT NONE
      
      INTEGER 
     &  NPROC    ! Number of processors
     &, ME       ! My processor ID
     &, SEQ      ! Output line number
     &, PADSIZE  ! Size of padding
     &, size     ! size of message
     
      LOGICAL
     &  pass     ! did we succeed?
     
      INTEGER
     &  test_array(PADSIZE+size+PADSIZE)
     
      INTEGER
     &  i,info

      test_array=-1
      DO i=1,size
       test_array(PADSIZE+i)=i
      ENDDO

      CALL GC_ISUM(size,NPROC,info,test_array(PADSIZE+1))
      
 ! Check answers
 
      DO i=1,PADSIZE
        IF (test_array(i) .NE. -1)
     &    CALL GC_ABORT(ME,NPROC,"Start of send array overwritten")
      ENDDO
      
      DO i=1,size
        IF (test_array(PADSIZE+i) .NE. NPROC*i)
     &    CALL GC_ABORT(ME,NPROC,"Received data incorrect")
      ENDDO
      
      DO i=PADSIZE+size+1,PADSIZE*2+size
        IF (test_array(i) .NE. -1)
     &    CALL GC_ABORT(ME,NPROC,"End of send array overwritten")
       ENDDO
      
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** ISUM test ',
     &                          ' PASSED'  
      SEQ=SEQ+1
      
      RETURN
      END
