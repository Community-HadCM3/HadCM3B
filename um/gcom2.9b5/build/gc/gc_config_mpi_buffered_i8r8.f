# 1 "gc_config.F"
# 1 "<built-in>"
# 1 "<command-line>"
# 1 "gc_config.F"
!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.5.1.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:14:10 $]
!   Author       [$Author: frpb $]
!=======================================================================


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
# 9 "gc_config.F" 2

      SUBROUTINE GC_CONFIG (MXPROC, MXCOLL, MXPT2PT, INTF)
!     ******************************************************************
!     * Purpose:
!     *
!     *  Return information about the GC configuration.
!     *
!     * Output:
!     *  MXPROC    - maximum numbers of processors compiled into the
!     *              interface
!     *  MXCOLL    - maximum number of elements for collective
!     *              operations
!     *  MXPT2PT   - maximum number of elements for point to point
!     *              operations
!     *  INTF      - name of interface selected at compile time
!     *
!     * NOTES:
!     *    
!     ******************************************************************

      IMPLICIT NONE
      INTEGER MXPROC, MXCOLL, MXPT2PT
      CHARACTER*(*) INTF
      INCLUDE 'gc_com.h'


      MXPROC = 1024
      MXCOLL = 1024
      MXPT2PT = GC_NONE
      INTF = 'GCOM Version ' // 
     &  "2.9b5" // 
     &  ' built at ' //
     &  "Wed May  6 08:47:33 PM BST 2026" // 
     &  ' Interface: ' //




     &     "Buffered MPI" // 
     &  ' 64'

      END
