---
prev:
  text: '2. 丟 Job 與 .sh 腳本'
  link: '/linux/submit-job'
next:
  text: '4. 查詢空閒子機（checknode）'
  link: '/linux/checknode'
---

# 3. 常用指令速查表

忘記指令時，回來這一頁看就好。

## 丟 Job 與看 Job

| 指令 | 說明 |
| --- | --- |
| `sh ntu_lammps.sh` | 執行腳本並丟 Job（換成你的檔名） |
| `qstat` | 查看目前所有 Job 的狀態 |
| `qstat -n` | 查看每個 Job 分配到哪台子機，以及用了多少核心 |
| `qdel <jobID>` | 刪除指定編號的 Job |
| `seq 29453 29487 \| xargs qdel` | 一次刪除一段連續編號的 Job（刪除前先用 `qstat` 確認編號範圍） |

## 看子機狀況

| 指令 | 說明 |
| --- | --- |
| `checknode` | 列出還有空位的子機與剩餘核心數（要先設定，見[第 4 篇](./checknode)） |
| `pbsnodes -l` | 列出異常（`down`）的子機，沒有顯示東西就代表都正常 |

## 在資料夾之間移動

| 指令 | 說明 |
| --- | --- |
| `pwd` | 顯示自己現在在哪個資料夾 |
| `ls` | 列出資料夾裡有什麼 |
| `cd <資料夾>` | 進到某個資料夾 |
| `cd ..` | 回到上一層 |
| `cd ~` | 回到自己帳號的資料夾 |
