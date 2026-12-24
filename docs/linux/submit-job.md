---
prev:
  text: '1. 基本概念與操作介面'
  link: '/linux/'
next:
  text: '3. 常用指令速查表'
  link: '/linux/commands'
---

# 2. 丟 Job 與 `.sh` 腳本

在實驗室不會直接在主機上跑計算程式，而是用一個 `.sh` 腳本，把工作交給排程系統（PBS）派到子機去算。

`.sh`（shell script）是一個文字檔，裡面寫好一連串指令。不管是跑 LAMMPS、NAMD、Fortran 還是 Python，都是用同樣的方式丟 Job。在終端機 `cd` 到腳本所在的資料夾，再輸入：

```bash
sh ntu_lammps.sh
```

腳本就會自動進到你的模擬資料夾，產生排程系統看得懂的設定檔 `scripts.txt`，再用 `qsub` 把 Job 送去排隊。

## LAMMPS 範本

平常只要改【1】～【6】。有底線的地方可以點，會跳到詳細說明。還不知道 LAMMPS 是什麼的話，可以先看 [LAMMPS 是什麼？](/lammps/)。

<a href="/files/ntu_lammps.sh" download>⬇ 下載 ntu_lammps.sh</a>

<<< @/public/files/ntu_lammps.sh{bash}

## 範本裡的重要觀念

### 【1】資料夾怎麼放 {#part-1}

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

### 【2】要丟哪個資料夾 {#part-2}

**大部分時候一次丟一個就好**，填上資料夾名稱：

```bash
name="N10"
```

資料夾名稱會直接當成 Job 名稱，所以**開頭一定要是英文字母**，不能用數字開頭，中間也不能有空格。

::: details 要一次丟很多個？用迴圈版
迴圈就是把「丟一個 Job」重複做很多次。跟一般範本只有兩個地方不同：

1. 【2】改成列出很多個資料夾，有兩種寫法：

   ```bash
   names=$(seq -f "N%g" 1 5)      # 連續編號：N1、N2、N3、N4、N5
   names="N10 N25 water_test"     # 自己列出來，用空格隔開
   ```

2. 下面不用改的部分，用 `for` 和 `done` 包起來，每個資料夾就會各跑一次：

   ```bash
   for name in $names; do
       # 原本丟一個 Job 的內容
   done
   ```

<a href="/files/ntu_lammps_loop.sh" download>⬇ 下載迴圈版 ntu_lammps_loop.sh</a>

<<< @/public/files/ntu_lammps_loop.sh{bash}
:::

### 【3】什麼時候要指定子機（node）？ {#part-3}

平常用 `n2` 讓系統自動分配就好。以下兩種情況要自己指定：

1. **要丟很多 Job 時，不要一次卡住一堆 node（非常重要！）**
   子機是大家共用的，其他人也要跑。請把 Job 指定到同一台子機，讓後面的 Job **排在自己前面的 Job 後面**，把其他子機留給別人。
2. **避開有問題的子機**
   如果某台子機明顯壞掉、丟上去就是跑不動，可以先指定其他正常的子機，並通知實驗室負責維護的人去重開機或檢查。

<NodeShareDiagram />

想知道哪台子機有空位，請看 [checknode 教學](./checknode)。

### 【4】該用 4 核還是 8 核？ {#part-4}

**核心**就像一個人，一次只能做一件事。LAMMPS 會把模擬的盒子切成很多塊，每個核心負責算一塊，大家同時算，這就叫做**平行化**。

一台子機有 8 個核心，所以可以這樣分：

<CoresDiagram />

- **有很多組要跑**：用 4 核，一台子機可以同時跑兩個 Job。
- **有一組要跑很久，想快點跑完**：用 8 核，讓所有核心一起算這一組。

::: tip 8 核會比 4 核快兩倍嗎？
通常不會。每一塊的邊界都要和隔壁交換資料，就像分組報告，人越多，花在溝通的時間也越多。所以如果有兩組要跑，**拆成兩個 4 核同時跑，有時候反而比較快全部做完**。這會隨系統大小和模擬設定而不同，可以兩種都短跑一下比較看看。
:::

備註：用子機跑 Python 時，設定 1 核就好，請看[用子機跑 Python](./python-job)。

## Job 出錯了，要看哪個檔案？ {#check-error}

跑完後，資料夾裡會多出這三個紀錄檔（以 `N10` 為例）：

| 檔案 | 誰寫的 | 裡面有什麼 |
| --- | --- | --- |
| `run.err` | 排程系統 | 系統層面的錯誤，例如找不到程式、`mpirun` 中斷 |
| `N10.log` | 排程系統 | 程式原本會顯示在螢幕上的內容，**包含 LAMMPS 的 `ERROR`** |
| `log.lammps` | LAMMPS 自己 | 每一行指令的執行紀錄，以及溫度、能量等數值，也包含 `ERROR` |

建議照這個順序找原因：

<ErrorFlow />

直接到自己的資料夾裡打開這些檔案來看就可以了。

::: tip Job 還在跑，卻找不到 .log 和 run.err？
這兩個檔案通常要等 Job 結束才會傳回資料夾。還在跑的時候，請看 `log.lammps`。
:::
