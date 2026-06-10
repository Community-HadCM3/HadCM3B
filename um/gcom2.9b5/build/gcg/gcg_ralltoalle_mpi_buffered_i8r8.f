# 1 "gcg_ralltoalle.F"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "gcg_ralltoalle.F"
!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.8.1.2 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/10 15:41:17 $]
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


# 15 "gcg_ralltoalle.F" 2

      SUBROUTINE GCG_RALLTOALLE(
     &   SEND_ARRAY, SEND_MAP, N_ITEMS_TO_SEND, SARR_LEN,
     &   RECV_ARRAY, RECV_MAP, N_ITEMS_TO_RECV, RARR_LEN,
     &   GID, FLAG, ISTAT)
!     ******************************************************************
!     * Purpose:
!     *
!     *  An extended all-to-all permutation of real data between the 
!     *  processors in a group. One processor may send several items 
!     *  of data to another processor. Similarly, a processor may 
!     *  receive several items from another processor. This routine 
!     *  may also be used for 1-to-all, all-to-1 and some-to-some
!     *  permutations.
!     *
!     * Input:
!     *  SEND_ARRAY       - array containing all data to be sent
!     *  SEND_MAP         - a map containing the following information
!     *                     for each of the items to be sent:
!     *                        1 - destination processor
!     *                        2 - base address in SEND_ARRAY
!     *                        3 - number of elements in this item 
!     *                        4 - stride between the elements in 
!     *                            SEND_ARRAY
!     *                        5 - element length
!     *                        6 - base address in the receiving 
!     *                            processor's RECV_ARRAY
!     *                        7 - stride between the elements in the
!     *                            receiving processor's RECV_ARRAY
!     *  N_ITEMS_TO_SEND  - total number of items to be sent from this
!     *                     processor
!     *  SARR_LEN         - length of SEND_ARRAY
!     *  RECV_MAP         - a map containing the following information
!     *                     for each of the items to be received:
!     *                        1 - source processor
!     *                        2 - base address in RECV_ARRAY
!     *                        3 - number of elements in this item 
!     *                        4 - stride between the elements in 
!     *                            RECV_ARRAY
!     *                        5 - element length
!     *                        6 - base address in the sending 
!     *                            processor's SEND_ARRAY
!     *                        7 - stride between the elements in the
!     *                            sending processor's SEND_ARRAY
!     *  N_ITEMS_TO_RECV  - total number of items to be received at this
!     *                     processor
!     *  RARR_LEN         - length of RECV_ARRAY
!     *  GID              - processor group ID
!     *  FLAG             - Not currently used. Expected to be used
!     *                     to characterize the permutation
!     *
!     * Output:
!     *  RECV_ARRAY       - array containing the received data, in
!     *                     the structure defined by RECV_MAP. 
!     *  ISTAT            - Status variable. 0 is OK, refer to the
!     *                     header files for nonzero status codes
!     *
!     ******************************************************************

      IMPLICIT NONE
      INTEGER N_ITEMS_TO_SEND, SARR_LEN, SEND_MAP(7,N_ITEMS_TO_SEND)
      INTEGER N_ITEMS_TO_RECV, RARR_LEN, RECV_MAP(7,N_ITEMS_TO_RECV)
      INTEGER GID, FLAG, ISTAT
      real*8 SEND_ARRAY(SARR_LEN), RECV_ARRAY(RARR_LEN)




      INTEGER MAX_BUF_SIZE

      INTEGER J


     
