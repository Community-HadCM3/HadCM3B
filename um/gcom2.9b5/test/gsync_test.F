!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:37 $]
!   Author       [$Author: frpb $]
!=======================================================================

      SUBROUTINE GSYNC_TEST(NPROC,ME,SEQ)
      
      IMPLICIT NONE
      
      INTEGER 
     &  NPROC    ! Number of processors
     &, ME       ! My processor ID
     &, SEQ      ! Output line number
      
      INTEGER 
     &  iproc    ! Processor loop counter
     &, istat    ! GCOM return code

      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** GSYNC test'
      SEQ=SEQ+1
      
      DO iproc=0,NPROC-1
        CALL GC_GSYNC(NPROC,istat)
        IF (iproc .EQ. ME) WRITE(6,*) SEQ, 'Processor ',ME, ' is alive.'
        SEQ=SEQ+1
      ENDDO
      
      CALL GC_GSYNC(NPROC,istat)
      
      RETURN
      END
