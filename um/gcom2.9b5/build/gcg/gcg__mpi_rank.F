!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:27 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************

!=======================================================================
!  This is an INTERNAL routine to be used within the GCG interface ONLY.
!=======================================================================

#include "gcg_prolog.h"    

#if defined(MPI_SRC)
      INTEGER FUNCTION GCG__MPI_RANK(RANK, GID)

!     MPI Global to local rank translation routine. Translates
!     RANK in communicator MPI_COMM_WORLD to that of communicator
!     GID if RANK is a member of GID.

      IMPLICIT NONE
      INTEGER RANK, GID

#include "gcg__grmpi_common.h"

      INCLUDE 'mpif.h'
      INTEGER I, SIZE, IGID, ISTAT
      LOGICAL GINITED
      DATA GINITED/.FALSE./
      SAVE GINITED


      IF (.NOT. GINITED) CALL GCG__INIT_INTERNALS(GINITED)

      IF (.NOT. INITMPI) THEN
         INITMPI = .TRUE.
         CALL MPI_COMM_GROUP(MPI_COMM_WORLD, GIDW, ISTAT)

         CALL MPI_COMM_SIZE(MPI_COMM_WORLD, SIZE, ISTAT)
         DO I = 0, SIZE-1
            RANKS(I,1) = I
         ENDDO
      ENDIF

!---  Translate ranks from GID to MPI_COMM_WORLD GID
      CALL MPI_COMM_SIZE(GID, SIZE, ISTAT)
      CALL MPI_COMM_GROUP(GID, IGID, ISTAT)
      CALL MPI_GROUP_TRANSLATE_RANKS(IGID, SIZE, RANKS(0,1), GIDW,
     $     RANKS(0,2), ISTAT)
!---  Scali AS, added march 5. 2001
      CALL MPI_GROUP_FREE(IGID, ISTAT)
!---  Scali AS, added march 5. 2001

!---  Search for specified global rank in GID group
      DO I = 0, SIZE-1
         IF (RANKS(I,2) .EQ. RANK) THEN
            GCG__MPI_RANK = I
            RETURN
         ENDIF
      ENDDO

!---  Global rank RANK not found in GID:
      GCG__MPI_RANK = -1
      
      RETURN
      END

#else

      INTEGER FUNCTION GCG__MPI_RANK(dummy1,dummy2)

      IMPLICIT NONE
      
      INTEGER dummy1,dummy2
      
#include "gc__init_common.h"
      
      CALL GC_ABORT(GC__ME,GC__NPROC,
     &              'GCG__MPI_RANK called for non-MPI')
     
      GCG__MPI_RANK = -1
      
      RETURN
      END
#endif
