#kacor#!/bin/bash
#Batch Job of DPD
#2009/04/09 by fluorine

declare -i i
declare -i j
declare -i k
declare -i n
                                                              
for (( k=1; k<=1; k=k+2 ))
do

node=n2
#node=node20.yjsheng.edu

title="n10"
filename="${title}_y"

homename0="/home/ben/oil/bi/mono/${title}/young/"
temp=(1.0 0.9 )
num=${#temp[@]}

n=1
for (( j=1; j<=${num}; j=j+1 ))
do
    for (( i=1; i<=1; i=i+1 ))
    do
    
    eval homename${n}="$homename0/T=${temp[${j}-1]}/"
    n=n+1
    ${temp[${j}-1]}
    done
done
num=${n}-1
                                       
cd "$homename1"

rm -f "run.err"
rm -f "$filename"."log"
rm -f "scripts.txt"

echo "#!/bin/sh" >> "$homename1"scripts.txt
echo "#PBS -N "$filename"" >> "$homename1"scripts.txt
echo "#PBS -e run.err" >> "$homename1"scripts.txt
echo "#PBS -o "$filename".log" >> "$homename1"scripts.txt
echo "#PBS -q n2" >> "$homename1"scripts.txt
echo "#PBS -l nodes=$node:ppn=4" >> "$homename1"scripts.txt
echo "echo `hostname`" >> "$homename1"scripts.txt
echo "echo `date`" >> "$homename1"scripts.txt

for (( n=1; n<=${num}; n=n+1 ))
do

    tempname1="homename${n}"
    tempname2="homename$((n+1))"
    
    echo "cd "${!tempname1}"" >> "$homename1"scripts.txt
    echo "mpirun -np 4 lmp_mpi -sf gpu -pk gpu 1 -in in.young" >> "$homename1"scripts.txt
    
    if [ "${n}" -lt "${num}" ] 
    then
    
    echo "cp -r system_1.data ${!tempname2}/system.data" >> "$homename1"scripts.txt
    
    fi

done

qsub scripts.txt

done

#echo "cp -r system_10.data $homename3/system.data" >> "$homename2"scripts.txt