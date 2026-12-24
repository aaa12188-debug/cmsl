---
prev:
  text: '2. in.lammps 裡面有什麼'
  link: '/lammps/input'
next:
  text: '4. 用 OVITO 看系統和軌跡'
  link: '/lammps/ovito'
---

# 3. 怎麼建立 `system.data`

`system.data` 是模擬的**起始結構**，也就是模擬開始前，盒子多大、每個粒子放在哪裡。

## 裡面長什麼樣子？

```text
LAMMPS data file              ← 第一行是標題，會被忽略

864 atoms                     ← 總共幾個粒子
1 atom types                  ← 有幾種粒子

0 10.26 xlo xhi               ← 盒子的大小
0 10.26 ylo yhi
0 10.26 zlo zhi

Masses                        ← 每種粒子的質量

1 1.0

Atoms # atomic                ← 每個粒子的編號、種類、x、y、z

1 1 0.00 0.00 0.00
2 1 0.85 0.85 0.00
...
```

（箭頭後面是說明，實際檔案裡不要寫。）

如果分子有鍵結，後面還會有 `Bonds`、`Angles` 等區塊。粒子一多就不可能用手打，所以要靠工具產生。

## 常用工具比較

| 工具 | 適合 | 優點 | 缺點 |
| --- | --- | --- | --- |
| **LAMMPS 內建指令** | 簡單粒子、晶格 | 不用另外裝軟體 | 複雜分子很難做 |
| **[Packmol](https://m3g.github.io/Packmol.jl/stable/)** | 把很多分子塞進盒子裡 | 免費，分子不會重疊，可以指定放在哪個區域 | 只給座標，**沒有鍵結和力場參數**，要再搭配其他工具 |
| **[Moltemplate](https://www.moltemplate.org/)** | 高分子、粗粒化模型、混合系統 | 免費，專門為 LAMMPS 設計，會產生 data 檔和 input 檔，也可以搭配 Packmol | 要學它的語法，沒有圖形介面 |
| **Materials Studio** | 晶體、表面、高分子 | 有圖形介面，可以直接用滑鼠畫 | 要付費授權，而且要先轉檔才能給 LAMMPS 用 |
| **[VMD TopoTools](https://sites.google.com/site/akohlmey/software/topotools)** | 轉檔、補上鍵結資訊 | 免費，可以讀寫 LAMMPS data 檔，還能直接看結構 | 要打指令，力場參數通常要自己補 |

## 該選哪一個？

- **簡單粒子**：先用 LAMMPS 內建指令。
- **有鍵結的分子**：用 Moltemplate；分子要隨機塞滿盒子時，再搭配 Packmol。
- **已經有 Materials Studio 的結構**：可以用 LAMMPS 附的 `msi2lmp` 轉檔，但這個工具已經沒有在積極更新，轉完要仔細檢查。
- **不確定**：先問做過類似系統的學長姐，直接拿他們的檔案來改最快。

## 最簡單的例子：用 LAMMPS 內建指令

把下面存成 `in.create`，跑完就會得到 `system.data`，可以直接給[上一篇的範例](./input)使用。

```bash
units           lj
atom_style      atomic
lattice         fcc 0.8                     # 排成 fcc 晶格
region          box block 0 6 0 6 0 6       # 盒子大小
create_box      1 box                       # 建立盒子，1 種粒子
create_atoms    1 box                       # 把粒子放滿盒子
mass            1 1.0
write_data      system.data                 # 存檔
```

::: warning 建好之後先檢查
1. [用 OVITO 打開](./ovito)，看看結構對不對。
2. 粒子靠太近會讓模擬一開始就爆掉，可以先用 `minimize` 指令把重疊的粒子推開。
:::
