<script setup lang="ts">
import Face from './Face.vue'
</script>

<template>
  <div class="doodle hero-art">
    <svg viewBox="0 0 360 320" role="img" aria-label="主機把 Job 分給三台子機">
      <rect x="100" y="20" width="160" height="134" rx="26" class="d-box indigo" />
      <Face :x="180" :y="62" :s="2" />
      <rect x="122" y="104" width="116" height="14" rx="6" class="d-paper" />
      <rect x="122" y="126" width="116" height="14" rx="6" class="d-paper" />
      <path d="M130 168 C110 188 84 194 70 214" class="d-arrow" /><path d="M69 202 L69 216 L82 211" class="d-line" />
      <path d="M180 168 V214" class="d-arrow" /><path d="M172 206 L180 216 L188 206" class="d-line" />
      <path d="M230 168 C250 188 276 194 290 214" class="d-arrow" /><path d="M278 211 L291 216 L291 202" class="d-line" />
      <rect x="18" y="228" width="96" height="76" rx="20" class="d-box green" /><Face :x="66" :y="260" :s="1.3" />
      <rect x="132" y="228" width="96" height="76" rx="20" class="d-box yellow" /><Face :x="180" :y="260" :s="1.3" />
      <rect x="246" y="228" width="96" height="76" rx="20" class="d-box red" /><Face :x="294" :y="260" :s="1.3" />
    </svg>
  </div>
</template>
