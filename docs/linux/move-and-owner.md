---
prev: false
next: false
---

# 搬移檔案與修改擁有者（參考用）

整理檔案，或調動已畢業學長姐的資料夾時使用。

## 搬移檔案

```bash
# 範例：把 old_data/ 裡的檔案全部移到 student01/old_data/
mv old_data/* student01/old_data/
```

執行前可以先打 `pwd` 確認自己現在在哪個資料夾，或直接寫完整路徑（例如 `/home/student01/old_data/`）。

## 修改資料夾擁有者（需 `root`）

通常在**需要調動已畢業學長姐的資料夾**，或某個資料夾變成別人的帳號／`root` 導致無法編輯或刪除時，會用到這組指令：

```bash
# 先查看目前權限與擁有者
ls -l /home/student01/project_a

# 切換成 root 後，將整個資料夾的擁有者改回指定帳號
su -
chown -R student01 /home/student01/project_a
```
