<script setup lang="ts">
import { withBase } from 'vitepress'

const cards = [
  { title: '1. 基本概念與操作介面', note: '兩台主機、主機與子機、怎麼連進主機', link: '/linux/' },
  { title: '2. 丟 Job 與 .sh 腳本', note: 'LAMMPS 範本、指定子機、出錯看哪裡', link: '/linux/submit-job.html' },
  { title: '3. 常用指令速查表', note: '忘記指令時回來看', link: '/linux/commands.html' },
  { title: '4. 查詢空閒子機', note: '用 checknode 找有空位的子機', link: '/linux/checknode.html' },
  { title: '5. 用子機跑 Python', note: '分析很多檔案時使用', link: '/linux/python-job.html' },
  { title: '安裝設定', note: '建立帳號、安裝 Python', link: '/setup/account.html' },
  { title: 'LAMMPS', note: 'input 檔、起始結構、用 OVITO 看結果', link: '/lammps/' },
  { title: '支線：進階與除錯', note: '監控、/home 容量、刪不掉檔案', link: '/linux/gpu-cpu-monitoring.html' }
]
</script>

<template>
  <div class="home-cards">
    <a v-for="c in cards" :key="c.link" :href="withBase(c.link)">
      <strong>{{ c.title }}</strong>
      <span>{{ c.note }}</span>
    </a>
  </div>
</template>
