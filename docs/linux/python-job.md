---
prev:
  text: '4. 查詢空閒子機（checknode）'
  link: '/linux/checknode'
next: false
---

# 5. 用子機跑 Python

分析資料時，檔案不多的話，用自己的電腦跑 Python 就好。但如果**要分析的檔案很多或很大**，也可以利用隔壁機房的子機來跑，例如：

- 有 50 組模擬，每一組都要算密度分布。
- 軌跡檔（`.lammpstrj`）一個就好幾 GB，複製到自己的電腦要等很久。
- 分析要跑好幾個小時，不想讓自己的電腦一直開著。

模擬結果本來就存在主機的 `/home` 裡，直接在那邊分析，就不用把檔案搬來搬去。

## 概念：把「按下執行」寫成 `.sh`

在自己的電腦上，不管你是用 VS Code、Spyder 還是其他軟體，通常是按一下「執行」來跑 Python。但子機沒有畫面可以按，所以要把「執行這個 Python 檔」這件事寫進 `.sh`，再丟到子機跑，跟丟 LAMMPS 是一樣的概念。

你還是可以用習慣的軟體寫程式，先用少量資料測試沒問題，再丟到子機跑全部的資料。

還沒在主機上裝過 Python 的話，請先看[安裝 Python](/setup/python)，`.1` 和 `.229` 要各裝一次。

## Python 範本

<a href="/files/qsub_py.sh" download>⬇ 下載 qsub_py.sh</a>

<<< @/public/files/qsub_py.sh{bash}

改好上面的設定後，輸入 `sh qsub_py.sh` 就會丟出去。

## 為什麼 Python 只要 1 核？

一般的 Python 程式**不會自己把工作分給很多核心**，填 4 核也不會變快，只會讓另外 3 核閒著，別人又不能用。核心是什麼，請看[該用 4 核還是 8 核？](./submit-job#part-4)。

## 結果在哪裡？

跑完後，到 Python 檔的資料夾打開 `my_job.log`（檔名就是你的 `JOB_NAME`）。程式用 `print` 印出來的內容和錯誤訊息都在裡面，最後一行會寫：

- `exit code: 0`：正常跑完。
- `exit code` 是其他數字：程式出錯了，往上找 `Error`，就會看到原因和是哪一行。
