---
prev:
  text: '1. 基本概念與常用指令'
  link: '/linux/'
next:
  text: '3. 查詢空閒子機（checknode）'
  link: '/linux/checknode'
---

# 2. 丟 Job 與 `.sh` 腳本

平常在實驗室不是直接把計算程式跑在終端機上，而是透過 **`sh XXX.sh`** 這個腳本來自動打包設定、交給排程系統（PBS）派到子機去算。這頁說明它的通用原理、以實驗室最常用的 **LAMMPS** 腳本當範例，並介紹 4 核／8 核與指定節點的觀念。

## `sh XXX.sh` 的通用原理

不管是跑 **LAMMPS**、NAMD 還是 Fortran，大家都會用一個 `.sh`（shell script）文字檔來把重複的步驟自動化。當你在終端機輸入：

```bash
sh ntu_lammps.sh
# 或依你的腳本檔名，例如：
sh ntu_eq.sh
```

系統就會依序幫你完成：

1. 切換到你的模擬資料夾（`cd`）。
2. 清除上一次留下的舊 `run.err`、`.log` 與 `scripts.txt`，避免紀錄混在一起。
3. 產生排程系統看得懂的設定檔 `scripts.txt`（包含 Job 名稱、子機與核心數、要執行的程式）。
4. 最後執行 **`qsub scripts.txt`**，正式把 Job 送去排隊。

> **LAMMPS 是什麼？** LAMMPS 是一套開源且常用的**分子動力學（MD）模擬軟體**，可以用來模擬原子、高分子、流體等系統的動態行為，目前實驗室大部分成員都是使用 LAMMPS 進行計算。

## `.sh` 腳本範例解析（以 `ntu_lammps3.sh` 為例）

以下為實驗室實際使用的 LAMMPS 丟 Job 腳本範例，大概了解每個區塊在做什麼即可：

```bash
#!/bin/bash

declare -i i j n
node=n2
#node=node20.yjsheng.edu   # 想指定單一子機時改用這行
title="n20"
filename="${title}_y"
homename0="/home/gavin/0912"
temp=(1.0 0.9 0.8 0.7 0.6 0.5 0.4 0.3 0.2 0.1)
num=${#temp[@]}

# 依溫度產生對應的資料夾路徑
declare -a homenames
for (( j=0; j<num; j++ )); do
    homenames[j]="$homename0/T=${temp[j]}/"
done

# 清掉舊的輸出檔與 scripts.txt
cd "${homenames[0]}"
rm -f "run.err" "$filename.log" "scripts.txt"

# 產生 PBS 排程設定檔 scripts.txt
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

# 依序接力跑每個溫度（下一個溫度會複製前一個輸出的 system_1.data）
for (( n=0; n<num; n++ )); do
    echo "cd ${homenames[n]}" >> "scripts.txt"

    if [ "$n" -eq 0 ]; then
        echo "echo 'Running simulation for T=1.0'" >> "scripts.txt"
    else
        prev_temp_dir="${homenames[n-1]}"
        echo "cp ${prev_temp_dir}system_1.data system.data" >> "scripts.txt"
    fi

    echo "mpirun -np 4 lmp_mpi -sf gpu -pk gpu 1 -in in.equilibrium" >> "scripts.txt"
done

# 提交工作給 PBS 排程系統
qsub scripts.txt
```

### 各區塊重點整理

| 區塊 | 用途 | 你平常會改什麼 |
| --- | --- | --- |
| **`node=n2`** | 設定要丟到哪個佇列群組或指定子機 | 想指定單一子機時改成 `nodeXX.yjsheng.edu`（詳見下方） |
| **`title` / `filename` / `homename0`** | 設定 Job 顯示名稱與工作資料夾根目錄 | 換成你的模擬名稱與 `/home/...` 路徑 |
| **`temp=(...)` 與 `for` 迴圈** | 一次串聯多組參數（這裡是降溫流程） | 依你的模擬條件增減參數清單 |
| **`rm -f ...`** | 先清掉舊的 `run.err`、`.log` 與 `scripts.txt` | 通常不用動 |
| **`#PBS -N` / `-e` / `-o` / `-q` / `-l`** | 設定 Job 名稱、錯誤檔、輸出 log、佇列與核心數 | 確認 Job 名稱與 `ppn` 核心數 |
| **`cp ... system.data`** | 把前一階段的結果複製到下一階段當初始結構 | 若不需要接力計算可視情況拿掉 |
| **`mpirun -np 4 lmp_mpi ...`** | 實際執行 LAMMPS（`-sf gpu -pk gpu 1` 為啟用 GPU） | `-np` 數字要與 `ppn` 一致；`-in` 後面換成你的 input 檔 |
| **`qsub scripts.txt`** | 正式把工作送進排程系統 | 不用改，有這行才會真的開始排隊 |

::: warning 注意：Job 名稱開頭只能是英文！
`#PBS -N` 後面設定的 `jobname` **開頭必須是英文字母**（例如 `n20_y`、`eq34u`），不能用數字開頭，否則排程系統可能會退件或報錯。
:::

## 4 核還是 8 核？怎麼選擇？

兩台主機對應的子機配置不同：

- **`.229`（CPU）**：每台子機只能丟 **4 核**（`ppn=4`）。
- **`.1`（GPU）**：每台子機可以丟 **4 核**（`ppn=4`）或 **8 核**（`ppn=8`）。

::: tip 觀念提醒：核心數不是越多越好！
有時候把工作**拆成兩個 4 核同時跑**，整體完成的時間反而比單一 8 核更短；但也有些較大的模擬系統用 8 核表現更好。實際效能取決於系統大小、軟體與平行化設定，沒有標準答案，建議自行實測或向學長姐詢問經驗。
:::

（記得腳本裡 `mpirun -np X` 的數字也要跟著 `ppn=X` 同步調整。）

## ⭐ 重要：怎麼指定節點（子機）？什麼時候該指定？

在腳本中調整 `node=`（或直接改 `#PBS -l` 這一行）：

```bash
# 交給排程系統從 n2 群組中自動分配（不鎖定特定子機）
node=n2
# 或：
#PBS -l nodes=n2:ppn=4

# 指定單一子機（例如 node20）
node=node20.yjsheng.edu
# 或：
#PBS -l nodes=node20.yjsheng.edu:ppn=4
```

### 什麼時候應該指定子機？

1. **避免一次卡住一堆 node（非常重要！）**
   機房資源是大家共用的，如果要丟很多個工作，**不要一次把好幾台子機都佔滿**。可以將後續的工作指定到同一台子機，讓它們**排在自己前面的 Job 後面**依序執行，把其他空位留給實驗室其他人。
2. **避開明顯異常的子機**
   如果發現某台子機壞掉、工作丟上去一直跑不動，可以先指定其他正常的子機來避開它，同時記得通知實驗室負責維護的同學去重開機或檢查。

不確定目前哪台子機有空位？請看下一篇的 [`checknode` 教學](./checknode)。

## 丟完 Job 後的常用檢查與取消指令

```bash
# 查看目前提交到排程系統（PBS）的工作狀態
qstat

# 查看排程中的工作，並顯示被分配到哪些子機（nodes）
qstat -n

# 列出目前異常（down）的子機狀態（想看可用空位請用 checknode）
pbsnodes -l

# 刪除／取消單一指定的 Job（換成你的編號）
qdel <jobID>

# 一次連續刪除一段區間的 Job（刪除前先用 qstat 確認編號範圍）
seq 29453 29487 | xargs qdel
```
