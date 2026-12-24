<script setup lang="ts">
const colors = ['c1', 'c2', 'c3', 'c4']
</script>

<template>
  <div class="parallel-diagram">
    <svg viewBox="0 0 760 262" role="img" aria-label="LAMMPS 會把盒子切成四塊分給四個核心一起算；一般 Python 只用一個核心，其他三個閒著">
      <!-- LAMMPS -->
      <text x="180" y="26" class="title">LAMMPS 用 4 核</text>
      <g v-for="(c, i) in colors" :key="c">
        <rect :x="124 + (i % 2) * 57" :y="44 + Math.floor(i / 2) * 42" width="55" height="40" rx="6" class="box" :class="c" />
        <rect :x="24 + i * 82" y="164" width="66" height="50" rx="12" class="box" :class="c" />
        <circle :cx="48 + i * 82" cy="184" r="3" class="face" />
        <circle :cx="66 + i * 82" cy="184" r="3" class="face" />
        <path :d="`M${51 + i * 82} 194 Q${57 + i * 82} 200 ${63 + i * 82} 194`" class="line" />
      </g>
      <text x="180" y="150" class="sub">盒子切成 4 塊，一核算一塊</text>
      <text x="180" y="242" class="label">4 個核心一起算</text>

      <path d="M380 20 V244" class="divider" />

      <!-- Python -->
      <text x="580" y="26" class="title">一般 Python 用 4 核</text>
      <rect x="523" y="44" width="114" height="82" rx="8" class="box c1" />
      <text x="580" y="90" class="sub">一整份工作</text>
      <text x="580" y="150" class="sub">沒有拆開，只有一核在算</text>
      <g v-for="(c, i) in colors" :key="'p' + c">
        <rect :x="424 + i * 82" y="164" width="66" height="50" rx="12" class="box" :class="i === 0 ? 'c1' : 'idle'" />
        <template v-if="i === 0">
          <circle cx="448" cy="184" r="3" class="face" />
          <circle cx="466" cy="184" r="3" class="face" />
          <path d="M451 194 Q457 200 463 194" class="line" />
        </template>
        <text v-else :x="457 + i * 82" y="194" class="zzz">zzz</text>
      </g>
      <text x="580" y="242" class="label">另外 3 個核心閒著</text>
    </svg>
  </div>
</template>

<style scoped>
.parallel-diagram { margin: 16px 0 24px; overflow-x: auto; }
svg { display: block; width: 100%; min-width: 600px; height: auto; }
.box { stroke-width: 2.5; }
.c1 { fill: var(--vp-c-green-soft); stroke: var(--vp-c-green-2); }
.c2 { fill: var(--vp-c-indigo-soft); stroke: var(--vp-c-indigo-2); }
.c3 { fill: var(--vp-c-yellow-soft); stroke: var(--vp-c-yellow-2); }
.c4 { fill: var(--vp-c-red-soft); stroke: var(--vp-c-red-2); }
.idle { fill: var(--vp-c-bg-soft); stroke: var(--vp-c-text-3); stroke-dasharray: 5 5; }
.face { fill: var(--vp-c-text-1); }
.line { fill: none; stroke: var(--vp-c-text-1); stroke-width: 2; stroke-linecap: round; }
.divider { stroke: var(--vp-c-divider); stroke-width: 2; }
text { text-anchor: middle; fill: var(--vp-c-text-1); font-family: var(--vp-font-family-base); }
.title { font-size: 17px; font-weight: 700; }
.label { font-size: 15px; font-weight: 700; fill: var(--vp-c-brand-1); }
.sub { font-size: 14px; fill: var(--vp-c-text-2); }
.zzz { font-size: 14px; fill: var(--vp-c-text-3); }
</style>
