/*=============================================================================
*  RCS Header:
*   File         [$Source: /home/fr0600/frpb/Projects/GCOM/GCOM_arch/build/extras/sgi_64_mpi_fix/mpi_c_fix.c,v $]
*   Revision     [$Revision: 1.1.1.2 $]     Named [$Name: release#2_9_b5 $]
*   Last checkin [$Date: 2002/08/16 14:40:17 $]
*   Author       [$Author: frpb $]
*/

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <errno.h>
#include <time.h>
/* #include <fortran.h> */
#include <mpi.h>

/*
#define MPI_REAL8 MPI_DOUBLE
#define MPI_INTEGER8 MPI_LONG
*/

void mpi_init_(ierr)
long      *ierr;
{
int       *num_add, num;
char      ***arg_add, **args[1], *arg, nothing;

num_add=&num;
arg=&nothing;
args[0]=&arg;
arg_add=&args[0];

num=0;
*ierr=MPI_Init(num_add, arg_add);

}

void mpi_comm_rank_( comm, rank, ierr )
long      *comm, *rank, *ierr;
{

MPI_Comm  l_comm;
int      *l_rank, the_rank;

l_rank=&the_rank;
 l_comm=MPI_Comm_f2c(*comm);

 *ierr=MPI_Comm_rank ( l_comm, l_rank );

*rank=the_rank;
/*
fprintf(stderr, "MPI_COMM_RANK: Comm = %4d Rank = %4d\n", l_comm, *l_rank); 
*/

}


void mpi_comm_size_( comm, size, ierr )
long      *comm, *size, *ierr;
{

MPI_Comm  l_comm;
int      *l_size, the_size;

l_size=&the_size;
 l_comm=MPI_Comm_f2c(*comm);

*ierr=MPI_Comm_size ( l_comm, l_size );

*size=the_size;

}


void mpi_barrier_(comm, ierr)
long             *comm, *ierr;
{
MPI_Comm         l_comm;

 l_comm=MPI_Comm_f2c(*comm);

*ierr=MPI_Barrier ( l_comm );

}


void mpi_recv_( buf, count, datatype, source, tag, comm, status, ierr )
long             *buf;
long             *count, *source, *tag, *datatype, *comm, status[], *ierr;
{

int              l_count, l_source, l_tag;
MPI_Datatype     l_datatype;
MPI_Comm         l_comm;
MPI_Status       *l_status, local_status;


l_count=*count;
l_source=*source;
l_tag=*tag;
 l_datatype=MPI_Type_f2c(*datatype);
 l_comm=MPI_Comm_f2c(*comm);
l_status=&local_status;

*ierr=MPI_Recv( buf, l_count, l_datatype, l_source, l_tag, l_comm, l_status );

status[0]=local_status.MPI_SOURCE;
status[1]=local_status.MPI_TAG;
status[2]=local_status.MPI_ERROR;
status[3]=0;

/*        int *reserved[2]; */

}




void mpi_send_( buf, count, datatype, dest, tag, comm, ierr )
long             *buf;
long             *count, *dest, *tag, *datatype, *comm, *ierr;
{

int              l_count, l_dest, l_tag;
MPI_Datatype     l_datatype;
MPI_Comm         l_comm;


l_count=*count;
l_dest=*dest;
l_tag=*tag;
 l_datatype=MPI_Type_f2c(*datatype);
 l_comm=MPI_Comm_f2c(*comm);

*ierr=MPI_Send( buf, l_count, l_datatype, l_dest, l_tag, l_comm );

}




void mpi_bsend_( buf, count, datatype, dest, tag, comm, ierr )
long             *buf;
long             *count, *dest, *tag, *datatype, *comm, *ierr;
{

int              l_count, l_dest, l_tag;
MPI_Datatype     l_datatype;
MPI_Comm         l_comm;


l_count=*count;
l_dest=*dest;
l_tag=*tag;
 l_datatype=MPI_Type_f2c(*datatype);
 l_comm=MPI_Comm_f2c(*comm);

*ierr=MPI_Bsend( buf, l_count, l_datatype, l_dest, l_tag, l_comm );

}



void mpi_allreduce_ ( sendbuf, recvbuf, count, datatype, op, comm ,ierr)
long             *sendbuf;
long             *recvbuf;
long             *count, *datatype, *op, *comm, *ierr;
{

int               l_count;
MPI_Datatype      l_datatype;
MPI_Op            l_op;
MPI_Comm          l_comm;

l_count=*count;
 l_datatype=MPI_Type_f2c(*datatype);
 l_op=MPI_Op_f2c(*op);
 l_comm=MPI_Comm_f2c(*comm);

if(l_datatype == MPI_REAL) l_datatype=MPI_REAL8;
if(l_datatype == MPI_DOUBLE_PRECISION) l_datatype=MPI_REAL8;
if(l_datatype == MPI_INTEGER ) l_datatype=MPI_INTEGER8;
if(l_datatype != MPI_INTEGER8 && l_datatype != MPI_REAL8) {
  fprintf(stderr, "Unrecognised *reduction Variable Type %ld\n", l_datatype);
  abort();
}

*ierr=MPI_Allreduce ( sendbuf, recvbuf, l_count, l_datatype, l_op, l_comm );

}



