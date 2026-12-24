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
    details: LAMMPS 丟 Job 範本、指定子機的時機、核心與平行化，以及出錯時要看哪個檔案。
    link: /linux/submit-job
  - icon: 📋
    title: 3. 常用指令速查表
    details: 丟 Job、刪 Job、查看子機狀況的指令，忘記時回來看。
    link: /linux/commands
  - icon: 🔎
    title: 4. 查詢空閒子機
    details: 設定 checknode 一鍵找出沒當機又有空位的子機。
    link: /linux/checknode
  - icon: 🐍
    title: 5. 用子機跑 Python
    details: 把 Python 分析丟到子機跑，附上可以直接使用的範本。
    link: /linux/python-job
  - icon: 📦
    title: 安裝設定（兩台主機各做一次）
    details: 建立主機帳號，並在自己的帳號裡安裝 Python。
    link: /setup/python
  - icon: ⚛️
    title: LAMMPS
    details: LAMMPS 是什麼、in.lammps 裡面有什麼、怎麼建立起始結構，以及怎麼用 OVITO 看結果。
    link: /lammps/
  - icon: 🛠️
    title: 支線：進階與除錯參考
    details: 收錄 GPU/CPU 監控、/home 空間清理、修改擁有者與刪不掉檔案排查。
    link: /linux/storage
---
