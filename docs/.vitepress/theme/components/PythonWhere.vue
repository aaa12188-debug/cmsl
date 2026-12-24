<script setup lang="ts">
import Face from './Face.vue'
</script>

<template>
  <div class="doodle">
    <svg viewBox="0 0 760 236" role="img" aria-label="Python 要裝在主機上自己帳號的資料夾，不是自己的電腦">
      <rect x="110" y="40" width="130" height="84" rx="12" class="d-box gray" />
      <rect x="122" y="52" width="106" height="60" rx="6" class="d-paper" />
      <Face :x="175" :y="76" mood="sleep" />
      <path d="M98 134 H252 L242 146 H108 Z" class="d-box gray" />
      <text x="175" y="182" class="d-title">✗ 自己的電腦</text>
      <text x="175" y="206" class="d-sub">這次不是裝在這裡</text>

      <path d="M340 20 V216" class="d-divider" />

      <rect x="400" y="24" width="120" height="122" rx="16" class="d-box indigo" />
      <Face :x="460" :y="60" :s="1.4" />
      <rect x="416" y="96" width="88" height="14" rx="5" class="d-paper" />
      <rect x="416" y="118" width="88" height="14" rx="5" class="d-paper" />
      <path d="M534 86 H572" class="d-arrow" /><path d="M564 78 L574 86 L564 94" class="d-line" />
      <path d="M588 44 H640 L650 56 H724 V136 H588 Z" class="d-box yellow" />
      <text x="656" y="84" class="d-sub">/home/你的帳號</text>
      <rect x="610" y="96" width="92" height="28" rx="8" class="d-box green" />
      <text x="656" y="115" class="d-mono">Python</text>
      <text x="560" y="182" class="d-title">✓ 主機上，自己帳號的資料夾</text>
      <text x="560" y="206" class="d-sub">裝好後，子機也能用它來跑分析</text>
    </svg>
  </div>
</template>
