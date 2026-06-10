*ID FIXDECLS
*/
*/  Reorder a couple of comdecks, because some integer variables are
*/  getting used in array declarations before they are themselves
*/  declared.
*/      Alan Iwi 23/4/03
*/
*DECLARE AHTOE
*D AHTOE.53,AHTOE.54
*CALL TYPWVAL
*CALL TYPWVFD

*DECLARE ASSIM
*D ASSIM.82,ASSIM.83
*CALL TYPWVAL
*CALL TYPWVFD
