!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.1.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:39 $]
!   Author       [$Author: frpb $]
!=======================================================================



      SUBROUTINE A2A_TEST(NPROC,ME,SEQ,PADSIZE,XSIZE,ZSIZE)
      
      IMPLICIT NONE
      
      INTEGER
     &  NPROC    ! Number of processors
     &, ME       ! My processor ID
     &, SEQ      ! Output line number
     &, PADSIZE  ! Size of padding
     &, XSIZE    ! X size of array
     &, ZSIZE    ! Z size of array
     
      INTEGER
     &  iproc    ! Processor loop counter
     &, istat    ! GCOM return code
     
      CALL GC_GSYNC(NPROC,istat)
      
      IF (ME .EQ. 0) WRITE(6,*) SEQ,' *** ALL_TO_ALL test'
      SEQ=SEQ+1
      
      DO iproc=1,NPROC
        CALL DRIVE_A2A_TEST(NPROC,ME,SEQ,PADSIZE,XSIZE,ZSIZE,iproc)
      ENDDO
      
      RETURN
      END
      
      SUBROUTINE DRIVE_A2A_TEST(NPROC,ME,SEQ,PADSIZE,XSIZE,ZSIZE,iproc)
      
      IMPLICIT NONE
      
      INTEGER
     &  NPROC    ! Number of processors
     &, ME       ! My processor ID
     &, SEQ      ! Output line number
     &, PADSIZE  ! Size of padding
     &, XSIZE    ! X size of array
     &, ZSIZE    ! Z size of array
     &, iproc    ! test number
     
      REAL gathered_array(2*PADSIZE+(XSIZE*NPROC*ZSIZE))
      REAL scattered_array(2*PADSIZE+(XSIZE*ZSIZE))
      
      INTEGER
     &  i
     
      DO i=1,(2*PADSIZE+(XSIZE*NPROC*ZSIZE))
        gathered_array(i)=-1.0
      ENDDO
      DO i=1,(2*PADSIZE+(XSIZE*ZSIZE))
        scattered_array(i)=-1.0
      ENDDO
      
      CALL DO_A2A_TEST(NPROC,ME,SEQ,PADSIZE,XSIZE,ZSIZE,
     &                 gathered_array(PADSIZE+1),
     &                 scattered_array(PADSIZE+1),iproc)
     
      DO i=1,PADSIZE
        IF (gathered_array(i) .NE. -1.0)
     &   CALL GC_ABORT(ME,NPROC,"Start of gathered array overwritten")
        IF (scattered_array(i) .NE. -1.0)
     &   CALL GC_ABORT(ME,NPROC,"Start of scattered array overwritten")
      ENDDO
      
      DO i=PADSIZE+(XSIZE*NPROC*ZSIZE)+1,2*PADSIZE+(XSIZE*NPROC*ZSIZE)
        IF (gathered_array(i) .NE. -1.0)
     &   CALL GC_ABORT(ME,NPROC,"End of gathered array overwritten")
      ENDDO
      
      DO i=PADSIZE+(XSIZE*ZSIZE)+1,2*PADSIZE+(XSIZE*ZSIZE)
        IF (scattered_array(i) .NE. -1.0)
     &   CALL GC_ABORT(ME,NPROC,"End of scattered array overwritten")
      ENDDO
      
      IF (ME .EQ. iproc-1)
     &  WRITE(6,*) SEQ, ' *** ALL_TO_ALL test ',iproc,' PASSED'
      SEQ=SEQ+1 
      
      RETURN
      END
      
      SUBROUTINE DO_A2A_TEST(NPROC,ME,SEQ,PADSIZE,XSIZE,ZSIZE,
     &                       gathered_array,scattered_array,iproc)

      IMPLICIT NONE
       
     
      INTEGER
     &  NPROC    ! Number of processors
     &, ME       ! My processor ID
     &, SEQ      ! Output line number
     &, PADSIZE  ! Size of padding
     &, XSIZE    ! X size of array
     &, ZSIZE    ! Z size of array
     &, iproc    ! test number  
        
      REAL
     &  gathered_array(XSIZE,NPROC,ZSIZE)
     &, scattered_array(XSIZE,ZSIZE)

     
      INTEGER
     &  i,j,k,istat,gather_pe,to_send,to_recv
     &, send_map(7,NPROC)
     &, recv_map(7,NPROC)
     
      gather_pe=MOD(iproc,NPROC)
      to_send=0
      to_recv=0
      
      IF (ME .EQ. gather_pe) THEN
        DO k=1,ZSIZE
          DO j=1,NPROC
            DO i=1,XSIZE
              gathered_array(i,j,k)=(j-1)+i+(k-1)*10000.0
            ENDDO
          ENDDO
        ENDDO

        DO i=1,NPROC
          send_map(1,i)=i-1
          send_map(2,i)=(i-1)*XSIZE+1
          send_map(3,i)=ZSIZE
          send_map(4,i)=XSIZE*NPROC
          send_map(5,i)=XSIZE
          send_map(6,i)=1
          send_map(7,i)=XSIZE
        ENDDO
        
        to_send=NPROC
        
      ENDIF
      
      recv_map(1,1)=gather_pe
      recv_map(2,1)=1
      recv_map(3,1)=ZSIZE
      recv_map(4,1)=XSIZE
      recv_map(5,1)=XSIZE
      recv_map(6,1)=ME*XSIZE+1
      recv_map(7,1)=XSIZE*NPROC
      
      to_recv=1
         
      CALL GC_GSYNC(NPROC,istat)
      
      CALL GCG_RALLTOALLE(
     &  gathered_array,send_map,to_send,XSIZE*NPROC*ZSIZE,
     &  scattered_array,recv_map,to_recv,XSIZE*ZSIZE,
     &  0,0,istat)
      
      DO k=1,ZSIZE
        DO i=1,XSIZE
          IF (scattered_array(i,k) .NE. (ME+i+(k-1)*10000.0))
     &        CALL GC_ABORT(ME,NPROC,"Scattered array wrong")
        ENDDO
      ENDDO
      
      CALL GC_GSYNC(NPROC,istat)
      
      send_map(1,1)=gather_pe
      send_map(2,1)=1
      send_map(3,1)=ZSIZE
      send_map(4,1)=XSIZE
      send_map(5,1)=XSIZE
      send_map(6,1)=ME*XSIZE+1
      send_map(7,1)=XSIZE*NPROC
      to_send=1
      
      IF (ME .EQ. gather_pe) THEN
        DO k=1,ZSIZE
          DO J=1,NPROC
            DO I=1,XSIZE
              gathered_array(i,j,k)=-1.0
            ENDDO
          ENDDO
        ENDDO
        
        DO i=1,NPROC
          recv_map(1,i)=i-1
          recv_map(2,i)=(i-1)*XSIZE+1
          recv_map(3,i)=ZSIZE
          recv_map(4,i)=XSIZE*NPROC
          recv_map(5,i)=XSIZE
          recv_map(6,i)=1
          recv_map(7,i)=XSIZE
        ENDDO
        
        to_recv=NPROC
      ELSE
        to_recv=0
      ENDIF
      
      CALL GC_GSYNC(NPROC,istat)
      
      CALL GCG_RALLTOALLE(
     &  scattered_array,send_map,to_send,XSIZE*ZSIZE,
     &  gathered_array,recv_map,to_recv,XSIZE*NPROC*ZSIZE,
     &  0,0,istat)
     
      IF (ME .EQ. gather_pe) THEN
        DO k=1,ZSIZE
          DO j=1,NPROC
            DO i=1,XSIZE
              IF (gathered_array(i,j,k) .NE. (j-1)+i+(k-1)*10000.0)
     &          CALL GC_ABORT(ME,NPROC,"Gathered array wrong")
            ENDDO
          ENDDO
        ENDDO  
      ENDIF
      
      RETURN
      END
      
