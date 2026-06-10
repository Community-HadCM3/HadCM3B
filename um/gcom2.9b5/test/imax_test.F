!==============================================================================
! RCS Header:
!   File         [$Source: /home/fr0600/frpb/Projects/GCOM/GCOM_arch/test/imax_test.F,v $]
!   Revision     [$Revision: 1.2.1.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:42 $]
!   Author       [$Author: frpb $]
!==============================================================================


      SUBROUTINE IMAX_TEST(NPROC,ME,SEQ,SIZE,PADSIZE)
      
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
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** IMINMAX test'
      SEQ=SEQ+1
      
        CALL DO_IMAX_TEST(NPROC,ME,SEQ,size,PADSIZE)
      
      
      RETURN
      END
      
      SUBROUTINE DO_IMAX_TEST(NPROC,ME,SEQ,size,PADSIZE)
      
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
     &  test_array_max(PADSIZE+size+PADSIZE)
     &, test_array_min(PADSIZE+size+PADSIZE)
     
      INTEGER
     &  i,info

      test_array_max=-1
      test_array_min=-1
      DO i=1,size
       test_array_max(PADSIZE+i)=(ME+1)*i
       test_array_min(PADSIZE+i)=(ME+1)*i
      ENDDO

      CALL GC_IMAX(size,NPROC,info,test_array_max(PADSIZE+1))
      CALL GC_IMIN(size,NPROC,info,test_array_min(PADSIZE+1))
     
      
 ! Check answers
 
      DO i=1,PADSIZE
        IF (test_array_max(i) .NE. -1)
     &    CALL GC_ABORT(ME,NPROC,"Start of send array overwritten")
        IF (test_array_min(i) .NE. -1)
     &    CALL GC_ABORT(ME,NPROC,"Start of send array overwritten")
      ENDDO
      
      DO i=1,size
        IF (test_array_max(PADSIZE+i) .NE. NPROC*i)
     &    CALL GC_ABORT(ME,NPROC,"Received data incorrect")
        IF (test_array_min(PADSIZE+i) .NE. i)
     &    CALL GC_ABORT(ME,NPROC,"Received data incorrect") 
      ENDDO
      
      DO i=PADSIZE+size+1,PADSIZE*2+size
        IF (test_array_max(i) .NE. -1)
     &    CALL GC_ABORT(ME,NPROC,"End of send array overwritten")
        IF (test_array_min(i) .NE. -1)
     &    CALL GC_ABORT(ME,NPROC,"Start of send array overwritten") 
       ENDDO
      
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** IMINMAX test ',
     &                          ' PASSED'  
      SEQ=SEQ+1
      
      RETURN
      END
