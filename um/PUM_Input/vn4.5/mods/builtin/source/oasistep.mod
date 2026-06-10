*ID PXOASIS
*/
*/ Required * adding to read/write for DecAlpha
*/
*DECLARE OASISTEP
*D OASISTEP.255
              read(tempstring,*) cpl_timestep
*D OASISTEP.392
             write(tempstring,*) (timestep - Zoffset + 1)
*D OASISTEP.569
            read(tempstring,*) cpl_timestep
*D OASISTEP.684
            write(tempstring,*) (timestep - Zoffset + 1)
