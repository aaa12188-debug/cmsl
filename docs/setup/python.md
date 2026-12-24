---
prev: false
next: false
---

# 安裝 Python

::: warning 不是裝在自己的電腦！
這裡是要把 Python 裝在**主機上、自己帳號的資料夾裡**（`/home/你的帳號/Python-3.9.7`）。

這樣才能用隔壁機房的電腦跑 Python 分析，不用佔用自己的電腦。每個人裝自己的一份，要裝什麼套件都不會影響別人。
:::

<PythonWhere />

`.1` 和 `.229` 是兩台不同的主機，**兩邊都要各裝一次**，步驟一樣，裝好之後就不用再裝了。先用 SSH 連進主機，再照順序輸入下面的指令。

## 1. 下載並解壓縮

```bash
cd ~
wget https://www.python.org/ftp/python/3.9.7/Python-3.9.7.tgz
tar -xvf Python-3.9.7.tgz
cd Python-3.9.7/
```

`~` 代表自己帳號的資料夾，也就是 `/home/你的帳號`。

## 2. 安裝

下面三行要**一行跑完再跑下一行**，`make` 會需要等幾分鐘：

```bash
./configure --prefix=$HOME/Python-3.9.7
make
make install
```

`--prefix` 是指定要裝在哪裡，這裡就是裝在自己帳號的資料夾。

## 3. 讓系統找得到你的 Python

打開帳號的設定檔：

```bash
cd ~
vim .bashrc
```

1. 按 `i` 開始編輯。
2. 找到 `export PATH=/opt/torque/bin:/opt/torque/sbin:/$PATH`，在它**下面**加上這一行：

   ```bash
   export PATH=$HOME/Python-3.9.7/bin:$PATH
   ```

3. 按 `Esc`，輸入 `:wq`，再按 `Enter` 存檔離開。

讓設定生效，並確認版本：

```bash
source ~/.bashrc
python3.9 --version
```

看到 `Python 3.9.7` 就成功了。

## 4. 安裝需要的套件

```bash
python3.9 -m pip install --upgrade pip
pip3.9 install numpy --user
```

把 `numpy` 換成你需要的套件名稱，例如 `matplotlib`、`pandas`。

## 接下來

裝好之後，請用[丟 Job 的方式跑 Python](/linux/python-job)，不要直接在主機上跑很久的分析。
