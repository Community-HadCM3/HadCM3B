# 1 "gcg_rvecshift.F"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "gcg_rvecshift.F"
!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:21 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************


# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_prolog.h" 1
!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:36 $]
!   Author       [$Author: frpb $]
!=======================================================================
!=======================================================================
!                           START OF GCOM-GCG PROLOG                   !
!=======================================================================
!=======================================================================

# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_limits.h" 1
!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:32 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GC.limits
!   GCOM dimensioning. The user may change this by preprocessor
!   directives on the command line when compiling GCOM. The
!   default setting corresponds to:
!    -DMAX_PROC=1024
!    -DMAX_COLL=1024
!    -DMAX_CHARS=65536

!    -DMPI_BSEND_BUFFER_SIZE=160000





! Maximum number of processors is 1024




! Maximum size of the arrays used in collective operations is 1024




! Maximum number of characters to be transmitted by any GCOM routine is
! 65536
! (Must be multiple of 8 for work alignment)





! Size of MPI Send buffer is 160000


!============================================================
# 12 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_prolog.h" 2

# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_limits.h" 1
!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:35 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GCG.limits
!   GCOM dimensioning for GCG. The user may change this by preprocessor
!   directives on the command line when compiling GCOM. The
!   default setting corresponds to:
!    -DMAX_GROUP=32
!    -DMAX_ROTATE=8192




! Maximum number of groups per processor is 32




! Maximum number of elements in a rotate (shift) operation is 8192

!============================================================


# 13 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_prolog.h" 2

# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_constants.h" 1
!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:31 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GC.constants
!   Constants used internally within GCOM








!============================================================
# 14 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_prolog.h" 2

# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_constants.h" 1
!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:34 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GCG.constants
!   Constants used internally within GCOM GCG



!============================================================
# 15 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_prolog.h" 2

# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_interface.h" 1
!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:31 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GC.interface
!   Checks the interface has been well defined





# 22 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_interface.h"

# 36 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_interface.h"

# 45 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_interface.h"










! GCOM Interface type: 'BUFFERED MPI'

!============================================================
# 16 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_prolog.h" 2

# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_precision.h" 1
!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.3 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2003/03/14 08:49:27 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GC.precision
!   Architecture dependent flags for word length
!   Cray defaults to 64bit REAL, 64bit INTEGER
!   Otherwise default is 32bit REAL, 32bit INTEGER

# 41 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_precision.h"
! Using 64bit INTEGERs






! Using 64bit REALs



! And some derived quantities













# 75 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_precision.h"

!============================================================
# 17 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_prolog.h" 2

# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_mtags.h" 1
!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:32 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GC.mtags
!   Message tags reserved by GCOM
!   All MPI tags must be below 2^15
!   Tags 99999960-80 are reserved for GCG (groups)
# 54 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_mtags.h"
!============================================================
# 18 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_prolog.h" 2

# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_mtags.h" 1
!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:35 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GCG.mtags
!   Message tags reserved by GCOM GCG
!   All MPI tags must be below 2^15
!   Tags 99999960-80 are reserved for GCG (groups)
# 42 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_mtags.h"

!============================================================
# 19 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg_prolog.h" 2






!=======================================================================
!=======================================================================
!                           END OF GCOM-GCG PROLOG                     !
!=======================================================================
!=======================================================================


# 15 "gcg_rvecshift.F" 2

      SUBROUTINE GCG_RVECSHIFT (LVL, LSL, LSO, NV, SHFT, WRAP, FIELD, 
     &     GID, ISTAT)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Shift (rotate) the elements in a set of vectors distributed
!     *  across all members of a group.
!     *
!     * Input:
!     *  LVL     - Local Vector Length
!     *  LSL     - Local Shift Length (the length of the subsection to 
!     *            be shifted for each vector)
!     *  LSO     - Local Shift Offset (element where the summation 
!     *            start)
!     *  NV      - Number of Vectors
!     *  SHFT    - Number of Shifts to be done
!     *  WRAP    - Logical indicating whether the vectors should be
!     *            wrapped around on shifts
!     *  FIELD   - local array containing the vectors to be shifted
!     *  GID     - processor group ID
!     *
!     * Output:
!     *  FIELD   - Local array containing the shifted data
!     *  ISTAT   - status of rsum. 0 is OK (1 only),
!     *            refer to the header files for nonzero status codes
!     *
!     * NOTES:       
!     *
!     ******************************************************************

      IMPLICIT NONE

      INTEGER LVL, LSL, LSO, NV, SHFT, GID, ISTAT
      real*8 FIELD(LVL,NV)
      LOGICAL WRAP

# 65 "gcg_rvecshift.F"
      INCLUDE 'mpif.h'
      INTEGER STATUS(MPI_STATUS_SIZE)

      INCLUDE 'gc_com.h'
      INTEGER I, J, K, ME, GRANK, GSIZE, GRANK0, IGID, ILOC, GJ

# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gcg__rotate_common.h" 1
!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:45 $]
!   Author       [$Author: frpb $]
!=======================================================================
      INTEGER LDLEN
      INTEGER LST(2), GLST(2,0:1024-1)
      real*8 GARR(8192), HARR(8192)
      INTEGER PAD_I1(1),PAD_R1(1),
     &        PAD_L1(1)
      INTEGER PAD_I2(1),PAD_R2(1)
      COMMON/GCG__ROTATE/ PAD_I1, LST, PAD_I2, GLST,   ! ROTI
     &                    PAD_R1, GARR, PAD_R2, HARR,  ! ROTR
     &                    PAD_L1, LDLEN                ! ROTL
# 71 "gcg_rvecshift.F" 2

      ISTAT = 0


!---  Return if no shifts
      IF (SHFT .EQ. 0) RETURN


# 107 "gcg_rvecshift.F"


      IF (GID .EQ. 0) THEN
         IGID = MPI_COMM_WORLD
      ELSE
         IGID = GID
      ENDIF
      CALL MPI_COMM_RANK(IGID, GRANK, ISTAT)
      CALL MPI_COMM_SIZE(IGID, GSIZE, ISTAT)
      GRANK0 = 0



!---  Check if one or more processors in the group is asked to shift 
!     more elements than it has
      LDLEN = LVL - (LSO + LSL - 1)
      CALL GCG_IMIN(1, GID, ISTAT, LDLEN)
      IF (LDLEN .LT. 0 .OR. ISTAT .LT. 0) THEN
         ISTAT = -1
         RETURN
      ENDIF

# 174 "gcg_rvecshift.F"

!---  Send the shift length and offset of all processors to the first
!     processor in the group. 
      LST(1) = LSL
      LST(2) = LSO
      IF (GRANK .NE. 0) THEN






         CALL MPI_BSEND(LST, 8*2, MPI_BYTE, GRANK0, 32722,
     $        IGID, ISTAT)





      ELSE



         DO I = 1, GSIZE-1

            CALL MPI_RECV(GLST(1,I), 8*2, MPI_BYTE, I,
     $           32722, IGID, STATUS, ISTAT)

         ENDDO


!---  Exit if total length of the vectors is greater than 8192

         GLST(1,0) = LSL
         GLST(2,0) = LSO
         GJ = 0
         DO I = 0,GSIZE-1
            GJ = GJ + GLST(1,I)
         ENDDO
         IF (GJ .GT. 8192) 
     $      CALL GCG__ERRLIM(1, 'RVECSHIFT', 'ROTATE', 8192, GJ)

      ENDIF

!---  Loop over all vectors 
      DO K = 1,NV

# 232 "gcg_rvecshift.F"

!---  Send to first processor in the group, which do the rotate
!     and distribute back again





         IF (GRANK .NE. 0) THEN


            CALL MPI_BSEND(FIELD(LSO,K), 8*LSL, MPI_BYTE, GRANK0,
     $           32723, IGID, ISTAT)




            CALL MPI_RECV(FIELD(LSO,K), 8*LSL, MPI_BYTE, GRANK0,
     $           32724, IGID, STATUS, ISTAT)


         ELSE
            
            DO J = 1, LSL
               GARR(J) = FIELD(LSO+J-1,K)
            ENDDO
            GJ = LSL
         
            DO  I = 1, GSIZE-1
# 286 "gcg_rvecshift.F"
               CALL MPI_RECV(GARR(GJ+1), 8*GLST(1,I), MPI_BYTE,
     $              I, 32723, IGID, STATUS, ISTAT)

               GJ = GJ + GLST(1,I)
            ENDDO

            IF (SHFT .GT. 0) THEN
               IF (WRAP) THEN
                  DO I = 1, SHFT
                     HARR(I) = GARR(GJ-SHFT+I)
                  ENDDO
               ELSE
                  DO I = 1, SHFT
                     HARR(I) = GARR(I)
                  ENDDO
               ENDIF
               DO I = 1, GJ-SHFT
                  HARR(I+SHFT) = GARR(I)
               ENDDO
            ELSE
               DO I = 1-SHFT, GJ
                  HARR(I+SHFT) = GARR(I)
               ENDDO
               IF (WRAP) THEN
                  DO I = 1,-SHFT
                     HARR(GJ+SHFT+I) = GARR(I)
                  ENDDO
               ELSE
                  DO I = 1,-SHFT
                     HARR(GJ+SHFT+I) = GARR(GJ+SHFT+I)
                  ENDDO
               ENDIF
            ENDIF


            DO J = 1, LSL
               FIELD(LSO+J-1,K) = HARR(J)
            ENDDO
            GJ = LSL




# 357 "gcg_rvecshift.F"
            DO I = 1, GSIZE-1

               CALL MPI_BSEND(HARR(GJ+1), 8*GLST(1,I), MPI_BYTE,
     $              I, 32724, IGID, ISTAT)




               GJ = GJ + GLST(1,I)
            ENDDO


         ENDIF

# 380 "gcg_rvecshift.F"

      ENDDO



      RETURN
      END
