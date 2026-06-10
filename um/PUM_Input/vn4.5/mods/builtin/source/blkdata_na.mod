*ID PXBLKDAT
*/
*/ Takes the data initialisation from PARCOMM, DECOMPDB, COASIS,
*/ and puts it in BLKDATA
*/
*/ (1)
*/
*DECLARE PARCOMM
*D GPB0F402.200,GPB0F402.202
*/
*COMDECK PARVARDT
*IF DEF,MPP
!========================== COMDECK PARVARDT ====================
! Description:
!
!     This COMDECK contains data initialisation for variables in
!     PARCOMM.
!
!   History:
!
!   4.4    20/11/98  New comdeck.  A. Van der Wal
!
C
      DATA current_decomp_type/-1/  ! set the initial decomposition
C                                   ! to an "unset" value
C
! ---------------------- End of comdeck PARVARDT ----------------------
*ENDIF
*/
*/ (2)
*/
*DECLARE DECOMPDB
*D DECOMPDB.59,DECOMPDB.60
*/
*COMDECK DECOMPDT
*IF DEF,MPP
!========================== COMDECK DECOMPDT ====================
! Description:
!
!     This COMDECK contains data initialisation for variables in
!     DECOMPDB.
!
!   History:
!
!   4.4    20/11/98  New comdeck.  A. Van der Wal
!
C
      DATA decomp_db_set / max_decomps * .FALSE. /
C
! ---------------------- End of comdeck DECOMPDT ----------------------
*ENDIF
*/
*/ (3)
*/
*DECLARE COASIS
*D COASIS.117,COASIS.122
*D COASIS.229,COASIS.232
*/
*COMDECK COASISDT
*IF DEF,C99_1A
!========================== COMDECK COASISDT ====================
! Description:
!
!     This COMDECK contains data initialisation for variables in
!     COASIS.
!
!   History:
!
!   4.4    20/11/98  New comdeck.  A. Van der Wal
!
C
*IF DEF,OCEAN
      data gather_pe /0/
      data nulou     /6/         ! verbose file
      data nfield    /1/         ! number of coupling files
*ENDIF
*IF DEF,ATMOS
      data gather_pe /0/
      data nulou     /6/         ! verbose file
      data nfield    /1/         ! number of coupling files
*ENDIF
! ---------------------- End of comdeck COASISDT ----------------------
*ENDIF
*/
*/ (4)
*/
*DECLARE COMOBS
*D AAM1F404.33,AAM1F404.44
*/
*COMDECK COMOBSDT
!========================== COMDECK COMOBSDT ====================
! Description:
!
!     This COMDECK contains data initialisation for variables in
!     COMOBS.
!
!   History:
!
!   4.6    31/08/99  New comdeck.  A. Van der Wal
!
C
      DATA OB_FILE_TYPE/
     + 'Surface                       ',
     + 'Sonde                         ',
     + 'Aircraft                      ',
     + 'Sat120                        ',
     + 'Sat500                        ',
     + 'GLOSS                         ',
     + 'Satwind                       ',
     + 'Scatwind                      ',
     + 'MOPS                          ',
     + 'Test                          '/
! ---------------------- End of comdeck COMOBSDT ----------------------
*/
*/ (5) Removed for "non assimilation"
*/
*/ DECLARE NUMOBS1A
*/ D AAM1F404.58
*/
*/ (6) Add to BLKDATA
*/
*DECLARE BLKDATA
*I GCJ1F404.3
*CALL PARVARS
*CALL DECOMPTP
*CALL DECOMPDB
*CALL COASIS
*CALL ACPARM
*CALL COMOBS
*I GCJ1F404.4
*CALL PARVARDT
*CALL DECOMPDT
*CALL COASISDT
*CALL COMOBSDT
