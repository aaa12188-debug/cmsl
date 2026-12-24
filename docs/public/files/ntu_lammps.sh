#!/bin/bash
# LAMMPS 丟 Job 範本
# 改好【1】～【6】後，在終端機輸入：sh ntu_lammps.sh

# ==================== 使用者設定 ====================

# 【1】放模擬資料夾的位置
base="/home/你的帳號/專案資料夾"

# 【2】要丟哪些資料夾（三選一，不用的前面加 #）
# 資料夾名稱會直接當成 Job 名稱，所以開頭一定要是英文，中間不能有空格
# 一般情況：一次丟一個
names="N10"

# 迴圈一：資料夾名稱有連續編號（N1、N2、N3、N4、N5）
#names=""
#for (( k=1; k<=5; k=k+1 )); do
#    names="$names N${k}"
#done

# 迴圈二：自己列出資料夾名稱，用空格隔開
#names="N10 N25 water_test"

# 【3】丟到哪台子機（二選一）
node="n2"                      # 不指定：由排程系統自動分配
#node="node20.yjsheng.edu"     # 指定：只丟到 node20

# 【4】用幾核心：4 或 8
cores=4

# 【5】LAMMPS 的 input 檔名（每個資料夾裡都要有）
input="in.lammps"

# 【6】用 GPU 還是 CPU 跑（二選一）
# 這行就是真正在執行 LAMMPS 的指令，要跑別的程式就換掉引號裡的內容
# GPU：只能在 .1 用
run="mpirun -np $cores lmp_mpi -sf gpu -pk gpu 1 -in $input"
# CPU：.229 的子機只有 CPU，一定要用這行；功能不支援 GPU 時也用這行
#run="mpirun -np $cores lmp_mpi -in $input"

# ================== 以下通常不用改 ==================

submit_job() {
    cd "$base/$name" || return 1                    # 進到資料夾，找不到就跳過
    rm -f run.err "$name.log" scripts.txt           # 清掉上次的紀錄

    # 把要給排程系統看的設定寫進 scripts.txt
    {
        echo "#!/bin/sh"
        echo "#PBS -N $name"                        # Job 名稱
        echo "#PBS -e run.err"                      # 系統錯誤訊息存到這裡
        echo "#PBS -o $name.log"                    # 程式輸出存到這裡
        echo "#PBS -q n2"                           # 丟到哪個佇列
        echo "#PBS -l nodes=$node:ppn=$cores"       # 用哪台子機、幾核心
        echo 'echo $(hostname)'                     # 記錄在哪台子機跑
        echo 'echo $(date)'                         # 記錄開始時間
        echo "cd $base/$name"
        echo "$run"                                 # 執行 LAMMPS
    } > scripts.txt

    qsub scripts.txt                                # 正式送出 Job
}

for name in $names; do
    submit_job
done
