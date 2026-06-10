*IDENT MS405C
*/
*/Purpose :
*/ C Mods required with UM 4.5 for the UK Mesoscale Model
*/
*/History :
*/ 09/04/99 : Upgrade 4.4 gloper.f to 4.5. D Robinson.
*/ 30/04/99 : Add LONGOUTC mods. D Robinson.
*/
*/Contents :
*/ LONGOUTC   Mods to reduce amount of output produced by UM.
*/
*/ ---------------------------------------------------------------------
*/ ---------------------------------------------------------------------
*/
*ID LONGOUTC
*/ Provide work-around for reducing amount of output produced by UM.
*/ This C mod requires a companion Fortran modset: longoutputf.
*/ The mod is valid against vn4.4 or vn4.5.
*/ R Rawlins 2 March 1999
*/
*DC PORTIO2A
*B PORTIO2A.16
/* Initialise 'printstatus' control variable from its Fortran */
/* equivalent. */
#define PRINTSTATUS_MIN    1
#define PRINTSTATUS_NORMAL 2
#define PRINTSTATUS_OPER   3
#define PRINTSTATUS_DIAG   4
int printstatus = 0;
void
*IF DEF,C_LOW
set_printstatus
*ELSEIF DEF,C_LOW_U
set_printstatus_
*ELSE
SET_PRINTSTATUS
*ENDIF
(printstatus_f)
int *printstatus_f;  /* IN: fortran equivalent */
{
printstatus = *printstatus_f;
}

*B GBC6C404.177
      if (printstatus >= PRINTSTATUS_NORMAL) {
*I GBC6C404.180
      }      /* test on printstatus */
*B GBC6C404.181
      if (printstatus >= PRINTSTATUS_NORMAL) {
*I GBC6C404.184
      }      /* test on printstatus */
*B GBC6C404.547
      if (printstatus >= PRINTSTATUS_NORMAL) {
*I GBC6C404.549
      }      /* test on printstatus */
*/
*/ ---------------------------------------------------------------------
