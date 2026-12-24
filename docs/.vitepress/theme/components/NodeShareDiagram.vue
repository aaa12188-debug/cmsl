<script setup lang="ts">
import Face from './Face.vue'
const nodes = ['node02', 'node03', 'node04', 'node05']
</script>

<template>
  <div class="doodle">
    <svg viewBox="0 0 760 300" role="img" aria-label="不要把 Job 分散佔滿所有子機；把 Job 排在同一台子機，其他子機留給別人">
      <!-- 不好 -->
      <text x="180" y="28" class="d-title">✗ 一次佔滿一堆子機</text>
      <g v-for="(n, i) in nodes" :key="n">
        <rect x="24" :y="46 + i * 48" width="104" height="38" rx="10" class="d-box red" />
        <text x="76" :y="70 + i * 48" class="d-mono">{{ n }}</text>
        <rect x="140" :y="50 + i * 48" width="88" height="30" rx="8" class="d-box yellow" />
        <text x="184" :y="70 + i * 48" class="d-sub">你的 Job {{ i + 1 }}</text>
      </g>
      <rect x="262" y="96" width="84" height="80" rx="20" class="d-box gray" />
      <Face :x="304" :y="128" :s="1.3" mood="sad" />
      <text x="304" y="200" class="d-sub">其他人</text>
      <text x="304" y="220" class="d-sub">沒位子跑了</text>
      <text x="180" y="276" class="d-label">大家都要等你跑完</text>

      <path d="M380 20 V280" class="d-divider" />

      <!-- 好 -->
      <text x="580" y="28" class="d-title">✓ 排在自己的 Job 後面</text>
      <g v-for="(n, i) in nodes" :key="'g' + n">
        <rect x="404" :y="46 + i * 48" width="104" height="38" rx="10" class="d-box green" />
        <text x="456" :y="70 + i * 48" class="d-mono">{{ n }}</text>
      </g>
      <g v-for="i in 4" :key="'j' + i">
        <rect :x="520 + (i - 1) * 56" y="50" width="48" height="30" rx="8" class="d-box yellow" />
        <text :x="544 + (i - 1) * 56" y="70" class="d-sub">Job {{ i }}</text>
      </g>
      <rect x="530" y="112" width="84" height="80" rx="20" class="d-box indigo" />
      <Face :x="572" :y="144" :s="1.3" />
      <rect x="636" y="112" width="84" height="80" rx="20" class="d-box green" />
      <Face :x="678" :y="144" :s="1.3" />
      <text x="625" y="220" class="d-sub">其他子機留給別人用</text>
      <text x="580" y="276" class="d-label">你的會照順序跑，別人也能跑</text>
    </svg>
  </div>
</template>
