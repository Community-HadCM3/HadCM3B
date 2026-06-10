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

#if !defined(MAX_GROUP)
#define MAX_GROUP 32
#endif
! Maximum number of groups per processor is MAX_GROUP

#if !defined(MAX_ROTATE)
#define MAX_ROTATE 8192
#endif
! Maximum number of elements in a rotate (shift) operation is MAX_ROTATE

!============================================================


