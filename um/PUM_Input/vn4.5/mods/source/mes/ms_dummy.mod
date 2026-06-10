*ID MSDUMMY
*/
*/  Dummy routines to remove unresolved externals linking errors
*/  Needed for mod ms991130.f.
*/
*DECK DUMMY2

*IF DEF,A01_3A,OR,DEF,A02_3A
C
*ELSE
      subroutine interp_field()

      write(0,*) 'Error you have called an undefined subroutine ',
     :           'interp_field'
      write(6,*) 'Error you have called an undefined subroutine ',
     :           'interp_field'
      call abort()

      stop
      end

      subroutine coeffs_degrade()

      write(0,*) 'Error you have called an undefined subroutine ',
     :           'coeffs_degrade'
      write(6,*) 'Error you have called an undefined subroutine ',
     :           'coeffs_degrade'
      call abort()

      stop
      end

      subroutine rad_degrade_mask()

      write(0,*) 'Error you have called an undefined subroutine ',
     :           'rad_degrade_mask'
      write(6,*) 'Error you have called an undefined subroutine ',
     :           'rad_degrade_mask'
      call abort()

      stop
      end

*ENDIF

