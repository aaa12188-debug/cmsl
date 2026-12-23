#!/bin/bash
# Batch Job of DPD
# 2009/04/09 by fluorine

# Declare integer variables
declare -i i j n
# Constants
node=n2
title="n20"
filename="${title}_y"
homename0="/home/gavin/0912"
temp=(1.0 0.9 0.8 0.7 0.6 0.5 0.4 0.3 0.2 0.1)
num=${#temp[@]}

# Generate directories based on temperature values
declare -a homenames
for (( j=0; j<num; j++ )); do
    homenames[j]="$homename0/T=${temp[j]}/"
done

# Remove old files and create the script
cd "${homenames[0]}"
rm -f "run.err" "$filename.log" "scripts.txt"

# Create the PBS script
{
    echo "#!/bin/sh"
    echo "#PBS -N $filename"
    echo "#PBS -e run.err"
    echo "#PBS -o $filename.log"
    echo "#PBS -q n2"
    echo "#PBS -l nodes=$node:ppn=4"
    echo "echo \$(hostname)"
    echo "echo \$(date)"
} > "scripts.txt"

# Add commands to the script for each temperature
for (( n=0; n<num; n++ )); do
    echo "cd ${homenames[n]}" >> "scripts.txt"
    
    # Handle copying of system_1.data
    if [ "$n" -eq 0 ]; then
        # For T=1.0, no action needed, it generates system_1.data
        echo "echo 'Running simulation for T=1.0'" >> "scripts.txt"
    else
        # For T=0.9 and below, copy from the previous temp's system_1.data
        prev_temp_dir="${homenames[n-1]}"
        echo "cp ${prev_temp_dir}system_1.data system.data" >> "scripts.txt"  # Copy from previous temperature
    fi
    
    echo "mpirun -np 4 lmp_mpi -sf gpu -pk gpu 1 -in in.equilibrium" >> "scripts.txt"
done

# Submit the job
qsub scripts.txt
