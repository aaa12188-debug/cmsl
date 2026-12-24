<script setup lang="ts">
const steps = [
  { file: 'run.err', note: '看不出原因就看下一個' },
  { file: 'N10.log', note: '找最後幾行的 ERROR' },
  { file: 'log.lammps', note: '看模擬進度和數值' }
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
