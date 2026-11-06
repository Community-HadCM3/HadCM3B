# Installing the Portable Unified Models version 4.5 (HadCM3 and it’s family of codes)

## Introduction

The UK Met Office released the source code for HadCM3 (described in the papers by Pope et al () and Gordon et al ()) in about 1999. The code requires fortran to compile it, requires a particular version of the korn shell to run the scripts, and uses a line-editor called nupdate (originally developed by Cray) to maintain the code. It also requires a perl script to run on HPC queue systems.

The install was quite complicated but clearly explained. It was only supported for systems which were accessible to the Met Office (about 7 different machine/compiler combinations).

More than two decades on, none of the original systems exist. Similarly, the korn shell is becoming rare on HPC machines, Fortran compilers are also no longer guaranteed to be installed, and the Cray nupdate code is very difficult to compile (especially on Arm based machines).

Hence, we have updated the install process to try and make it work on modern machines. Like the UK Met Office, we have currently only done this for machines that we can access. When the code gets installed on more machines, we hope to build a bigger repository of supported machines.

The overall structure of the UM is quite complicated and we strongly recommend that you get some experience in running the model before installing it. We at Bristol would be happy to host you (maybe …..).

## Initial Stage

We recommend the first stage should be to learn how to compile fortran code, C code, run parallel code, and to submit to the queuing system on the HPC system of your choice. It is best to do this with just a simple code.

## Downloading the code

The code is available on github (xxx). We strongly recommend that you locate the code in `$HOME/UM_HOME` (in theory, it should work in other folders but a lot of the testing has been done with `UM_HOME` and we do not guarantee it will work for other locations). If space is limited in `$HOME`, you can always use a sym link so that the actual location is located elsewhere.

The ancillary files (used to define the boundary conditions) and dump files (used for initialising the atmosphere and ocean) are stored on zenodo. (to be continued).

## Building gcom

gcom is a library of fortran and C code that is used to control the parallelisation of the UM code. It allows the main science code to be “separated” from parallelisation.

We have two versions of the code because our experience is that the performance of the model is sensitive to the code version and on different hardware, you get different performance. It is worth compiling both versions and see how fast the model runs.

Unfortunately, gcom is also one of the more tricky aspects of the build.

### gcom2.9b5

gcom2.9b5 is available in the folder `UM_HOME/um/gcom2.9b5`. To build the library,

1. `cd UM_HOME/um/gcom2.9b5/build/make_inc`
2. You need to create a file called `user_inc.mk`. Examples of this file are in this folder and called:
   - `user_inc.mk_buff_intel` – an example using the latest intel compiler (ifx)
   - `user_inc.mk_buff_gnu` – an example using the gnu fortran compiler (gfortran)
   - `user_inc.mk_nobuff_pgi` – an OLD example using the Portland fortran compiler.

   Select the version that most closely matches your machine. If one of these does not work, we recommend creating a new version called e.g. `user_inc.mk_buff_xxx` where xxx is a short descriptor indicating the software used.

   Tip: `user_inc.mk_buff_intel` and `user_inc.mk_buff_gnu` use `gcc -E` as the preprocessor, which needs gfortran to be installed, even if you compile with ifx.
3. Now edit this file and change the following lines to what you need. Find the line:

   ```
   # Add your platform here...
   ```

   And modify CPP, CPPFLAGS, FORT, FFLAGS, CC and CFLAGS to those for your machine.

   NOTE: the FFLAGS line allows for the possibility of using optimisation (e.g. in the file `user_inc.mk_buff_intel`, `FFLAGS=-i8 -r8 -O3`). Our experience is that this optimisation can have a big impact on performance. On some machines, -O3, simply fails. On other machines, it slows down the model!!!. Hence we would recommend compiling this with several different options and testing the model run-time performance.
4. Now create a symlink: `ln -sf user_inc.mk_buff_xxx user_inc.mk` (-f because the distribution already links `user_inc.mk` to `user_inc.mk_buff_intel`)
5. Now cd to the folder above (`cd ..`) and then type `make`
6. Finally, go into the library folder (`cd ../lib`) and type:

   ```
   ln -s libgcom_mpi_buffered_O3.a libgcom.a
   ```
7. The build of gcom2.9b5 is now complete

### gcom3.8

This is a very similar procedure to the other gcom:

1. `cd UM_HOME/um/gcom3.8/make_inc`
2. You need to create a file called `user_inc.mk`. Examples of this file are in this folder and called:
   - `user_inc.mk_ifx` – an example using the latest intel compiler (ifx). Also included are permutations which have -O3 and debug options.
   - `user_inc.mk_gfortran` – an example using the gnu fortran compiler (gfortran)
   - `user_inc.mk_ftn` – an example using the cray ftn compiler.
   - `user_inc.mk.hpcx` – an OLD example for a previous UK national HPC machine

   Select the version that most closely matches your machine. If one of these does not work, we recommend creating a new version called e.g. `user_inc.mk_xxx` where xxx is a short descriptor indicating the software used.
3. Now edit this file and change the following lines to what you need. Find the line:

   ```
   # Add your platform here...
   ```

   And modify CPP, CPPFLAGS, FORT, FFLAGS, CC and CFLAGS to those for your machine.

   NOTE: the FFLAGS line allows for the possibility of using optimisation (e.g. in the file `user_inc.mk_ifx_O3`, `FFLAGS=-fc=ifx -fp-model source -O3`). Our experience is that this optimisation can have a big impact on performance. On some machines, -O3, simply fails. On other machines, it slows down the model!!!. Hence we would recommend compiling this with several different options and testing the model run-time performance.
