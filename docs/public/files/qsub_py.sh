#!/bin/bash
# =====================================================================
#  把 Python 丟到子機上跑(不要直接在主機上跑)
#  改好設定後，在終端機輸入：sh qsub_py.sh
# ==================== 【要改的地方】 ==================================

JOB_NAME="my_job"                      # 工作名稱: 英文開頭, 不要空格, 15 字以內
PY_DIR="/home/你的帳號/分析資料夾"     # Python 檔所在的資料夾
PY_FILE="test.py"                      # 要跑的 Python 檔名
PY_ARGS=""                             # Python 後面要接的參數, 沒有就留空 ""
NCPU=1                                 # 要幾核, 一般 Python 用 1 就好

# ==================== 下面通常不用改 ==================================

PYTHON="$HOME/Python-3.9.7/bin/python3"    # 自己帳號裡的 python3
QUEUE=n2

# 切到 Python 檔所在的資料夾
cd "$PY_DIR" || exit 1

if [ ! -f "$PY_FILE" ]; then
    echo "找不到 $PY_FILE ,請檢查 PY_FILE 有沒有打對 (目前資料夾: $PY_DIR)"
    exit 1
fi

# 子機沒有螢幕, 圖片要在 Python 裡用 plt.savefig("圖片名稱.png") 存檔
qsub <<EOT
#!/bin/bash
#PBS -N $JOB_NAME
#PBS -S /bin/bash
#PBS -q $QUEUE
#PBS -l nodes=1:ppn=$NCPU:n2
#PBS -j oe
#PBS -o $PY_DIR/$JOB_NAME.log
cd "$PY_DIR"
export OMP_NUM_THREADS=$NCPU
export MPLBACKEND=Agg
echo "node: \$(hostname)   start: \$(date)"
$PYTHON -u $PY_FILE $PY_ARGS
echo "exit code: \$?   end: \$(date)"
EOT
