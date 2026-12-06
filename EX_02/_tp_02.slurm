#!/bin/bash   ### shell 
#PBS -V
#PBS -j eo
#PBS -l walltime=00:40:00
#PBS -l select=1:ncpus=12
#PBS -N OMP_TP2

cd $PBS_O_WORKDIR

. /usr/share/modules/init/bash 

module load intel-fc/16.0.0

module list

ulimit -s unlimited

# Choix du OMP_SCHEDULE
#export OMP_SCHEDULE="DYNAMIC,16"
export OMP_SCHEDULE="STATIC,120"

echo "OMP_SCHEDULE=" ${OMP_SCHEDULE} >> out_$PBS_JOBID 2>&1

# Execution parallele avec 1 thread
echo "# Execution parallele avec 1 thread"
export OMP_NUM_THREADS=1
./prod_mat_omp.exe >> out_$PBS_JOBID 2>&1

# Execution parallele avec 2 threads
echo "# Execution parallele avec 2 threads"
export OMP_NUM_THREADS=2
./prod_mat_omp.exe >> out_$PBS_JOBID 2>&1

# Execution parallele avec 4 threads
echo "# Execution parallele avec 4 threads"
export OMP_NUM_THREADS=4
./prod_mat_omp.exe >> out_$PBS_JOBID 2>&1

# Execution parallele avec 6 threads
echo "# Execution parallele avec 6 threads"
export OMP_NUM_THREADS=6
./prod_mat_omp.exe >> out_$PBS_JOBID 2>&1

# Execution parallele avec 8 threads
echo "# Execution parallele avec 8 threads"
export OMP_NUM_THREADS=8
./prod_mat_omp.exe >> out_$PBS_JOBID 2>&1

