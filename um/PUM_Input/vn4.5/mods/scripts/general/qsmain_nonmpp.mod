*ID NONMPP
*/
*/ If you build both mpp and non-mpp versions of the UM code and want to run
*/ non-mpp version, it won't work correctly as qsmain is prebuild with MPP
*/ defined. This mod rebuilds non-mpp version of qsmain.
*/
*UNDEF MPP
*DECLARE qsmain
*I qsmain.228
#
