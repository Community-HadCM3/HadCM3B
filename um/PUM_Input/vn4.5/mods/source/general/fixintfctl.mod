*ID FIXINTFCTL
*DC INTFCTL1
*/ fixes a repeated declaration of integer J in coupled model
*/ separate declarations in *IF DEF,ATMOS and *IF DEF,OCEAN
*/ just declare it outside the *IF DEFs instead
*/
*/   Alan Iwi 26/4/03
*/
*D UDG1F305.178
*D GMB1F405.154
*I GMB1F405.146
      INTEGER J ! Loop var (ATMOS) / for setting LBC_UNIT_NO_O (OCN)
