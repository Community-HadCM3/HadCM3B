*ID PXFLUSH
*/
*/ Script changes to allow new wrapper subroutine to flush
*/
*/*DECLARE exec_xref_base
*/*D UDR3U405.4
*/makebc       DECKS ALL      INTFNFL1,INTFUNT1,IOERR1A,FLUSHFRT
*/
*MASTER +
+DECLARE cdecks
+D UDR2U405.26
*C INTFHIC1,INTFCTL1,INTFUNT1,FLUSHFRT
+MASTER *