4. Now create a symlink: `ln -s user_inc.mk_xxx user_inc.mk`
5. Now cd to the folder above (`cd ..`) and then type `make`
6. Finally, go into the library folder (`cd lib`) and type:

   ```
   ln -sf libgcom_buffered_mpi.a libgcom.a
   ```

   (use the name of the library you built, e.g. `libgcom_buffered_mpi_O3.a` with `user_inc.mk_ifx_O3`)
7. The build of gcom3.8 is now complete

### Korn Shell (pdksh-5.2.14)

If your machine does not have the korn shell, you will need to build a version. This is distributed in: `UM_HOME/um/pdksh-5.2.14`

Go into this folder and type:

```
./configure
make
```

This should produce a working ksh executable. Change folders to `UM_HOME/um/bin`, then type:

```
ln -s ../pdksh-5.2.14/ksh ksh
```

(alternatively, you can copy or move `pdksh-5.2.14/ksh` to `UM_HOME/um/bin`)

If the system already has ksh, check its location (normally `/usr/bin/ksh` or `/bin/ksh`).

### UM_HOME/um/bin/qsub-um

The original scripts for the UM expected to use the old Cray scheduler. To adapt this for other machines, it was decided that the simplest method was to create a “convertor” which converts the old scheduler commands into the newer form. This is currently done by a perl script called `qsub-um` which is invoked at the time of submission.

This conversion script also needs to know about the maximum memory available on a node, and the number of cores on a node. These are machine specific.

In the distribution, we have examples of the `qsub-um` script for several machines.

1. `qsub-um.bp1` – Bristol bluepebble machine, using slurm scheduler
2. `qsub-um.bc5` – Bristol bluecrystal5 machine, using slurm scheduler
3. `qsub-um.is3` – GW4 Isambard machine, using the slurm scheduler
4. `qsub-um.pbs` – Quest HPC machine using the pbs scheduler. This is an old, out-of-date version.
5. `qsub-um.SGE` - Silicon graphics scheduler. This is an old, out-of-date version.

If any of these version work for your machine, you can simply create a symlink:

```
cd UM_HOME/um/bin
ln -s qsub_examples/qsub-um.bp1 qsub-um
```

If you need to create a new version, we recommend creating a new version in `qsub_examples`, and then sym linking to `qsub-um`.

## UM_HOME/um/bristol_mods/local_mods

Most of the mods files can be generic and are independent of the computer that you are using. However, there are a few files that do need to change. These files are stored in the folder: `UM_HOME/um/bristol_mods/local_mods`. Examples of the required files are located in: `UM_HOME/um/bristol_mods/local_examples`

There are three sets of these changes:

1. `UM_HOME/um/bristol_mods/local_mods/mods`: These are potentials changes to the source code of the model. Currently there are none.
2. `UM_HOME/um/bristol_mods/local_mods/overrides`: The code is split into a large number of sectors (groups of a few subroutines). Most of these routines will be compiled using maximum optimisation but occasionally max optimisation will lead to problems. Hence there is an option to change the optimisation for specific sectors. Currently, this is not needed but needs to be present. Hence you need to:

   ```
   cd UM_HOME/um/bristol_mods/local_mods/overrides
   ln -s ../../local_examples/overrides/overrides_compiler_xxx compiler
   ```
3. `UM_HOME/um/bristol_mods/local_mods/scr`: These are changes to the scripts. The installation process (see later) automatically produces one file (`merged_scr02`). However, there is a second file which controls the initialisation of the executable (on parallel systems). Examples exist in `UM_HOME/um/bristol_mods/local_examples/scr`.
   - `mpirun-bp1`: for use on bluepebble
   - `mpirun-bc5`: for use on bluecrystal5
   - `mpirun-is3`: for use on Isambard

   If one of these are OK for your machine, you can simply type:

   ```
   cd UM_HOME/um/bristol_mods/local_mods/scr
   ln -s ../../local_examples/scr/mpirun-xxx mpirun-mod
   ```

   If none of these work, we recommend creating another version in `local_examples` and then creating a symlink as above.

## Building the code

Now that these basics have been completed, we can compile the main model code and scripts. There are four steps. These are all performed from the Install folder, so the first step is to `cd UM_HOME/um/vn4.5/scripts/Install` Then the next steps are:

1. create a new entry in `mach_defaults`. Options 1 to 7 are old versions which are not up-to-date. Option 8 allows the user to input everything from the command line. This is tedious so we would not recommend it. Options a to d are up-to-date examples. The variables should be self-explanatory. You can compare the different options to figure out whay needs to be changed.
2. One this has been updated, type:

   `./create_version` : this creates the install script etc, with the appropriate paths

   `./unpackmodel` : this creates the scripts needs to build the model (`unpackmodel` needs the current directory in your `PATH`; if it is not, type `export PATH=$PATH:.` first)
3. Now make sure that you do:

   ```
   . $HOME/UM_HOME/setvars
   ```

   This is very important to remember to do this!
4. Now type:

   `./configure_execs` : this will build the scripts that control the running of the UM. Output of the build process will be in `UM_HOME/um/vn4.5/build_execs_DDMMYY_HHMM`.

   `./configure_all_sects`: this builds the source code (output in `UM_HOME/um/vn4.5/build_sects_DDMMYY_HHMM`).

## clustersubmit

The model is now built and the final task is to modify the `clustersubmit` command. `clustersubmit` is used to submit a job to the queuing system. It copies the files in `umui_jobs/expt_name` to a unique job reference in `umui_runs` and makes a number of changes to the scripts to ensure that the scripts and paths are appropriate.

`clustersubmit` is stored in: `UM_HOME/um/bin`. It’s use is documented at: xxxxx

To modify, you need to create a new set of parameters, before the “`die "Unknown host"`” line in the case loop. You will need to create a unique three or 4 letter code name for your hpc machine. The `clustersubmit` script (at the start of the case loop mentioned above) explains what each of the variables stand for.
