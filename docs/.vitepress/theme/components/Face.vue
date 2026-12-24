<script setup lang="ts">
// 插圖共用的小臉：mood = happy / sad / sleep
withDefaults(defineProps<{ x: number; y: number; s?: number; mood?: string }>(), { s: 1, mood: 'happy' })
</script>

<template>
  <g :transform="`translate(${x} ${y}) scale(${s})`">
    <template v-if="mood === 'sleep'">
      <path d="M-13 0 H-6 M6 0 H13" class="d-line" />
      <path d="M-3 9 H3" class="d-line" />
    </template>
    <template v-else>
      <circle cx="-9" cy="0" r="3.2" class="d-dot" />
      <circle cx="9" cy="0" r="3.2" class="d-dot" />
      <path :d="mood === 'sad' ? 'M-6 13 Q0 7 6 13' : 'M-6 8 Q0 15 6 8'" class="d-line" />
    </template>
  </g>
</template>
