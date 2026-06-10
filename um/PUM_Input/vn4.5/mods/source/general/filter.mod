*ID PUM_FILTER
*/
*/
*/
*/ The UM ocean row calculations will normally loop over all rows including
*/ the northern halo of each PE, if filtering is enabled.  There is a comment
*/ in the code which says that that is because it is required by the T3E
*/ filtering routine (which distributes the work of filtering).
*/
*/ The problem is that that seems to break the non-T3E routine, if the
*/ northern filtering region extends beyond the northernmost processor: for
*/ some strange reason the process of filtering the halo row (which does not
*/ contain valid velocities) causes the velocities in the adjacent (non-halo)
*/ row to be corrupted.
*/
*/ If not on the T3E, none of the row calculations seem to require looping
*/ over the halo rows (and in particular the non-T3E filtering routine just
*/ has each processor filtering the rows it's responsible for).  So this mod
*/ suppresses looping over halo rows if not on the T3E.
*/
*/ This mod has been tested in short integrations and doesn't affect
*/ model bit-reproducibility where the the fourier filtering region
*/ is confined to the north-most processor.
*/
*/  Alan Iwi
*/  24 April 2002
*/
*/
*DECLARE ROWCALC
*/-----------------
*B ORH0F404.47
*IF DEF,T3E
*/-----------------
*I ORH0F404.57
*ELSE
      J_LOOP_FROM = J_2
      J_LOOP_TO = J_JMTM1
*ENDIF
*/-----------------
