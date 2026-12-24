---
prev:
  text: '3. 怎麼建立 system.data'
  link: '/lammps/system-data'
next: false
---

# 4. 用 OVITO 看系統和軌跡

LAMMPS 本身沒有畫面，要看粒子長什麼樣子、怎麼移動，我們會用 **OVITO**。它裝在**自己的電腦**上，可以到[官網](https://www.ovito.org/)下載。

請下載免費的 **OVITO Basic**。實驗室沒有買 Pro，所以標示 `pro` 的功能不能用，這頁介紹的都是免費版就有的功能。

## 可以打開哪些檔案？

| 檔案 | 看什麼 |
| --- | --- |
| `.data` | 單一時間點的結構，例如檢查 `system.data` 建得對不對 |
| `.lammpstrj`、`.trj`、`.dump` | LAMMPS 的軌跡，可以播放動畫 |
| `.xyz`、`.pdb`、`.gro` | 其他軟體常用的格式 |

把檔案直接拖進 OVITO 視窗就能打開。主機上的檔案可以從[桌面捷徑](/linux/#shortcut)拖進去。

::: tip 軌跡檔裡看不到鍵結？
軌跡檔通常只有座標，沒有鍵結。先打開 `.data`，再加上 **Load trajectory** 選擇軌跡檔，就能同時看到鍵結和動畫。
:::

## 基本用法：一層一層加功能

打開檔案後，在右邊的 **Add modification…** 選功能。每加一個，就會多一層，就像修圖軟體的圖層：

- 由下往上**依序執行**，所以順序會影響結果。
- 每一層都可以勾掉或刪除，**不會改到原本的檔案**。

例如「只看第 1 種粒子」：先加 **Select type** 選其他種粒子，再加 **Delete selected** 把它們刪掉。

<OvitoLayers />

## 常用功能分類

先知道有哪幾大類就好，要用的時候再回來找。

| 分類 | 功能 | 用途 |
| --- | --- | --- |
| **選取** | Select type | 選某一種粒子 |
| | **Expression selection** | 用條件式選粒子，最好用，下面會教 |
| | Invert selection | 反過來選 |
| **修改** | Delete selected | 刪掉選到的粒子 |
| | Slice | 切開系統，看裡面或剖面 |
| | Replicate | 把系統複製成好幾份，方便看週期性邊界 |
| | Unwrap trajectories | 讓粒子穿過邊界時不會跳到另一邊 |
| **上色** | Color coding | 依數值上色，例如用高度、速度 |
| | Assign color | 把選到的粒子改成同一個顏色 |
| **分析** | Radial distribution function | 算 RDF，看粒子排列 |
| | Cluster analysis | 找出哪些粒子聚在一起，例如數液滴數量 |
| | Displacement vectors | 看粒子移動了多遠、往哪裡移動 |
| | Histogram | 看某個數值的分布 |
| **顯示** | Construct surface mesh | 畫出液滴或固體的表面 |
| | Generate trajectory lines | 畫出粒子走過的路徑 |

另外兩個常用的：

- **改粒子大小和顏色**：在右邊的清單點 **Particle types**。
- **存圖片或影片**：切換到右上方的 **Rendering** 分頁，選單張圖或整段動畫。

## Expression selection：用條件式選粒子

加上 **Expression selection** 後，輸入條件，符合的粒子就會被選起來。例如「第 1 種粒子，而且高度大於 5」：

```text
ParticleType == 1 && Position.Z > 5
```

### 符號

| 符號 | 意思 |
| --- | --- |
| `==` | 等於，**要打兩個等號**，只打一個會出錯 |
| `!=` | 不等於 |
| `>`、`<` | 大於、小於 |
| `>=`、`<=` | 大於等於、小於等於 |
| `&&` | **而且**，兩個條件都要符合 |
| `\|\|` | **或者**，符合其中一個就可以 |
| `( )` | 先算括號裡面的 |
| `^` | 次方，例如 `3^2` 是 9 |

### 常用變數

| 變數 | 意思 |
| --- | --- |
| `ParticleType` | 粒子種類 |
| `ParticleIdentifier` | 粒子編號 |
| `Position.X`、`Position.Y`、`Position.Z` | 粒子座標 |
| `CellSize.X`、`CellSize.Y`、`CellSize.Z` | 盒子的長度 |

**大小寫要完全一樣**。OVITO 會在輸入框下方列出目前可以用的所有變數，直接照著打就好。

### 常見例子

| 想選什麼 | 輸入 |
| --- | --- |
| 第 1 種和第 2 種粒子 | `ParticleType == 1 \|\| ParticleType == 2` |
| 除了第 3 種以外的粒子 | `ParticleType != 3` |
| 高度在 2 到 8 之間 | `Position.Z > 2 && Position.Z < 8` |
| 編號前 100 個粒子 | `ParticleIdentifier <= 100` |
| 以 (5, 5) 為中心、半徑 3 的圓柱 | `(Position.X-5)^2 + (Position.Y-5)^2 < 3^2` |

::: warning 常見錯誤
- 高度在 2 到 8 之間，不能寫成 `2 < Position.Z < 8`，要拆成兩個條件，用 `&&` 連起來。
- 「不是」不能寫成 `!( )`，請用 `!=`，或再加一個 **Invert selection**。
:::

選好之後，通常會接著 **Delete selected**（刪掉）或 **Assign color**（改顏色）。

想了解更多功能，請看 [OVITO 官方手冊](https://ovito.org/manual/)。
