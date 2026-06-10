*IDENT VARYGAS
*/ currently we are allowed only 50 turning points for CO2,
*/ we are changing this to allow up to 200
*DECLARE CSENARIO
*D ADB1F405.1010
      PARAMETER ( NWMGHG = 9, NSULPAT = 2, LENSCEN = 4000,
*/
*/ check CO2
*DECLARE RAD_CTL1
*I RAD_CTL1.109
      CHARACTER*22 FILENAMEG
      LOGICAL LEXIST
*I AWI1F403.206
      if (mype.eq.0) then
         WRITE(6,'(a,i7,5(1x,i3),3(1x,e16.8))') 'RAD1 co2 etc',
     &        i_year,i_month,i_day,i_hour,i_minute,i_second,
     &        CO2_MMR,n2oMMR,ch4mmr
         filenameg=expt_id//job_id//'a#tracegases.dat'
         inquire(file=trim(filenameg),exist=lexist)
         if (lexist) then
            write(6,'(a)')' Opening file to append gas data '
     &                    //trim(filenameg)
         else
            write(6,'(a)')' Opening new file to write gas data '
     &                    //trim(filenameg)
         end if
         open(unit=18,file=filenameg,form='formatted',
     :        status='unknown',position='APPEND')
         WRITE(18,'(a,i7,5(1x,i3),3(1x,e16.8))') 'RAD1 co2 etc',
     &        i_year,i_month,i_day,i_hour,i_minute,i_second,
     &        CO2_MMR,n2oMMR,ch4mmr
         close(unit=18)
      end if
