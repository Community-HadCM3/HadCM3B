*ID DENS64
*/
*/  Interface to 64-bit version of DENSCOEF subroutine.
*/  This is because it doesn't converge properly at 32-bit accuracy.
*/
*/  This mod needs a compile-override file to go with it, which
*/  specifies "-r8" options on the following decks:
*/      ATG, DENSCOEF, FNPTOZ, FNZTOP, LSQLS2, POTTEM, UNESCO
*/
*/  NB: 1) This relies on the fact that the ONLY entry point to any
*/         of the above routines is via the call from OSETCON to
*/         DENSCOEF.  This is true for the UM vn4.5 as unmodified,
*/         but check any mods for inserted calls to the above routines
*/         (note that some of the above are functions, not subroutines).
*/
*/      2) This interface subroutine does *not* convert integers to 64-bit,
*/         only reals.  Therefore do *not* use "-i8" compilation option,
*/         only "r8".
*/
*/      3) There is a mod supplied for the ocean-only job in the portable
*/         model, called "knusden.mod", which hard-codes the coefficients
*/         instead of calling DENSCOEF.  If this is in use, then this
*/         mod is irrelevant anyway.
*/
*/  Alan Iwi  18/2/02  original version
*/   "    "   31/5/02  removed unused variables (CI,SOI,TOI) to fix FPEs due
*/                     to attempted 64->32bit conversion of uninitialised vars
*/

*DECLARE OSETCON
*D @DYALLOC.4213
      CALL DENS_INTFC64(  ! call via interface routine
*DECLARE DENSCOEF
*/
*/ Denscoef as modified does not access common block --
*/ everything via argument list (EXCEPT: only list the
*/ variables which are actually modified)
*/
*D SF011193.46
     $     NT,IMT,JMT,KM,
     $     C,TO,SO,
     $     sigo,
     $     coeff_T,TempO,
*D @DYALLOC.4431,DENSCOEF.35
      INTEGER NT,IMT,JMT,KM
      REAL
     & C(KM,9)
     &,coeff_T(KM,9)
     &,TO(KM)
     &,SO(KM)
     &,SIGO(KM)
     &,TempO(KM)
*DECK DENSIFC64
      SUBROUTINE DENS_INTFC64 (
*CALL ARGSIZE
     * ZDZZ,XLAT)
      IMPLICIT NONE
*CALL TYPSIZE
*CALL COCSTATE
C      INTEGER NT, IMT, JMT, KM
      REAL ZDZZ(KM+1),XLAT

      REAL*8
     &     C64(KM,9),
     &     coeff_T64(KM,9),
     &     TO64(KM),
     &     SO64(KM),
     &     SIGO64(KM),
     &     TempO64(KM)
      REAL*8
     $     ZDZZ64(KM+1), XLAT64

      ! convert inputs to DENSCOEF
      ZDZZ64=ZDZZ
      XLAT64=XLAT

      CALL DENSCOEF(
     $     NT,IMT,JMT,KM,
     $     C64,TO64,SO64,sigo64,coeff_T64,TempO64,
     $     ZDZZ64,XLAT64)

      ! convert outputs from DENSCOEF (store in common-block)
      ! 64-bit arrays are dynamically sized to KM levels,
      ! but 32-bit arrays are on MAXLEV levels so we have subarray
      C(1:KM,:)       = C64
      coeff_T(1:KM,:) = coeff_T64
      TO(1:KM)        = TO64
      SO(1:KM)        = SO64
      SIGO(1:KM)      = SIGO64
      TempO(1:KM)     = TempO64

      RETURN
      END
