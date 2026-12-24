<script setup lang="ts">
const steps = [
  { file: 'run.err', note: '空的或看不出原因，就看下一個' },
  { file: 'N10.log', note: '找最後幾行的 ERROR' },
  { file: 'log.lammps', note: '看跑到第幾步、數值正不正常' }
]
</script>

<template>
  <ol class="step-flow">
    <li v-for="(s, i) in steps" :key="s.file">
      <span class="num">{{ i + 1 }}</span>
      <strong>{{ s.file }}</strong>
      <span class="note">{{ s.note }}</span>
    </li>
  </ol>
</template>
