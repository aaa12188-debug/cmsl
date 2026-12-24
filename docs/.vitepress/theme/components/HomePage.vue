<script setup lang="ts">
import { withBase } from 'vitepress'

const cards = [
  { icon: '🧭', color: 'blue', title: '1. 基本概念與操作介面', note: '了解 .1（GPU）與 .229（CPU）兩台主機、主機與子機的關係，以及怎麼連進主機。', link: '/linux/' },
  { icon: '🚀', color: 'red', title: '2. 丟 Job 與 .sh 腳本', note: 'LAMMPS 丟 Job 範本、指定子機的時機、核心與平行化，以及出錯時看哪裡。', link: '/linux/submit-job.html' },
  { icon: '📋', color: 'yellow', title: '3. 常用指令速查表', note: '丟 Job、刪 Job、查看子機狀況的指令，忘記時回來看。', link: '/linux/commands.html' },
  { icon: '🔎', color: 'green', title: '4. 查詢空閒子機', note: '設定 checknode，一鍵找出沒當機又有空位的子機。', link: '/linux/checknode.html' },
  { icon: '🐍', color: 'green', title: '5. 用子機跑 Python', note: '要分析的檔案很多時，把 Python 丟到子機跑。', link: '/linux/python-job.html' },
  { icon: '📦', color: 'yellow', title: '安裝設定', note: '建立帳號、安裝 Python，兩台主機各做一次。', link: '/setup/account.html' },
  { icon: '⚛️', color: 'blue', title: 'LAMMPS', note: 'input 檔、怎麼建立起始結構，以及怎麼用 OVITO 看結果。', link: '/lammps/' },
  { icon: '🛠️', color: 'red', title: '支線：進階與除錯', note: 'GPU/CPU 監控、/home 空間清理、修改擁有者與刪不掉檔案。', link: '/linux/gpu-cpu-monitoring.html' }
]
</script>

<template>
  <div class="home-page">
    <h1 class="home-title">
      <span class="name">實驗室知識庫</span>
      <span class="desc">主機使用與丟 Job 手冊</span>
    </h1>
    <div class="home-actions">
      <a class="main" :href="withBase('/linux/')">從必學主線開始</a>
      <a :href="withBase('/linux/submit-job.html')">直接看丟 Job 教學</a>
      <a :href="withBase('/linux/commands.html')">查指令</a>
    </div>
    <div class="home-cards">
      <a v-for="c in cards" :key="c.link" :href="withBase(c.link)">
        <span class="icon" :class="c.color">{{ c.icon }}</span>
        <strong>{{ c.title }}</strong>
        <span class="note">{{ c.note }}</span>
      </a>
    </div>
  </div>
</template>
