!==============================================================================
! RCS Header:
!   Revision     [$Revision: 1.3.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:31 $]
!   Author       [$Author: frpb $]
!==============================================================================
! GC.interface
!   Checks the interface has been well defined

#undef GC__INTERFACE_ID
#undef GC__INTERFACE
#undef GC__ERROR

#if defined(SHM_SRC)
#if defined(GC__INTERFACE)
#define GC__ERROR
#else
#define GC__INTERFACE_ID 1
#define GC__INTERFACE 'SHMEM'
#endif
#endif

#if defined(MPI_SRC)
#if defined(GC__INTERFACE)
#define GC__ERROR
#else
#if !defined(BUFFERED_MPI)
#define GC__INTERFACE_ID 2
#define GC__INTERFACE 'MPI'
#else
#define GC__INTERFACE_ID 3
#define GC__INTERFACE 'BUFFERED MPI'
#endif
#endif
#endif

#if defined(SERIAL_SRC)
#if defined(GC__INTERFACE)
#define GC_ERROR
#else
#define GC__INTERFACE_ID 0
#define GC__INTERFACE 'SERIAL'
#endif
#endif

#if !defined(GC__INTERFACE)
#define GC__INTERFACE_ID 0
#define GC__INTERFACE 'SERIAL'
#define SERIAL_SRC
#endif

#if defined(GC__ERROR)
ERROR GC: multiple INTERFACES defined.
#else
! GCOM Interface type: GC__INTERFACE
#endif
!============================================================
