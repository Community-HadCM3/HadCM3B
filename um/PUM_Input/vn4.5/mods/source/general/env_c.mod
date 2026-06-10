*ID ENVCMOD
*/
*/ C mod to copy all of processor 0's environment variables
*/ to all other processors. Also separate Fortran mod needed.
*/
*DECLARE PORTIO2A
*I PORTIO2A.279

extern char **environ;

void get_env_var_(char *envvar, integer *lenin, integer *lenout,
                  integer *icode)
{
   int ierr, plen,i;
   static char **ep;
   static char *p;
   static int first=0;

   if (first == 0)
   {
      ep = environ;
      first = 1;
   }

   if (*ep == NULL)
   {
      *icode = -1;
      return;
   }

   p = *ep;
   plen = strlen(p);
   *lenout = plen;
   ep++;

   if (plen+1 > *lenin)
   {
      fprintf(stderr,"*** Environment variable %s is %d characters \
long, max length is %d characters. Variable not copied to other \
processes.\n",
      p,plen+1,(int) *lenin);
      *icode = plen+1;
   }
   else
   {
      strncpy(envvar,p,plen);
      for (i=plen; i<(int) *lenin; i++)
      {
         envvar[i] = ' ';
      }
      *icode = 0;
   }
}

void put_env_var_(char *envvar, integer *len, integer *icode)
{
   char *newvar;
   int ilen;

   ilen=*len;
   newvar = malloc(ilen+1);

   strncpy(newvar,envvar,ilen);
   newvar[ilen] = '\0';
   *icode = putenv(newvar);
}

