<script setup lang="ts">
import Face from './Face.vue'
const kids = Array.from({ length: 24 }, (_, i) => ({ x: 424 + (i % 8) * 44, y: 58 + Math.floor(i / 8) * 44 }))
const colors = ['green', 'indigo', 'yellow', 'red']
</script>

<template>
  <div class="doodle">
    <svg viewBox="0 0 760 262" role="img" aria-label="CPU 像幾個大學生在解很難的題目，GPU 像很多小學生一起寫簡單的題目">
      <text x="180" y="28" class="d-title">CPU：幾個大學生</text>
      <g v-for="i in 3" :key="i">
        <rect :x="24 + (i - 1) * 108" y="56" width="92" height="84" rx="20" class="d-box indigo" />
        <Face :x="70 + (i - 1) * 108" :y="92" :s="1.4" />
        <rect :x="32 + (i - 1) * 108" y="152" width="76" height="34" rx="6" class="d-paper" />
        <text :x="70 + (i - 1) * 108" y="174" class="d-mono">∫ f(x)dx</text>
      </g>
      <text x="180" y="218" class="d-label">一次寫幾題，但很難的也會</text>

      <path d="M380 20 V240" class="d-divider" />

      <text x="580" y="28" class="d-title">GPU：幾千個小學生</text>
      <g v-for="(k, i) in kids" :key="i">
        <rect :x="k.x - 18" :y="k.y - 16" width="36" height="36" rx="10" class="d-box" :class="colors[i % 4]" />
        <Face :x="k.x" :y="k.y" :s="0.62" />
      </g>
      <text x="580" y="184" class="d-mono">1+1　2+3　4+2　3+5　6+1　…</text>
      <text x="580" y="218" class="d-label">簡單的題目，大家一起寫超快</text>
    </svg>
  </div>
</template>
