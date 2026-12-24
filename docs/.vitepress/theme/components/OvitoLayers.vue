<script setup lang="ts">
const pts = Array.from({ length: 20 }, (_, i) => ({ x: 28 + (i % 5) * 34, y: 26 + Math.floor(i / 5) * 32, blue: [0, 3, 4, 6, 9, 11, 13, 17, 18].includes(i) }))
const steps = [
  { t: '1. 打開檔案', s: '兩種粒子都在', x: 10 },
  { t: '2. Select type', s: '選到黃色的粒子', x: 275 },
  { t: '3. Delete selected', s: '只剩下綠色的粒子', x: 540 }
]
</script>

<template>
  <div class="doodle">
    <svg viewBox="0 0 760 232" role="img" aria-label="OVITO 依序執行：打開檔案、選取一種粒子、刪除選到的粒子">
      <g v-for="(st, k) in steps" :key="k" :transform="`translate(${st.x} 6)`">
        <rect x="0" y="0" width="200" height="150" rx="16" class="d-box plain" />
        <template v-for="(p, i) in pts" :key="i">
          <circle v-if="!(k === 2 && p.blue)" :cx="p.x + 4" :cy="p.y" r="11" class="d-box" :class="p.blue ? (k === 1 ? 'red' : 'yellow') : 'green'" />
        </template>
        <text x="100" y="182" class="d-title">{{ st.t }}</text>
        <text x="100" y="206" class="d-sub">{{ st.s }}</text>
      </g>
      <path d="M222 81 H262" class="d-arrow" /><path d="M254 73 L264 81 L254 89" class="d-line" />
      <path d="M487 81 H527" class="d-arrow" /><path d="M519 73 L529 81 L519 89" class="d-line" />
    </svg>
  </div>
</template>
