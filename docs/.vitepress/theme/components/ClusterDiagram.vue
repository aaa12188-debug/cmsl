<script setup lang="ts">
const nodes = [
  { name: 'node02', y: 34 },
  { name: 'node03', y: 124 },
  { name: 'node04', y: 214 }
]
</script>

<template>
  <div class="cluster-diagram">
    <svg viewBox="0 0 760 350" role="img" aria-label="你的電腦透過 SSH 連到主機 node01，主機再用排程系統把 Job 分配到 node02、node03、node04 等子機">
      <defs>
        <marker id="cd-arrow" viewBox="0 0 12 12" refX="9" refY="6" markerWidth="5" markerHeight="5" orient="auto">
          <path d="M2 2 L9 6 L2 10" class="head" />
        </marker>
      </defs>

      <!-- 你的電腦 -->
      <g>
        <rect x="30" y="112" width="130" height="84" rx="12" class="box pc" />
        <rect x="42" y="124" width="106" height="60" rx="6" class="screen" />
        <circle cx="80" cy="148" r="4" class="face" />
        <circle cx="110" cy="148" r="4" class="face" />
        <path d="M86 160 Q95 169 104 160" class="smile" />
        <path d="M18 206 H172 L162 218 H28 Z" class="box pc" />
        <text x="95" y="248" class="title">你的電腦</text>
        <text x="95" y="270" class="sub">打指令、看結果</text>
      </g>

      <!-- SSH -->
      <path d="M182 158 C214 128 250 128 282 154" class="arrow" marker-end="url(#cd-arrow)" />
      <text x="232" y="98" class="label">SSH</text>
      <text x="232" y="118" class="sub">遠端連線</text>

      <!-- 主機 -->
      <g>
        <rect x="296" y="84" width="130" height="136" rx="14" class="box host" />
        <circle cx="342" cy="116" r="5" class="face" />
        <circle cx="380" cy="116" r="5" class="face" />
        <path d="M350 129 Q361 140 372 129" class="smile" />
        <rect x="314" y="154" width="94" height="16" rx="5" class="slot" />
        <circle cx="398" cy="162" r="3.5" class="led" />
        <rect x="314" y="180" width="94" height="16" rx="5" class="slot" />
        <circle cx="398" cy="188" r="3.5" class="led" />
        <text x="361" y="248" class="title">主機 node01</text>
        <text x="361" y="270" class="sub">整理檔案、寫腳本</text>
        <text x="361" y="290" class="sub">不要在這裡跑程式</text>
      </g>

      <!-- 丟 Job -->
      <path d="M440 138 C482 122 512 66 560 60" class="arrow" marker-end="url(#cd-arrow)" />
      <path d="M440 152 H560" class="arrow" marker-end="url(#cd-arrow)" />
      <path d="M440 166 C482 182 512 236 560 242" class="arrow" marker-end="url(#cd-arrow)" />
      <text x="474" y="42" class="label">丟 Job</text>
      <text x="474" y="62" class="sub">排程系統分配</text>

      <!-- 子機 -->
      <g v-for="n in nodes" :key="n.name">
        <rect x="574" :y="n.y" width="150" height="58" rx="12" class="box node" />
        <circle cx="598" :cy="n.y + 25" r="3.5" class="face" />
        <circle cx="616" :cy="n.y + 25" r="3.5" class="face" />
        <path :d="`M601 ${n.y + 34} Q607 ${n.y + 40} 613 ${n.y + 34}`" class="smile" />
        <text x="672" :y="n.y + 35" class="node-name">{{ n.name }}</text>
      </g>
      <g class="dots">
        <circle cx="635" cy="288" r="3" /><circle cx="649" cy="288" r="3" /><circle cx="663" cy="288" r="3" />
      </g>
      <text x="649" y="316" class="title">子機（很多台）</text>
      <text x="649" y="338" class="sub">真正在計算的電腦</text>
    </svg>
  </div>
</template>

<style scoped>
.cluster-diagram { margin: 16px 0 24px; overflow-x: auto; }
svg { display: block; width: 100%; min-width: 600px; height: auto; }
.box { stroke-width: 2.5; }
.pc { fill: var(--vp-c-yellow-soft); stroke: var(--vp-c-yellow-2); }
.host { fill: var(--vp-c-indigo-soft); stroke: var(--vp-c-indigo-2); }
.node { fill: var(--vp-c-green-soft); stroke: var(--vp-c-green-2); }
.screen, .slot { fill: var(--vp-c-bg); }
.led { fill: var(--vp-c-green-2); }
.face { fill: var(--vp-c-text-1); }
.smile, .head { fill: none; stroke: var(--vp-c-text-1); stroke-width: 2.2; stroke-linecap: round; stroke-linejoin: round; }
.head { stroke: var(--vp-c-text-2); }
.arrow { fill: none; stroke: var(--vp-c-text-2); stroke-width: 3; stroke-linecap: round; stroke-dasharray: 1 8; }
.dots circle { fill: var(--vp-c-text-3); }
text { text-anchor: middle; fill: var(--vp-c-text-1); font-family: var(--vp-font-family-base); }
.title { font-size: 17px; font-weight: 700; }
.label { font-size: 16px; font-weight: 700; fill: var(--vp-c-brand-1); }
.sub { font-size: 14px; fill: var(--vp-c-text-2); }
.node-name { font-size: 16px; font-weight: 600; font-family: var(--vp-font-family-mono); }
</style>
