!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.1.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:38 $]
!   Author       [$Author: frpb $]
!=======================================================================



      SUBROUTINE ISEND_TEST(NPROC,ME,SEQ,SIZE,PADSIZE)
      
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
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** ISEND test'
      SEQ=SEQ+1
      
      DO iproc=1,NPROC
        CALL DO_ISEND_TEST(NPROC,ME,SEQ,size,PADSIZE,iproc)
      ENDDO
      
      
      RETURN
      END
      
      SUBROUTINE DO_ISEND_TEST(NPROC,ME,SEQ,size,PADSIZE,iproc)
      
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
     &  test_send_array(PADSIZE+size+PADSIZE)
     &, test_recv_array(PADSIZE+size+PADSIZE)
     
      INTEGER
     &  i,len,istat
     &, send_to,send_tag
     &, recv_from,recv_tag
     
      send_to=MOD(ME+iproc,NPROC)
      recv_from=MOD(ME-iproc+NPROC,NPROC)
      
      send_tag=send_to*1000
      recv_tag=ME*1000
      
      len=size
     
      DO i=1,PADSIZE+len+PADSIZE
        test_send_array(i)=-1
        test_recv_array(i)=-1
      ENDDO
      
      DO i=1,len
        test_send_array(PADSIZE+i)=ME*i
      ENDDO
      
      CALL GC_ISEND(send_tag,len,send_to,istat,
     &              test_recv_array(PADSIZE+1),
     &              test_send_array(PADSIZE+1))
     
      CALL GC_SSYNC(NPROC,istat)
      
      CALL GC_IRECV(recv_tag,len,recv_from,istat,
     &              test_recv_array(PADSIZE+1),
     &              test_send_array(PADSIZE+1))
     
      CALL GC_GSYNC(NPROC,istat)
      
 ! Check answers
 
      DO i=1,PADSIZE
        IF (test_send_array(i) .NE. -1)
     &    CALL GC_ABORT(ME,NPROC,"Start of send array overwritten")
        IF (test_recv_array(i) .NE. -1)
     &    CALL GC_ABORT(ME,NPROC,"Start of receive array overwritten")
      ENDDO
      
      DO i=1,len
        IF (test_recv_array(PADSIZE+i) .NE. recv_from*i)
     &    CALL GC_ABORT(ME,NPROC,"Received data incorrect")
      ENDDO
      
      DO i=PADSIZE+len+1,PADSIZE*2+len
        IF (test_send_array(i) .NE. -1) 
     &    CALL GC_ABORT(ME,NPROC,"End of send array overwritten")
        IF (test_recv_array(i) .NE. -1)
     &    CALL GC_ABORT(ME,NPROC,"End of receive array overwritten")
      ENDDO
      
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** ISEND test ',iproc,
     &                          ' PASSED'  
      SEQ=SEQ+1
      
      RETURN
      END
     
     
