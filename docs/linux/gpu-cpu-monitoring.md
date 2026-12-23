---
prev: false
next: false
---

# GPU 與 CPU 監控（參考用）

平常丟 Job 不一定要看 GPU / CPU 使用率；當你想確認某台子機上的程式有沒有正常跑、或是模擬跑起來感覺特別慢時，再參考這一頁即可。

## 1. 查看 GPU 使用率（`nvidia-smi`）

直接用 `ssh` 遠端看指定子機（以 `node08.yjsheng.edu` 為例）的顯示卡狀態：

```bash
# 看當下的狀態
ssh node08.yjsheng.edu nvidia-smi

# 每 1 秒自動更新（按 Ctrl + C 結束）
ssh -t node08.yjsheng.edu "watch -n 1 nvidia-smi"
```

（如果 `watch` 畫面跑版或報錯，加上 `-t` 參數即可正常顯示。）

### 輸出結果怎麼看？

下圖是子機跑 `namd2` 時的 `nvidia-smi` 畫面（RTX 3070 Ti，PID `24633` 佔用 `642MiB` 顯存）：

![nvidia-smi 輸出範例：GPU-Util 僅 32%，namd2 佔用 642MiB](/images/nvidia-smi-example.png)

- 如果看到 **`GPU-Util` 只有 `32%`** 左右（偏低），代表 **GPU 在等 CPU**，目前效能卡在 CPU 上。
- 跑 **NAMD** 時可以試著：
  1. 把設定檔的 `fullElectFrequency 1` 改成 **`2`** 或 **`4`**，減少 CPU 每步都要計算靜電力的負擔。
  2. 或改用 **NAMD 3.0**（全 GPU 版本），計算效率會好很多。

## 2. 查看 CPU 使用率（`top`）

連進指定子機後輸入 `top`，就能即時看到 CPU 負載與哪些程式吃最多資源：

```bash
ssh node03.yjsheng.edu
top
```

看完按鍵盤上的 **`q`** 就可以離開 `top`。