# 101 "gcg_ralltoalle.F"
      MAX_BUF_SIZE = 0






      DO J = 1, N_ITEMS_TO_SEND
         MAX_BUF_SIZE = MAX(MAX_BUF_SIZE, SEND_MAP(3,J)*SEND_MAP(5,J))
      ENDDO
      DO J = 1, N_ITEMS_TO_RECV
         MAX_BUF_SIZE = MAX(MAX_BUF_SIZE, RECV_MAP(3,J)*RECV_MAP(5,J))
      ENDDO
      CALL GCG_IMAX(1, GID, ISTAT, MAX_BUF_SIZE)
      CALL GCG__RALLTOALLE(
     &   SEND_ARRAY, SEND_MAP, N_ITEMS_TO_SEND, SARR_LEN,
     &   RECV_ARRAY, RECV_MAP, N_ITEMS_TO_RECV, RARR_LEN,
     &   GID, MAX_BUF_SIZE, FLAG, ISTAT)



      RETURN
      END


      SUBROUTINE GCG__RALLTOALLE(
     &   SEND_ARRAY, SEND_MAP, N_ITEMS_TO_SEND, SARR_LEN,
     &   RECV_ARRAY, RECV_MAP, N_ITEMS_TO_RECV, RARR_LEN,
     &   GID, MAX_BUF_SIZE, FLAG, ISTAT)

      IMPLICIT NONE
      INTEGER N_ITEMS_TO_SEND, SARR_LEN, SEND_MAP(7,N_ITEMS_TO_SEND)
      INTEGER N_ITEMS_TO_RECV, RARR_LEN, RECV_MAP(7,N_ITEMS_TO_RECV)
      INTEGER GID, MAX_BUF_SIZE, FLAG, ISTAT
      real*8 SEND_ARRAY(SARR_LEN), RECV_ARRAY(RARR_LEN)

      INTEGER I, J, K, L, LENGTH, LBASE, LSTRIDE, RBASE, RSTRIDE, TAG


      real*8 CBUF(MAX_BUF_SIZE)
# 151 "gcg_ralltoalle.F"
      INTEGER ME, GC_ME




# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc__mpi_common.h" 1
!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.1.1.2 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/11 08:11:11 $]
!   Author       [$Author: frpb $]
!=======================================================================

      INTEGER GC__MPI_MAXTAG  ! Maximum MPI TAG value allowed
      COMMON /GC__MPICOMMON/ GC__MPI_MAXTAG
# 156 "gcg_ralltoalle.F" 2


      
# 218 "gcg_ralltoalle.F"

      ISTAT = 0


      ME = GC_ME()






      DO J = 1, N_ITEMS_TO_SEND
      



         LBASE = SEND_MAP(2,J)
         LSTRIDE = SEND_MAP(4,J)
         IF (SEND_MAP(1,J) .EQ. ME) THEN  ! Sending to myself
           DO I=1,SEND_MAP(3,J)
             DO K=1,SEND_MAP(5,J)
               RECV_ARRAY(SEND_MAP(6,J) + (I-1)*SEND_MAP(7,J) +K-1)=
     &         SEND_ARRAY(LBASE + (I-1)*LSTRIDE + K-1)
             ENDDO
           ENDDO
         ELSE ! Sending to another processor
         
         L = 0
         DO I = 1, SEND_MAP(3,J)
            DO K = 1, SEND_MAP(5,J)
               L = L + 1
               CBUF(L) = SEND_ARRAY(LBASE + (I-1)*LSTRIDE + K-1)
            ENDDO
         ENDDO
         LENGTH = SEND_MAP(3,J)*SEND_MAP(5,J)

         TAG=MOD(SEND_MAP(6,J),GC__MPI_MAXTAG)




         CALL GC_RSEND(TAG, LENGTH, SEND_MAP(1,J), ISTAT, CBUF, CBUF)
         IF (ISTAT .NE. 0) RETURN
         
         ENDIF  ! IF (SEND_MAP(1,J) .EQ. ME)



      ENDDO




      DO J = 1, N_ITEMS_TO_RECV
         IF (RECV_MAP(1,J) .NE. ME) THEN ! Only receive if the message
                                         ! is not from myself

         LBASE = RECV_MAP(2,J)
         LSTRIDE = RECV_MAP(4,J)
         LENGTH = RECV_MAP(3,J)*RECV_MAP(5,J)

         TAG=MOD(RECV_MAP(2,J),GC__MPI_MAXTAG)



         CALL GC_RRECV(TAG, LENGTH, RECV_MAP(1,J), ISTAT, CBUF, CBUF)
         IF (ISTAT .NE. 0) RETURN
         L = 0
         DO I = 1, RECV_MAP(3,J)
            DO K = 1, RECV_MAP(5,J)
               L = L + 1
               RECV_ARRAY(LBASE + (I-1)*LSTRIDE + K-1) = CBUF(L)
            ENDDO
         ENDDO

         ENDIF ! IF (RECV_MAP(1,J) .NE. ME)

      ENDDO







      
      RETURN
      END
