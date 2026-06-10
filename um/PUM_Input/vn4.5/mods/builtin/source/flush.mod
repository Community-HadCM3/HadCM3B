*ID PXFLUSH
*/
*/ Provides a wrapper routine for the fortran flsuh command
*/ as the arguments differ between platforms.
*/
*DECK FLUSHFRT
*IF DEF,CONTROL
C
CLL -------------------- SUBROUTINE UM_FORT_FLUSH ---------------------
CLL
CLL Purpose: A wrapper script for the flush intrinsic
CLL
CLL  Version  Date      Modification history
CLL  4.5p     24/08/99  Original code.  (A Van der Wal)
CLL -------------------------------------------------------------------

      SUBROUTINE UM_FORT_FLUSH(unit,icode)

      INTEGER unit,icode

*IF DEF,T3E
      CALL flush(unit,icode)
*ELSE
      CALL flush(unit)
      icode=0
*ENDIF

      RETURN
      END
*ENDIF
*/
*/
*/
*DECLARE GENINTF1
*D GDR3F405.732
              call um_fort_flush (190,icode)
*D GDR3F405.755
              call um_fort_flush (191,icode)
*D GDR3F405.792
                call um_fort_flush (190,icode)
*D GDR3F405.803
                call um_fort_flush (191,icode)
