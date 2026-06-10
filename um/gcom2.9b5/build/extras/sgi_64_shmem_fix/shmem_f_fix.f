!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.2 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2002/08/23 08:46:01 $]
!   Author       [$Author: frpb $]
!=======================================================================

! Wrapper routines allowing executables running at full 64 bits
! (ie. integers as well) to call the 64bit shmem routines.

!-----------------------------------------------------------------  
      SUBROUTINE shmem_put(TARGET64,SOURCE64,LEN64,PE64)

      IMPLICIT NONE
            
      REAL*8 TARGET64
      REAL*8 SOURCE64
      INTEGER*8 LEN64
      INTEGER*8 PE64
      
      INTEGER*4 LEN32
      INTEGER*4 PE32
      
      LEN32=LEN64
      PE32=PE64
      
      CALL shmem_put64(TARGET64,SOURCE64,LEN32,PE32)
      
      RETURN
      END
      
!-----------------------------------------------------------------      
      SUBROUTINE shmem_get(TARGET64,SOURCE64,LEN64,PE64)

      IMPLICIT NONE
       
      REAL*8 TARGET64
      REAL*8 SOURCE64
      INTEGER*8 LEN64
      INTEGER*8 PE64
      
      INTEGER*4 LEN32
      INTEGER*4 PE32
      
      LEN32=LEN64
      PE32=PE64
      
      CALL shmem_get64(TARGET64,SOURCE64,LEN32,PE32)
      
      RETURN
      END
      
!-----------------------------------------------------------------      
      SUBROUTINE shmem_get4(TARGET32,SOURCE32,LEN64,PE64)

      IMPLICIT NONE
       
      REAL*4 TARGET32
      REAL*4 SOURCE32
      INTEGER*8 LEN64
      INTEGER*8 PE64
      
      INTEGER*4 LEN32
      INTEGER*4 PE32
      
      LEN32=LEN64
      PE32=PE64
      
      CALL shmem_get32(TARGET32,SOURCE32,LEN32,PE32)
      
      RETURN
      END
      
!-----------------------------------------------------------------        
      SUBROUTINE shmem_iget(TARGET64,SOURCE64,LEN64,PE64)

      IMPLICIT NONE
      
      REAL*8 TARGET64
      REAL*8 SOURCE64
      INTEGER*8 LEN64
      INTEGER*8 PE64
      
      INTEGER*4 LEN32
      INTEGER*4 PE32
      
      LEN32=LEN64
      PE32=PE64
      
      CALL shmem_iget64(TARGET64,SOURCE64,LEN32,PE32)
      
      RETURN
      END
      
!-----------------------------------------------------------------  
      SUBROUTINE shmem_broadcast(TARGET64,SOURCE64,NLONG64,PE_ROOT64,
     &                           PE_START64,LOGPE_STRIDE64,PE_SIZE64,
     &                           PSYNC64)
     
      IMPLICIT NONE
            
      REAL*8 TARGET64,SOURCE64
      INTEGER*8 NLONG64,PE_ROOT64,PE_START64,LOGPE_STRIDE64,PE_SIZE64,
     &          PSYNC64
     
      INTEGER*4 NLONG32,PE_ROOT32,PE_START32,LOGPE_STRIDE32,PE_SIZE32
      
      NLONG32=NLONG64
      PE_ROOT32=PE_ROOT64
      PE_START32=PE_START64
      LOGPE_STRIDE32=LOGPE_STRIDE64
      PE_SIZE32=PE_SIZE64
      
      CALL shmem_broadcast64(TARGET64,SOURCE64,NLONG32,PE_ROOT32,
     &                       PE_START32,LOGPE_STRIDE32,PE_SIZE32,
     &                       PSYNC64)
     
      RETURN
      END
      
!-----------------------------------------------------------------  
      SUBROUTINE shmem_broadcast4(TARGET32,SOURCE32,NLONG64,PE_ROOT64,
     &                           PE_START64,LOGPE_STRIDE64,PE_SIZE64,
     &                           PSYNC64)
     
      IMPLICIT NONE
            
      REAL*4 TARGET32,SOURCE32
      INTEGER*8 NLONG64,PE_ROOT64,PE_START64,LOGPE_STRIDE64,PE_SIZE64,
     &          PSYNC64
     
      INTEGER*4 NLONG32,PE_ROOT32,PE_START32,LOGPE_STRIDE32,PE_SIZE32
      
      NLONG32=NLONG64
      PE_ROOT32=PE_ROOT64
      PE_START32=PE_START64
      LOGPE_STRIDE32=LOGPE_STRIDE64
      PE_SIZE32=PE_SIZE64
      
      CALL shmem_broadcast32(TARGET32,SOURCE32,NLONG32,PE_ROOT32,
     &                       PE_START32,LOGPE_STRIDE32,PE_SIZE32,
     &                       PSYNC64)
     
      RETURN
      END
      
!-----------------------------------------------------------------  
      SUBROUTINE shmem_wait(IVAR64,CMP_VALUE64)
      
      IMPLICIT NONE
      
      ITNEGER*8 IVAR64,CMP_VALUE64
      
      CALL shmem_int8_wait(IVAR64,CMP_VALUE64)
      
      RETURN
      END
      
!-----------------------------------------------------------------  
