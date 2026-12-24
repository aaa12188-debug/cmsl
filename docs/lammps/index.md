---
prev: false
next:
  text: '2. in.lammps 裡面有什麼'
  link: '/lammps/input'
---

# 1. LAMMPS 是什麼？

LAMMPS 是一套免費、開源的**粒子模擬軟體**，可以模擬原子、高分子、流體等系統隨時間的變化。目前實驗室大部分的人都是用 LAMMPS 做計算。

## 它怎麼運作？

LAMMPS 沒有一般軟體的操作視窗。你要準備好文字檔，告訴它「系統長什麼樣子、粒子之間怎麼作用、要跑多久」，它就會照著算，再把結果寫成檔案。

```text
準備好的檔案
   in.lammps       模擬設定
   system.data     起始結構
        │
        │  LAMMPS 計算
        ▼
跑完得到的檔案
   log.lammps      溫度、能量等紀錄
   *.lammpstrj     粒子座標軌跡
   system_1.data   最後的結構
```

- **`in.lammps`**：input 檔，最重要的檔案，內容請看[下一篇](./input)。
- **`system.data`**：起始結構，記錄盒子大小和每個粒子的位置。
- **`log.lammps`**：LAMMPS 自動產生的紀錄檔，跑失敗時的錯誤訊息通常在最後幾行。
- **`*.lammpstrj`**：軌跡檔，可以用 OVITO 或 VMD 打開來看動畫。

除了 `in.lammps` 和 `log.lammps`，其他檔名都是在 input 檔裡自己設定的。

## 在實驗室怎麼跑？

準備好檔案後，用 `.sh` 腳本丟到子機去跑，請看[丟 Job 與 .sh 腳本](/linux/submit-job)。

## 用 GPU 還是 CPU？

LAMMPS 有 GPU 套件，但**不是每個功能都支援 GPU**。

- 加上 `-sf gpu` 後，有 GPU 版本的功能會用 GPU 跑，沒有的會自動用原本的 CPU 版本。
- 如果你主要用的作用力（`pair_style`）沒有 GPU 版本，用 GPU 就不太會變快，直接用 CPU 跑即可。

想知道支不支援，可以查官方的 [pair style 列表](https://docs.lammps.org/Commands_pair.html)：名稱後面的括號裡有 **`g`**，就代表有 GPU 版本。

## 學習資源

| 資源 | 適合 |
| --- | --- |
| [LAMMPS Tutorials](https://lammpstutorials.github.io/) | **新手從這裡開始**，一步一步帶你做完整的模擬 |
| [LAMMPS 官方文件](https://docs.lammps.org/) | 查每個指令的用法，平常最常用 |
| [官方整理的教學列表](https://www.lammps.org/documentation/tutorials/) | 想找更多教學和影片 |
