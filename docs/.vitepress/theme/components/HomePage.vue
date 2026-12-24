<script setup lang="ts">
import { ref, onMounted } from 'vue'
import { withBase } from 'vitepress'

const sections = [
  {
    id: 'main', title: '必學主線', note: '新生從這裡開始', color: 'blue',
    items: [
      { icon: '🧭', title: '1. 基本概念與操作介面', note: '主機與子機的關係、GPU 和 CPU 的差別、怎麼連進主機', link: '/linux/' },
      { icon: '🚀', title: '2. 丟 Job 與 .sh 腳本', note: 'LAMMPS 範本、指定子機、核心與平行化、出錯看哪裡', link: '/linux/submit-job.html' },
      { icon: '📋', title: '3. 常用指令速查表', note: '丟 Job、刪 Job、看子機狀況，忘記時回來看', link: '/linux/commands.html' },
      { icon: '🔎', title: '4. 查詢空閒子機', note: '設定 checknode，一鍵找出有空位的子機', link: '/linux/checknode.html' },
      { icon: '🐍', title: '5. 用子機跑 Python', note: '要分析的檔案很多時，把 Python 丟到子機跑', link: '/linux/python-job.html' }
    ]
  },
  {
    id: 'setup', title: '安裝設定', note: '兩台主機各做一次', color: 'yellow',
    items: [
      { icon: '👤', title: '建立帳號', note: '請管理員幫你在主機上開帳號', link: '/setup/account.html' },
      { icon: '📦', title: '安裝 Python', note: '裝在主機上自己帳號的資料夾', link: '/setup/python.html' }
    ]
  },
  {
    id: 'lammps', title: 'LAMMPS', note: '最常用的模擬軟體', color: 'green',
    items: [
      { icon: '⚛️', title: '1. LAMMPS 是什麼？', note: '怎麼運作、教學網站', link: '/lammps/' },
      { icon: '📝', title: '2. in.lammps 裡面有什麼', note: '基本架構和常見指令', link: '/lammps/input.html' },
      { icon: '🧱', title: '3. 怎麼建立 system.data', note: '常用的建結構工具比較', link: '/lammps/system-data.html' },
      { icon: '🎬', title: '4. 用 OVITO 看系統和軌跡', note: '功能分類、用條件式選粒子', link: '/lammps/ovito.html' }
    ]
  },
  {
    id: 'more', title: '支線', note: '遇到問題再來查', color: 'red',
    items: [
      { icon: '📈', title: 'GPU 與 CPU 監控', note: '看子機上的程式有沒有正常跑', link: '/linux/gpu-cpu-monitoring.html' },
      { icon: '💾', title: '查誰佔滿 /home 容量', note: '看每個帳號用了多少空間', link: '/linux/storage.html' },
      { icon: '🚚', title: '搬移檔案與修改擁有者', note: '整理畢業學長姐的資料夾', link: '/linux/move-and-owner.html' },
      { icon: '🗑️', title: '刪不掉檔案或資料夾', note: '權限不足或程式還開著', link: '/linux/delete-files.html' },
      { icon: '🕘', title: '查看與清除指令紀錄', note: 'history 指令', link: '/linux/history.html' }
    ]
  }
]

// 目前打開的主題，記在網址後面（例如 /#lammps），按上一頁回來時還會在同一個主題
const current = ref('main')

function open(id: string) {
  current.value = id
  history.replaceState(history.state, '', id === 'main' ? location.pathname : `#${id}`)
}

onMounted(() => {
  const id = location.hash.slice(1)
  if (sections.some((s) => s.id === id)) current.value = id
})
</script>

<template>
  <div class="home-page">
    <p class="home-lab">電腦分子模擬實驗室 <b>CMSL</b></p>
    <h1 class="home-title">實驗室知識庫</h1>

    <div class="home-tabs">
      <button
        v-for="s in sections" :key="s.id" type="button"
        :class="`theme-${s.color}`" :aria-pressed="current === s.id" @click="open(s.id)"
      >
        <span class="t">{{ s.title }}</span>
        <span class="n">{{ s.note }}</span>
      </button>
    </div>

    <div v-for="s in sections" v-show="current === s.id" :key="s.id" class="home-cards" :class="`theme-${s.color}`">
      <a v-for="c in s.items" :key="c.link" :href="withBase(c.link)">
        <span class="icon">{{ c.icon }}</span>
        <span class="body">
          <strong>{{ c.title }}</strong>
          <span class="note">{{ c.note }}</span>
        </span>
      </a>
    </div>
  </div>
</template>
