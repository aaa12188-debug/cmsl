<script setup lang="ts">
import Face from './Face.vue'
const input = [
  { name: 'in.lammps', note: '模擬設定', y: 62 },
  { name: 'system.data', note: '起始結構', y: 142 }
]
const output = [
  { name: 'log.lammps', note: '溫度、能量等紀錄', y: 22 },
  { name: '*.lammpstrj', note: '粒子座標軌跡', y: 102 },
  { name: 'system_1.data', note: '最後的結構', y: 182 }
]
</script>

<template>
  <div class="doodle">
    <svg viewBox="0 0 760 292" role="img" aria-label="準備 in.lammps 和 system.data，交給 LAMMPS 計算，得到 log.lammps、軌跡檔和最後的結構">
      <g v-for="f in input" :key="f.name">
        <path :d="`M28 ${f.y} H168 L188 ${f.y + 20} V${f.y + 64} H28 Z`" class="d-box yellow" />
        <text x="104" :y="f.y + 29" class="d-mono">{{ f.name }}</text>
        <text x="104" :y="f.y + 51" class="d-sub">{{ f.note }}</text>
      </g>
      <path d="M204 96 C230 98 246 116 272 124" class="d-arrow" /><path d="M264 114 L274 125 L260 129" class="d-line" />
      <path d="M204 174 C230 172 246 158 272 150" class="d-arrow" /><path d="M260 146 L274 149 L265 160" class="d-line" />

      <rect x="292" y="82" width="150" height="110" rx="24" class="d-box indigo" />
      <Face :x="367" :y="118" :s="1.7" />
      <text x="367" y="174" class="d-title">LAMMPS</text>

      <path d="M456 118 C486 104 496 66 532 58" class="d-arrow" /><path d="M520 53 L534 57 L525 68" class="d-line" />
      <path d="M456 137 H532" class="d-arrow" /><path d="M523 129 L533 137 L523 145" class="d-line" />
      <path d="M456 156 C486 170 496 208 532 216" class="d-arrow" /><path d="M525 206 L534 217 L520 221" class="d-line" />
      <g v-for="f in output" :key="f.name">
        <path :d="`M550 ${f.y} H710 L730 ${f.y + 20} V${f.y + 64} H550 Z`" class="d-box green" />
        <text x="638" :y="f.y + 29" class="d-mono">{{ f.name }}</text>
        <text x="638" :y="f.y + 51" class="d-sub">{{ f.note }}</text>
      </g>
      <text x="108" y="278" class="d-label">你要準備的</text>
      <text x="367" y="278" class="d-label">在子機上計算</text>
      <text x="640" y="278" class="d-label">跑完得到的</text>
    </svg>
  </div>
</template>
