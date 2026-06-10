*ID OCNSTPPRT
*/
*/ Print a line at start of each ocean timestep.
*/ Then flush the output buffer.
*/
*DECLARE OCNSTEP1
*I GSS1F304.87
      Write (6,*) 'OCEAN TIMESTEP: ',STEPim(o_im)
      Write (6,'(''Model time: '',i5,5i3)')
     $             I_YEAR,I_MONTH,I_DAY,I_HOUR,I_MINUTE,I_SECOND
      CALL FLUSH(6)
