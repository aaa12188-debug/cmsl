<script setup lang="ts">
import Face from './Face.vue'
// 一台子機的 8 個核心，排成 2 列 4 欄
const cores = Array.from({ length: 8 }, (_, i) => ({ x: (i % 4) * 74, y: Math.floor(i / 4) * 62, row: Math.floor(i / 4) }))
</script>

<template>
  <div class="doodle">
    <svg viewBox="0 0 760 372" role="img" aria-label="一台子機有 8 個核心：可以同時跑兩個 4 核的 Job，或跑一個 8 核的 Job">
      <!-- 兩個 4 核 -->
      <text x="180" y="28" class="d-title">丟兩個 4 核</text>
      <g v-for="(c, j) in ['green', 'yellow']" :key="c">
        <text :x="100 + j * 160" y="60" class="d-sub">第 {{ j + 1 }} 組，切 4 塊</text>
        <rect v-for="i in 4" :key="i" :x="62 + j * 160 + ((i - 1) % 2) * 39" :y="72 + Math.floor((i - 1) / 2) * 29" width="37" height="27" rx="5" class="d-box" :class="c" />
      </g>
      <rect x="20" y="152" width="320" height="150" rx="18" class="d-box plain" />
      <g v-for="(k, i) in cores" :key="i">
        <rect :x="35 + k.x" :y="166 + k.y" width="66" height="54" rx="12" class="d-box" :class="k.row ? 'yellow' : 'green'" />
        <Face :x="68 + k.x" :y="188 + k.y" :s="0.95" />
      </g>
      <text x="180" y="328" class="d-label">兩組同時跑</text>
      <text x="180" y="354" class="d-sub">適合有很多組要跑</text>

      <path d="M380 14 V358" class="d-divider" />

      <!-- 一個 8 核 -->
      <text x="580" y="28" class="d-title">丟一個 8 核</text>
      <text x="580" y="60" class="d-sub">同一組，切 8 塊</text>
      <rect v-for="i in 8" :key="i" :x="502 + ((i - 1) % 4) * 39" :y="72 + Math.floor((i - 1) / 4) * 29" width="37" height="27" rx="5" class="d-box indigo" />
      <rect x="420" y="152" width="320" height="150" rx="18" class="d-box plain" />
      <g v-for="(k, i) in cores" :key="'e' + i">
        <rect :x="435 + k.x" :y="166 + k.y" width="66" height="54" rx="12" class="d-box indigo" />
        <Face :x="468 + k.x" :y="188 + k.y" :s="0.95" />
      </g>
      <text x="580" y="328" class="d-label">全部一起算同一組</text>
      <text x="580" y="354" class="d-sub">適合一組要跑很久，想快點跑完</text>
    </svg>
  </div>
</template>
