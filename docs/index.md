---
layout: home

hero:
  name: 實驗室知識庫
  text: 主機使用與丟 Job 手冊
  tagline: 從基本概念、丟 Job 流程到常見指令一次看懂，除錯與監控參考收在左側「支線」隨時查詢。
  actions:
    - theme: brand
      text: 從必學主線開始
      link: /linux/
    - theme: alt
      text: 直接看 .sh 丟 Job 教學
      link: /linux/submit-job
    - theme: alt
      text: 查空閒子機（checknode）
      link: /linux/checknode

features:
  - icon: 🧭
    title: 1. 基本概念與操作介面
    details: 了解 .1（GPU）與 .229（CPU）兩台主機、主機與子機的關係，以及怎麼用 SSH 連進主機。
    link: /linux/
  - icon: 🚀
    title: 2. 丟 Job 與 .sh 腳本
    details: 說明 .sh 腳本裡的每個部分、4 核與 8 核怎麼選、指定子機的時機，並附上完整範本與指令速查表。
    link: /linux/submit-job
  - icon: 🔎
    title: 3. 查詢空閒子機
    details: 設定 checknode 一鍵找出沒當機又有空位的子機。
    link: /linux/checknode
  - icon: ⚛️
    title: LAMMPS
    details: LAMMPS 是什麼、in.lammps 裡面有什麼，以及新手教學資源。
    link: /lammps/
  - icon: 🛠️
    title: 支線：進階與除錯參考
    details: 收錄排程卡在 Q、GPU/CPU 監控、/home 空間清理、權限修改與刪不掉檔案排查。
    link: /linux/files-and-processes
---
