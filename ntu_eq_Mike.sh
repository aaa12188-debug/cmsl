#Batch Job of MDPD
#!/bin/bash

declare -i i
declare -i k
declare -i J
declare -i n

for (( k=1; k<=1; k=k+1 )) #迴圈
do
#filename="box_20x20x80" # 設定模擬的檔案名稱
filename="N10" # 設定模擬的檔案名稱
#homename="/home/cmsl_b/capillary/reservoir/$filename/" # 設定模擬所在的工作目錄路徑
homename="/home/cmsl_b/capillary/capillary/a43/$filename/" # 設定模擬所在的工作目錄路徑
#------------------------------------------------
#使用迴圈範例
# for (( k=6; k<=8; k=k+2 ))
# do
# filename="N${k}"
# homename="/home/cmsl_b/capillary/capillary/a44/$filename/"
#------------------------------------------------

cd "$homename"

rm -f "run.err"
rm -f "$filename"."log"
rm -f "scripts.txt"

chmod 755 make_intel.sh
sh make_intel.sh # 執行 make_intel.sh -> qsub scripts.txt

echo "#!/bin/sh" >> "$homename"scripts.txt
echo "#PBS -N "$filename"" >> "$homename"scripts.txt # 指定 job 名稱 (PBS queue 上顯示)
echo "#PBS -e run.err" >> "$homename"scripts.txt
echo "#PBS -o "$filename".log" >> "$homename"scripts.txt
echo "#PBS -q n2" >> "$homename"scripts.txt
echo "#PBS -l nodes=n2:ppn=4" >> "$homename"scripts.txt # 使用 n2 的任意節點，每節點 4 核
#echo "#PBS -l nodes=node14.yjsheng.edu:ppn=4" >> "$homename"scripts.txt #可指定單一節點
echo "echo `hostname`" >> "$homename"scripts.txt
echo "echo `date`" >> "$homename"scripts.txt
echo "cd "$homename"" >> "$homename"scripts.txt
echo "./intel.exe" >> "$homename"scripts.txt

qsub scripts.txt # 提交該工作給 PBS 排程系統

done

#----------------------------------------------------------
#qstat: 查看目前提交到排程系統 (PBS) 的工作狀態
#qdel jobID: 刪除/取消指定名稱或編號的工作
#sh ntu_eq.sh: 執行名為 ntu_eq.sh 的 shell 腳本
#qstat -n: 查看目前排程中的工作，並顯示分配到哪些節點 (nodes)
#pbsnodes -l: 列出目前可用或有問題的節點狀態
#注意:jobname開頭只能是英文