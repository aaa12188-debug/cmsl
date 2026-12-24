#!/bin/bash
# LAMMPS 丟 Job 範本
# 改好下面的設定後，在終端機輸入：sh ntu_lammps.sh

# 【1】放模擬資料夾的位置
base="/home/你的帳號/專案資料夾"

# 【2】丟到哪台子機（二選一，不用的那行前面加 #）
node="n2"                      # 不指定：由排程系統自動分配
#node="node20.yjsheng.edu"     # 指定：只丟到 node20

# 【3】用幾核心：4 或 8
cores=4

# 【4】執行 LAMMPS 的指令（二選一，不用的那行前面加 #）
# 用 GPU 跑（.1）
run="mpirun -np $cores lmp_mpi -sf gpu -pk gpu 1 -in in.lammps"
# 只用 CPU 跑（.229，或是你用的功能不支援 GPU）
#run="mpirun -np $cores lmp_mpi -in in.lammps"

# 【5】丟一個 Job 的固定流程（通常不用改）
submit_job() {
    name="$1"                      # 資料夾名稱，同時也是 Job 名稱
    cd "$base/$name" || return 1   # 進到資料夾，找不到就跳過
    rm -f run.err "$name.log" scripts.txt

    {
        echo "#!/bin/sh"
        echo "#PBS -N $name"
        echo "#PBS -e run.err"
        echo "#PBS -o $name.log"
        echo "#PBS -q n2"
        echo "#PBS -l nodes=$node:ppn=$cores"
        echo 'echo $(hostname)'
        echo 'echo $(date)'
        echo "cd $base/$name"
        echo "$run"
    } > scripts.txt

    qsub scripts.txt
}

# 【6】丟 Job（三選一）

# 一般情況：一次丟一個
submit_job "N10"

# ---------- 要一次丟很多個時，才用下面的迴圈 ----------
# 使用時：把上面的 submit_job "N10" 前面加 #，再把要用的迴圈的 # 拿掉

# 迴圈一：資料夾名稱有連續編號（N1、N2、N3、N4、N5）
#for (( k=1; k<=5; k=k+1 )); do
#    submit_job "N${k}"
#done

# 迴圈二：自己列出資料夾名稱
#for name in N10 N25 water_test; do
#    submit_job "$name"
#done
