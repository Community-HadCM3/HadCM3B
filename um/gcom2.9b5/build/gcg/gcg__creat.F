!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:24 $]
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

#if defined(SHM_SRC)

      SUBROUTINE GCG__CREAT(ME, NPROC, PROCLIST, ISTAT, GID)

!     Group creation routine

      IMPLICIT NONE
      INTEGER ME, NPROC, PROCLIST(NPROC), ISTAT, GID

#include "gcg__grstore_common.h"

      INCLUDE 'mpp/shmem.fh'

#include "gcg__barrier_common.h"

      INTEGER I, IGID
      LOGICAL FOUND


      ISTAT = -1

!---  Argument checking
      DO I = 1, NPROC
         IF (ME .EQ. PROCLIST(I)) GOTO 100
      ENDDO
      RETURN
 100  CONTINUE

!---  Sort PROCLIST on increasing proc id
      CALL GC__QSORT(NPROC, PROCLIST)

!---  Remove duplicates
      FOUND = .FALSE.
      DO I = 2, NPROC
         IF (PROCLIST(I-1) .EQ. PROCLIST(I)) THEN
            PROCLIST(I-1) = MAX_PROC+1
            FOUND = .TRUE.
         ENDIF
      ENDDO
      IF (FOUND) THEN
         CALL GC__QSORT(NPROC, PROCLIST)
         I = NPROC + 1
 200     CONTINUE
         I = I - 1
         IF (I .GT. 0 .AND. PROCLIST(I) .EQ. MAX_PROC+1) GOTO 200
         NPROC = I
      ENDIF
      IF (NPROC .EQ. 0) RETURN

!---  Fill in a new groups entry, first find a free slot,
      IGID = 0
      DO I = 1, MAX_GROUP
         IF (GR_ID(I) .EQ. 0) THEN
            IGID = I
            GOTO 300
         ENDIF
      ENDDO
 300  CONTINUE
      IF (IGID .EQ. 0) CALL GCG__ERRLIM(1, 'SPLIT', 'GROUP', MAX_GROUP, 
     $                                  MAX_GROUP+1)

!---  then fill in everything except the GID
      GR_SZ(IGID) = NPROC
      DO I = 1, NPROC
         GR_MEM(GR_ILOC+I) = PROCLIST(I)
      ENDDO
      GR_LOC(IGID) = GR_ILOC + 1
      GR_ILOC = GR_ILOC + NPROC

!---  Initialize the sync_flag if SHMEM

      GCG_SYNC_FLAG(IGID) = NPROC

!---  Communicate a group ID from the sequence leader
      ISTAT = GC__OK
      CALL GC_SSYNC(NPROC,ISTAT)
      IF (ME .EQ. PROCLIST(1)) THEN
         GR_SEQNO = GR_SEQNO + 1
         SEQNO = GR_SEQNO
         DO I = 2, NPROC
            CALL GC_ISEND(GCGID__NEW, 1, PROCLIST(I), ISTAT, SEQNO,
     $           GR_SEQNO)
         ENDDO
      ENDIF
      CALL GC_SSYNC(NPROC,ISTAT)
      IF (ME .NE. PROCLIST(1)) THEN
         CALL GC_IRECV(GCGID__NEW, 1, PROCLIST(1), ISTAT, SEQNO,
     $        GR_SEQNO)
      ENDIF
      CALL GC_SSYNC(NPROC,ISTAT)

!---  Encode the unique GID
      GR_ID(IGID) = SEQNO*MAX_PROC + PROCLIST(1)
      GID = GR_ID(IGID)
      
      RETURN
      END

      SUBROUTINE GC__QSORT (N, IX)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Sort an integer array using a modified QUICKSORT algorithm -
!     *  a simplified version of SLATEC ISORT().
!     *
!     * Input:
!     *  N     - dimension of integer input array to be sorted
!     *  IX    - integer input data array
!     *
!     * Output:
!     *  IX    - integer data sorted in increasing order
!     *
!     * NOTES:       
!     *
!     ******************************************************************

      IMPLICIT NONE
      INTEGER N, IX(N)

      REAL R
      INTEGER I, IJ, J, K, L, M, T, TT, IL(21), IU(21)


      IF (N .LT. 1) RETURN

      M = 1
      I = 1
      J = N
      R = 0.375E0

   20 IF (I .EQ. J) GO TO 60
      IF (R .LE. 0.5898437E0) THEN
         R = R+3.90625E-2
      ELSE
         R = R-0.21875E0
      ENDIF

   30 K = I

!     Select a central element of the array and save it in location T
      IJ = I + INT((J-I)*R)
      T = IX(IJ)

!     If first element of array is greater than T, interchange with T
      IF (IX(I) .GT. T) THEN
         IX(IJ) = IX(I)
         IX(I) = T
         T = IX(IJ)
      ENDIF
      L = J

!     If last element of array is less than than T, interchange with T
      IF (IX(J) .LT. T) THEN
         IX(IJ) = IX(J)
         IX(J) = T
         T = IX(IJ)

!        If first element of array is greater than T, interchange with T
         IF (IX(I) .GT. T) THEN
            IX(IJ) = IX(I)
            IX(I) = T
            T = IX(IJ)
         ENDIF
      ENDIF

!     Find an element in the second half of the array which is smaller
!     than T
   40 L = L-1
      IF (IX(L) .GT. T) GO TO 40

!     Find an element in the first half of the array which is greater
!     than T
   50 K = K+1
      IF (IX(K) .LT. T) GO TO 50

!     Interchange these elements
      IF (K .LE. L) THEN
         TT = IX(L)
         IX(L) = IX(K)
         IX(K) = TT
         GO TO 40
      ENDIF

!     Save upper and lower subscripts of the array yet to be sorted
      IF (L-I .GT. J-K) THEN
         IL(M) = I
         IU(M) = L
         I = K
         M = M+1
      ELSE
         IL(M) = K
         IU(M) = J
         J = L
         M = M+1
      ENDIF
      GO TO 70

!     Begin again on another portion of the unsorted array
   60 M = M-1
      IF (M .EQ. 0) RETURN
      I = IL(M)
      J = IU(M)

   70 IF (J-I .GE. 1) GO TO 30
      IF (I .EQ. 1) GO TO 20
      I = I-1

   80 I = I+1
      IF (I .EQ. J) GO TO 60
      T = IX(I+1)
      IF (IX(I) .LE. T) GO TO 80
      K = I

   90 IX(K+1) = IX(K)
      K = K-1
      IF (T .LT. IX(K)) GO TO 90
      IX(K+1) = T
      GO TO 80

      RETURN
      END

#else

      SUBROUTINE GCG__CREAT(dummy1,dummy2,dummy3,dummy4,dummy5)
      
      IMPLICIT NONE
      
      INTEGER dummy1,dummy2,dummy3,dummy4,dummy5
      
#include "gc__init_common.h"
      
      CALL GC_ABORT(GC__ME,GC__NPROC,
     &              'GCG__CREAT called for non-SHMEM')
      
      RETURN
      END
#endif

