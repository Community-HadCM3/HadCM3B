*/ allow some tolerance in time going backwards before considering there
*/ to have been a day's clock wrap
*/
*DECLARE TIMEFN2A
*I TIMEFN2A.66
      REAL,parameter:: tolerance=1. ! seconds
*D GPB1F401.53
      IF (ELPTIME .LT. LAST_TIME - tolerance) THEN
