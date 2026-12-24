---
prev:
  text: '1. LAMMPS 是什麼？'
  link: '/lammps/'
next:
  text: '3. 怎麼建立 system.data'
  link: '/lammps/system-data'
---

# 2. `in.lammps` 裡面有什麼

`in.lammps` 是告訴 LAMMPS 要怎麼模擬的 input 檔。LAMMPS 會**從第一行開始，一行一行往下執行**，所以順序很重要。`#` 後面是註解，不會被執行。

檔名可以自己取，只要和 `.sh` 腳本裡 `-in` 後面寫的一樣就好。

## 基本架構

一個 input 檔通常分成五個部分：

1. **初始設定**：單位、粒子類型、邊界條件
2. **讀入系統**：盒子和粒子的位置
3. **作用力與模擬設定**：粒子怎麼作用、怎麼控制溫度
4. **輸出設定**：多久記錄一次、記錄什麼
5. **開始跑**：跑幾步

## 簡單範例

下面是一個可以跑的簡單例子，**用來看懂架構，不是你研究要用的參數**。

```bash
# ---------- 1. 初始設定 ----------
units           lj                  # 單位系統
atom_style      atomic              # 粒子類型
boundary        p p p               # x y z 都用週期性邊界

# ---------- 2. 讀入系統 ----------
read_data       system.data         # 起始結構

# ---------- 3. 作用力與模擬設定 ----------
pair_style      lj/cut 2.5          # 粒子之間的作用力
pair_coeff      * * 1.0 1.0         # 作用力參數
neighbor        0.3 bin             # 鄰居清單的額外距離
timestep        0.005               # 每一步的時間長度
velocity        all create 1.0 12345          # 給粒子初始速度
fix             1 all nvt temp 1.0 1.0 0.5    # 控制溫度，並讓粒子移動

# ---------- 4. 輸出設定 ----------
thermo          1000                # 每 1000 步記錄一次溫度、能量等
dump            1 all custom 1000 traj.lammpstrj id type x y z   # 存座標

# ---------- 5. 開始跑 ----------
run             10000               # 跑 10000 步
write_data      system_1.data       # 存下最後的結構
```

## 常見指令

點指令名稱可以看官方說明。

| 指令 | 用途 | 注意 |
| --- | --- | --- |
| [`units`](https://docs.lammps.org/units.html) | 決定所有數字的單位 | 換單位後，其他參數都要跟著改 |
| [`atom_style`](https://docs.lammps.org/atom_style.html) | 粒子要記錄哪些資訊（電荷、鍵結等） | 要和 `system.data` 的格式一致 |
| [`boundary`](https://docs.lammps.org/boundary.html) | 邊界條件 | `p` 是週期性，`f` 是固定 |
| [`read_data`](https://docs.lammps.org/read_data.html) | 讀入起始結構 | 檔案要放在同一個資料夾 |
| [`pair_style`](https://docs.lammps.org/pair_style.html) | 選擇粒子之間的作用力 | 決定你在做哪一種模擬 |
| [`pair_coeff`](https://docs.lammps.org/pair_coeff.html) | 作用力的參數 | 每一種粒子組合都要設定 |
| [`timestep`](https://docs.lammps.org/timestep.html) | 每一步的時間長度 | 太大會讓模擬爆掉 |
| [`fix`](https://docs.lammps.org/fix.html) | 每一步要做的事，例如控溫、施力、固定粒子 | 沒有加負責移動的 `fix`（如 `nve`、`nvt`），粒子不會動 |
| [`compute`](https://docs.lammps.org/compute.html) | 計算額外的物理量 | 要搭配輸出指令才會存下來 |
| [`thermo`](https://docs.lammps.org/thermo.html) | 多久記錄一次溫度、能量 | 會寫進 `log.lammps` |
| [`dump`](https://docs.lammps.org/dump.html) | 多久存一次粒子座標 | **存太密檔案會很大，容易塞滿 `/home`** |
| [`run`](https://docs.lammps.org/run.html) | 跑幾步 | 可以寫很多次，分段跑 |
| [`write_data`](https://docs.lammps.org/write_data.html) | 存下目前的結構 | 可以當作下一個模擬的起始結構 |

## 跑失敗時先看哪裡？

LAMMPS 的錯誤訊息會寫在 `log.lammps` 和 `資料夾名稱.log` 的最後幾行。找 `ERROR`，下面的 `Last input line` 就是出錯的那一行指令。

看不出原因的話，請看 [Job 出錯了，要看哪個檔案？](/linux/submit-job#check-error)。

準備好 `in.lammps` 之後，就可以回到[丟 Job 與 .sh 腳本](/linux/submit-job)把它丟出去跑。
