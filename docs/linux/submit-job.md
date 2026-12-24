---
prev:
  text: '1. 基本概念與操作介面'
  link: '/linux/'
next:
  text: '3. 查詢空閒子機（checknode）'
  link: '/linux/checknode'
---

# 2. 丟 Job 與 `.sh` 腳本

在實驗室不會直接在終端機上跑計算程式，而是用一個 `.sh` 腳本，把工作交給排程系統（PBS）派到子機去算。這頁先說明腳本裡有哪些東西，最後再給完整範本。

## `sh XXX.sh` 在做什麼？

`.sh`（shell script）是一個文字檔，裡面寫好一連串指令。不管是跑 LAMMPS、NAMD 還是 Fortran 程式，都是用同樣的方式丟 Job：

```bash
sh ntu_lammps.sh
```

執行後，腳本會依序：

1. 用 `cd` 進到你的模擬資料夾。
2. 清掉上一次留下的 `run.err`、`.log` 與 `scripts.txt`。
3. 產生排程系統看得懂的設定檔 `scripts.txt`（Job 名稱、用哪台子機、幾核心、要執行什麼程式）。
4. 執行 `qsub scripts.txt`，正式把 Job 送去排隊。

## 腳本裡有哪些東西

以下以 LAMMPS 的腳本為例。還不知道 LAMMPS 是什麼的話，可以先看 [LAMMPS 是什麼？](/lammps/)。

### 【1】資料夾位置 {#part-1}

```bash
base="/home/你的帳號/專案資料夾"
```

每個模擬都放在自己的資料夾裡，`base` 是這些資料夾的上一層。例如：

```text
/home/你的帳號/專案資料夾/      ← base
├── N10/                       ← 一個資料夾就是一個模擬
│   ├── in.lammps              ← LAMMPS 的 input 檔
│   └── system.data            ← 起始結構
└── N25/
    ├── in.lammps
    └── system.data
```

`in.lammps` 裡面要寫什麼，請看 [in.lammps 裡面有什麼](/lammps/input)。

### 【2】指定子機（node） {#part-2}

```bash
node="n2"                      # 不指定：由排程系統自動分配
node="node20.yjsheng.edu"      # 指定：只丟到 node20
```

平常用 `n2` 讓系統自動分配就好。以下兩種情況要自己指定：

1. **要丟很多 Job 時，不要一次卡住一堆 node（非常重要！）**
   子機是大家共用的。請把 Job 指定到同一台子機，讓後面的 Job **排在自己前面的 Job 後面**，把其他子機留給別人。
2. **避開有問題的子機**
   如果某台子機明顯壞掉、丟上去就是跑不動，可以先指定其他正常的子機，並通知實驗室負責維護的人去重開機或檢查。

想知道哪台子機有空位，請看 [checknode 教學](./checknode)。

### 【3】核心數：4 核還是 8 核？ {#part-3}

```bash
cores=4      # 或 cores=8
```

`.1` 和 `.229` 的子機都是 8 核心，兩邊都可以選擇丟 4 核或 8 核：

| 丟法 | 一台子機可以同時跑 | 適合的情況 |
| --- | --- | --- |
| **4 核** | 2 個 Job | 有很多組要跑 |
| **8 核** | 1 個 Job | 只有一組要跑，而且用 8 核真的比較快 |

::: tip 核心數不是越多越好
用 8 核通常不會剛好快兩倍，所以**拆成兩個 4 核同時跑，整體有時候反而比較快做完**。但這沒有標準答案，會隨系統大小和模擬設定而不同，建議兩種都短跑一下，比較看看速度。
:::

### 【4】執行 LAMMPS 的指令 {#part-4}

**整個腳本裡，真正在執行 LAMMPS 的就是這一行**，其他部分都是在處理丟 Job。用 GPU 和只用 CPU 的寫法不同：

```bash
# 用 GPU 跑（.1）
mpirun -np 4 lmp_mpi -sf gpu -pk gpu 1 -in in.lammps

# 只用 CPU 跑（.229，或是你用的功能不支援 GPU）
mpirun -np 4 lmp_mpi -in in.lammps
```

| 寫法 | 意思 |
| --- | --- |
| `mpirun -np 4` | 用 4 個核心一起跑（範本裡會自動跟【3】的 `cores` 一致） |
| `lmp_mpi` | LAMMPS 的執行檔 |
| `-sf gpu` | 有 GPU 版本的功能，就自動改用 GPU 版本 |
| `-pk gpu 1` | 使用 1 張顯示卡 |
| `-in in.lammps` | 指定 input 檔 |

::: tip 不是跑 LAMMPS？
把這一行換成你的程式的執行指令就好，例如 Fortran 編譯好的程式是 `./程式名稱.exe`，其他流程都一樣。
:::

### 【5】產生 `scripts.txt` 並送出 {#part-5}

這一段是固定流程，**通常不用改**。它會把下面這些內容寫進 `scripts.txt`，再用 `qsub` 送出：

| 內容 | 意思 |
| --- | --- |
| `#PBS -N` | Job 名稱，也就是 `qstat` 上看到的名字（範本直接用資料夾名稱） |
| `#PBS -e` | 錯誤訊息存到哪個檔案，**Job 失敗時先看這個 `run.err`** |
| `#PBS -o` | 輸出紀錄存到哪個檔案 |
| `#PBS -q` | 丟到哪個佇列 |
| `#PBS -l` | 用哪台子機（`nodes`）、幾核心（`ppn`） |
| `hostname`、`date` | 記錄在哪台子機跑、什麼時候開始 |

::: warning Job 名稱開頭只能是英文！
Job 名稱**開頭必須是英文字母**（例如 `N10`），不能用數字開頭。範本是直接拿資料夾名稱當 Job 名稱，所以資料夾名稱也要用英文開頭。
:::

### 【6】丟 Job：一次一個，或用迴圈 {#part-6}

**大部分時候一次丟一個就好**，引號裡填資料夾名稱：

```bash
submit_job "N10"
```

要一次丟很多個時，才用迴圈。有兩種寫法：

```bash
# 迴圈一：資料夾名稱有連續編號（N1、N2、N3、N4、N5）
for (( k=1; k<=5; k=k+1 )); do
    submit_job "N${k}"
done

# 迴圈二：自己列出資料夾名稱
for name in N10 N25 water_test; do
    submit_job "$name"
done
```

迴圈跑幾次就會丟幾個 Job，所以用迴圈前，請先看[【2】指定子機](#part-2)，不要一次佔滿一堆 node。

## 完整範本

點範本裡有底線的【1】～【6】，可以跳回上面對應的說明。

<a href="/files/ntu_lammps.sh" download>⬇ 下載 ntu_lammps.sh</a>

<<< @/public/files/ntu_lammps.sh{bash}

## 常用指令速查表 {#commands}

丟完 Job 之後，平常最常用的就是這幾個：

| 指令 | 說明 |
| --- | --- |
| `sh ntu_lammps.sh` | 執行腳本並丟 Job（換成你的檔名） |
| `qstat` | 查看目前所有 Job 的狀態 |
| `qstat -n` | 同上，並顯示每個 Job 分配到哪台子機 |
| `qdel <jobID>` | 刪除指定編號的 Job |
| `seq 29453 29487 \| xargs qdel` | 一次刪除一段連續編號的 Job（刪除前先用 `qstat` 確認編號範圍） |
| `checknode` | 列出還有空位的子機與剩餘核心數（要先設定，見[第 3 篇](./checknode)） |
| `pbsnodes -l` | 列出異常（`down`）的子機，沒有顯示東西就代表都正常 |
