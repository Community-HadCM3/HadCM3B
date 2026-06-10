!=======================================================================
! RCS Header:
!   Revision     [$Revision: 1.2.2.1 $]     Named [$Name: release#2_9_b5 $]
!   Last checkin [$Date: 2001/12/06 10:13:41 $]
!   Author       [$Author: frpb $]
!=======================================================================
      INTEGER ICBUF(MAX_CHARS/8)
      CHARACTER*MAX_CHARS CBUF
      EQUIVALENCE (ICBUF, CBUF)
      COMMON /GC__SHM_CHAR/ ICBUF
