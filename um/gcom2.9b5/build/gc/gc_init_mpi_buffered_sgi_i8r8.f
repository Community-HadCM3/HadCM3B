# 1 "gc_init.F"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "gc_init.F"
!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.11.1.3 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2002/08/16 14:42:20 $]
!   Author       [$Author: frpb $]
!=======================================================================

! *****************************COPYRIGHT*******************************
! (c) CROWN COPYRIGHT 2001, Met Office, All Rights Reserved.           
! Please refer to Copyright file in top level GCOM directory
!                 for further details
! *****************************COPYRIGHT*******************************


# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_prolog.h" 1
!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:30 $]
!   Author       [$Author: frpb $]
!=======================================================================
!=======================================================================
!                               START OF GCOM PROLOG                   !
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
# 12 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_prolog.h" 2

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
# 13 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_prolog.h" 2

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
# 14 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_prolog.h" 2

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
# 15 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_prolog.h" 2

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
# 16 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc_prolog.h" 2






!=======================================================================
!=======================================================================
!                               END OF GCOM PROLOG                     !
!=======================================================================
!=======================================================================
# 15 "gc_init.F" 2

      SUBROUTINE GC_INIT (PATH, ME, NPROC)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Initialize all (machine dependent) variables used in the
!     *  communication. 
!     *
!     * Input:
!     *  NPROC   - OBSOLETE [ number of nodes (PVM_SRC only)   ]
!     *  PATH    - OBSOLETE [ path name of executable to be    ]
!     *                     [ spawned (PVM_SRC only) used only ]
!     *                     [ if first character is non-blank. ]
!     *
!     * Output:
!     *  NPROC   - number of nodes 
!     *  ME      - my node ID, 0..NPROC-1
!     *
!     * NOTES:       
!     *  Initialize BCAST_SYNC_WRK, REDUCESYNC (SHMEM only).
!     *
!     ******************************************************************

      IMPLICIT NONE
      CHARACTER*(*) PATH
      INTEGER ME, NPROC

# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc__init_common.h" 1
!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:37 $]
!   Author       [$Author: frpb $]
!=======================================================================
      INTEGER GC__NPROC, GC__ME
      LOGICAL GC__INITED
      COMMON /GC__INIT/ GC__NPROC, GC__ME, GC__INITED
# 42 "gc_init.F" 2







      INCLUDE 'mpif.h'
      INTEGER INFO
      LOGICAL MPIFLAG

      INTEGER BSEND_BUFFER(160000)
      SAVE BSEND_BUFFER


            INTEGER IERR

# 1 "/home/b56i/ggpjv.b56i/UM_HOME/um/gcom2.9b5/build/include/gc__mpi_common.h" 1
!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.1.1.2 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/11 08:11:11 $]
!   Author       [$Author: frpb $]
!=======================================================================

      INTEGER GC__MPI_MAXTAG  ! Maximum MPI TAG value allowed
      COMMON /GC__MPICOMMON/ GC__MPI_MAXTAG
# 59 "gc_init.F" 2


      LOGICAL INITED
      INTEGER I
      DATA INITED/.FALSE./
      SAVE INITED


      IF (INITED) THEN
         RETURN
      ELSE
         CALL GC__INIT_INTERNALS(INITED)
      ENDIF

# 82 "gc_init.F"


      CALL MPI_INIT(INFO)
      CALL MPI_COMM_RANK(MPI_COMM_WORLD, ME, INFO)
      CALL MPI_COMM_SIZE(MPI_COMM_WORLD, NPROC, INFO)
      CALL MPI_ATTR_GET(MPI_COMM_WORLD,MPI_TAG_UB,GC__MPI_MAXTAG,
     $                  MPIFLAG,INFO)


      CALL MPI_BUFFER_ATTACH(BSEND_BUFFER, 
     $                       160000*8, IERR)










      IF (NPROC .GT. 1024) CALL GC__ERRLIM(0, 'INIT', 'PROC', 
     $                                         1024, NPROC)


      GC__NPROC = NPROC
      GC__ME = ME
      GC__INITED = .TRUE.
      
      IF (GC__ME .EQ. 0) CALL GC__STAMP()
      
      RETURN
      END
