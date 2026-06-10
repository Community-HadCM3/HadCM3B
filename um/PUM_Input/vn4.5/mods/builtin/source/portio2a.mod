*ID PXPORTIO
*/ Modset to fix warning/error in PORTIO where line:
*/ char fname[*char_len+1];
*/ produces the following error on Alpha:
*/cc: Error: portio2a.c, line 325: In the declaration of "fname",
*/"*char_len" is not constant, but occurs in a
*/context that requires a constant expression.
*/
*/ This fix by Paul Selwood
*//--------------
*DECLARE PORTIO2A
*//--------------
*I GBC3C405.4
  /* 5.0  26/07/99  Fix error in declaration of fname in        */
  /*                FILE_OPEN and FILE_CLOSE                    */
  /*                Author: Paul Selwood                        */
*D GBC3C405.6
   char *fname;
*I RK151293.27
   fname = calloc(*char_len + 1, 1);
*I GPB0C401.13
        free (fname);
*I GBC2C405.123
free (fname);
*D GBC3C405.7
char *fname;
*I GBC6C404.514
fname = calloc(*char_len + 1, 1);
*I GPB0C401.22
            free( fname );
*I GRR1C304.21
free( fname );
*D GBC3C405.8
char *fname;
*I PORTIO2A.252
fname = calloc( *command_len + 1, 1);
*I PORTIO2A.258
free( fname );
*D GBC3C405.11
        char *c_env_var_name;
*I GBC3C405.15
        c_env_var_name = calloc(*ev_len + 1, 1);
*I GBC3C405.23
          free( c_env_var_name );
*I GBC3C405.36
free( c_env_var_name );
*/
*/ Mod to make sure the buffer is flushed after each write
*/
*D GBC6C404.39
#define CALL_MESSAGE_PRINT(text) fprintf(stdout, "%s\n", text);        \
 fflush(stdout)
*/
*/ Mod for INTLL (for SUN)
*/
*D GBC2C405.12
*IF DEF,INTLL
typedef long long integer;
*ELSE
typedef long integer;
*ENDIF

