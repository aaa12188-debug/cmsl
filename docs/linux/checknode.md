---
prev:
  text: '3. 常用指令速查表'
  link: '/linux/commands'
next:
  text: '5. 用子機跑 Python'
  link: '/linux/python-job'
---

# 4. 查詢空閒子機（`checknode`）

`checknode` 是用來**一鍵查詢目前還有哪些子機沒當機、而且有空餘核心可用**的捷徑指令。它會自動讀取每台子機的實際核心數，因此在 `.1` 和 `.229` 兩台主機上都能正確顯示剩餘空位；如果全部都滿載，也會直接提示沒有空核心可用。

## 設定方式（設定一次就好）

把下面這整段複製加入 `~/.bashrc` 的最底部：

```bash
alias checknode='found=0; \
for i in $(seq -w 2 30); do \
  n=node$i.yjsheng.edu; \
  pbsnodes -l | grep -q "$n" && continue; \
  total=$(pbsnodes "$n" | awk -F= "/np =/{print \$2}" | tr -d " "); \
  c=$(qstat -n | grep -o "node$i" | wc -l); \
  if [ "$c" -lt "$total" ]; then \
    echo "node$i : $((total - c)) / $total"; \
    found=1; \
  fi; \
done; \
[ "$found" -eq 0 ] && echo "目前所有節點都已滿載，沒有空核心可用。"'
```

存檔後執行一次讓設定生效：

```bash
source ~/.bashrc
```

之後只要**重開終端機**，直接輸入以下指令即可使用：

```bash
checknode
```

輸出會像 `node14 : 4 / 8`（代表 `node14` 共有 8 核，目前還剩 4 核可用），方便你決定要丟哪台子機與幾核。
