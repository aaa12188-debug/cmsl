---
prev: false
next: false
---

# Job 卡在 Q 狀態排查（參考用）

有時候會遇到**子機明明都正常、也有空位，但新丟的 Job 卻一直卡在 `Q` 狀態動不了**。這通常是觸發了排程器（Torque `pbs_sched`）的防飢餓機制（若目前排程問題已排除，這頁留作日後發生時的備查紀錄）。

## 1. 先確認原因

查一下卡住的 Job 系統備註（以 `42791` 為例）：

```bash
qstat -f 42791 | grep comment
```

再看一下目前排隊清單裡，有沒有卡很久的舊 Job：

```bash
qstat -a | grep " Q "
```

如果 `comment` 出現這句，就是中了這個狀況：

```text
comment = Not Running: Draining system to allow starving job to run
```

## 2. 為什麼會這樣？

1. 佇列裡有某個舊工作**綁死了已經滿載的子機**（例如 `node02`）。
2. 它排隊等超過預設時間（通常是 **24 小時**），被系統標記為 **Starving（飢餓）**。
3. Torque 的預設排程器只要看到任何一個工作變成 Starving，就會進入 **全域 Draining 模式**：把後面所有新丟的工作全部擋住，即使 `node13`～`node17` 都空著也不派發，直到那個卡在 `node02` 的舊工作跑起來為止。

## 3. 怎麼解決？

### 方法一：直接手動啟動單一 Job

不用改系統設定，直接對你想跑的 Job 下：

```bash
qrun <jobID>
```

### 方法二：關閉防飢餓凍結機制（管理員用，需 `root`）

如果這個問題一直重複發生，管理員可以調整 `pbs_sched` 設定檔：

```bash
# 1. 查看目前與 starving 相關的設定
grep -i "starv" /var/spool/torque/sched_priv/sched_config

# 2. 備份設定檔
cp /var/spool/torque/sched_priv/sched_config /var/spool/torque/sched_priv/sched_config.bak

# 3. 把 help_starving_jobs 改成 false
sed -i 's/help_starving_jobs[[:space:]]*true/help_starving_jobs false/g' /var/spool/torque/sched_priv/sched_config

# 4. 重啟排程器並套用設定
systemctl restart pbs_sched
```

::: warning 注意
方法二會影響整個機房的排程行為，修改前請先跟管理員確認，並保留 `.bak` 備份檔方便日後還原。
:::
