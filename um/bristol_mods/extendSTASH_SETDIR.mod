*/
*/   this modification is to extend the 55 char limit
*/   on the STASH_SET DIR (several declarations and
*/  calls) to 80.
*/
*ID EXTND
*DECLARE INACTR1
*D GSS1F400.960
      CHARACTER*80 DIR
*D GBCVF405.127
      CALL FORT_GET_ENV('STASETS_DIR',11,DIR,80,err)
*D GNF0F401.5
      CALL FORT_GET_ENV('STASETS_DIR',11,DIR,80,err)
*D INACTR1.237
      DO J=1,80
*DECLARE VERSION
*D GSS1F400.1166
      CHARACTER*80 STASH_SET
