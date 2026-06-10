# 1 "gcg_split.F"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "gcg_split.F"
!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:11 $]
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


# 15 "gcg_split.F" 2

      SUBROUTINE GCG_SPLIT(ME, NPROC, COLOR, ISTAT, GID)
!     ******************************************************************
!     * Purpose:
!     *
!     *  GC groups routine. Splits processors in disjoint groups based 
!     *  on a color attribute.  
!     *
!     * Input:
!     *  ME      - my node ID
!     *  NPROC   - number of nodes
!     *  COLOR   - color attribute for this node
!     *
!     * Output:
!     *  GID     - group identifier
!     *  ISTAT   - status of split 0 is OK
!     *
!     * NOTES:
!     *  GCG_SPLIT() is a synchronizing call.
!     *
!     ******************************************************************
      IMPLICIT NONE
      INTEGER ME, NPROC, COLOR, GID, ISTAT





      INCLUDE 'mpif.h'

      LOGICAL GINITED
      DATA GINITED/.FALSE./
      SAVE GINITED


      ISTAT = 0
      IF (.NOT. GINITED) CALL GCG__INIT_INTERNALS(GINITED)

# 80 "gcg_split.F"


      CALL MPI_COMM_SPLIT(MPI_COMM_WORLD, COLOR, 0, GID, ISTAT)


      RETURN
      END