void mpi_bcast_ ( buffer, count, datatype, root, comm, ierr )
long             *buffer;
long             *count, *datatype, *root, *comm, *ierr;
{

int               l_count;
MPI_Datatype      l_datatype;
int               l_root;
MPI_Comm          l_comm;

l_count=*count;
 l_datatype=MPI_Type_f2c(*datatype);
l_root=*root;
 l_comm=MPI_Comm_f2c(*comm);

if(l_datatype == MPI_REAL) l_datatype=MPI_REAL8;
if(l_datatype == MPI_DOUBLE_PRECISION) l_datatype=MPI_REAL8;
if(l_datatype == MPI_INTEGER ) l_datatype=MPI_INTEGER8;
if(l_datatype == MPI_CHARACTER ) l_datatype=MPI_CHARACTER;
if(l_datatype != MPI_INTEGER8 && l_datatype != MPI_REAL8 &&
 l_datatype != MPI_CHARACTER && l_datatype != MPI_BYTE) {
  fprintf(stderr, "Unrecognised *reduction Variable Type %ld\n", l_datatype);
  abort();
}

*ierr=MPI_Bcast ( buffer, l_count, l_datatype, l_root, l_comm );

}



void mpi_finalize_(ierr)
long      *ierr;
{

*ierr=MPI_Finalize();

}



void mpi_abort_( comm, errorcode, ierr )
long             *comm, *errorcode, *ierr;
{
MPI_Comm         l_comm;
int              l_errorcode;

 l_comm=MPI_Comm_f2c(*comm);
l_errorcode=*errorcode;

*ierr=MPI_Abort( l_comm, l_errorcode );

}



void mpi_comm_split_( comm, color, key, comm_out, ierr )
long           *comm, *color, *key, *comm_out, *ierr;
{
MPI_Comm       l_comm;
int            l_color, l_key;
MPI_Comm       *l_comm_out, the_comm_out;

 l_comm=MPI_Comm_f2c(*comm);
l_color=*color+1;
l_key=*key;
l_comm_out=&the_comm_out;

*ierr=MPI_Comm_split ( l_comm, l_color, l_key, l_comm_out );

 *comm_out=(long)MPI_Comm_c2f(the_comm_out);
/*
fprintf(stderr, "MPI_COMM_SPLIT: Color = %d Key = %d ", l_color, l_key); 
fprintf(stderr, "Comm_in = %d Comm_out = %d\n", l_comm, the_comm_out);
*/

}



void mpi_comm_group_( comm, group, ierr )
long           *comm, *group, *ierr;
{
MPI_Comm       l_comm;
MPI_Group      *l_group, the_group;

 l_comm=MPI_Comm_f2c(*comm);
l_group=&the_group;

*ierr=MPI_Comm_group ( l_comm, l_group );

 *group=(long)MPI_Group_c2f(the_group);

}



void mpi_group_translate_ranks_( group_a, n, ranks_a, group_b, ranks_b, ierr)
long           *group_a, *n, ranks_a[], *group_b, ranks_b[], *ierr;
{
MPI_Group      l_group_a;
int            l_n;
MPI_Group      l_group_b;
int            l_ranks_a[*n], l_ranks_b[*n];
int            i;

 l_group_a=MPI_Group_f2c(*group_a);
l_n=*n;
 l_group_b=MPI_Group_f2c(*group_b);

for (i=0; i<l_n; i++) {
  l_ranks_a[i]=ranks_a[i];
/*
  fprintf(stderr, "MPI_GROUP_TRANSLATE_RANK   Pack: Index = %4d Rank in A = %4d\n", i, l_ranks_a[i]);
*/
}

*ierr=MPI_Group_translate_ranks ( l_group_a, l_n, l_ranks_a, l_group_b, l_ranks_b);

for (i=0; i<l_n; i++) {
  ranks_b[i]=l_ranks_b[i];
/*
  fprintf(stderr, "MPI_GROUP_TRANSLATE_RANK Unpack: Index = %4d Rank in B = %4d\n", i, l_ranks_b[i]); 
*/
}

}

void mpi_attr_get_( comm, keyval, attr_value, flag, ierror )
  long *comm, *keyval, *attr_value, *flag, *ierror;
{
  MPI_Comm l_comm = MPI_Comm_f2c(*comm);
  int l_keyval = (int) *keyval;
  int l_flag = (int) *flag;

  /*  *ierror = (long) MPI_Attr_get( MPI_COMM_WORLD, l_keyval, attr_value, &l_flag );*/
  *ierror = (long) MPI_Attr_get( l_comm, l_keyval, attr_value, &l_flag );
  *flag = (long) l_flag;
}


void mpi_buffer_attach_( void *buffer, long *size, long *ierror )
{
  int l_size = (int) *size;
  *ierror = (long) MPI_Buffer_attach( buffer, l_size );
}


void mpi_group_free_( long *group, long *ierror )
{
  MPI_Group l_group = MPI_Group_f2c(*group);
  *ierror = MPI_Group_free( &l_group );
}
