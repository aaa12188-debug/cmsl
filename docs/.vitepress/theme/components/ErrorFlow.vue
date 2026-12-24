<script setup lang="ts">
import Face from './Face.vue'
const files = [
  { n: '1', name: 'run.err', note: '系統有沒有出錯', c: 'red', m: 'sad', x: 20 },
  { n: '2', name: 'N10.log', note: '找 ERROR 是哪一行', c: 'yellow', m: 'happy', x: 285 },
  { n: '3', name: 'log.lammps', note: '跑到第幾步、數值正不正常', c: 'green', m: 'happy', x: 550 }
]
</script>

<template>
  <div class="doodle">
    <svg viewBox="0 0 760 196" role="img" aria-label="出錯時依序看 run.err、N10.log、log.lammps">
      <g v-for="f in files" :key="f.name" :transform="`translate(${f.x} 10)`">
        <path d="M0 0 H166 L190 24 V118 H0 Z" class="d-box" :class="f.c" />
        <Face :x="95" :y="40" :s="1.4" :mood="f.m" />
        <text x="95" y="96" class="d-mono">{{ f.name }}</text>
        <text x="95" y="150" class="d-title">{{ ['先看', '再看', '想看進度'][Number(f.n) - 1] }}</text>
        <text x="95" y="174" class="d-sub">{{ f.note }}</text>
      </g>
      <path d="M222 70 H270" class="d-arrow" /><path d="M262 62 L272 70 L262 78" class="d-line" />
      <path d="M487 70 H535" class="d-arrow" /><path d="M527 62 L537 70 L527 78" class="d-line" />
    </svg>
  </div>
</template>
