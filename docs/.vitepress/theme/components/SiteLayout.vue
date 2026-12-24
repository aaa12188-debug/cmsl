<script setup lang="ts">
import { ref, onMounted } from 'vue'
import DefaultTheme from 'vitepress/theme'

const { Layout } = DefaultTheme
const hidden = ref(false)

function setHidden(value: boolean) {
  hidden.value = value
  document.documentElement.classList.toggle('sidebar-hidden', value)
  try { localStorage.setItem('cmsl-sidebar-hidden', value ? '1' : '0') } catch {}
}

onMounted(() => {
  hidden.value = document.documentElement.classList.contains('sidebar-hidden')
})
</script>

<template>
  <Layout>
    <template #sidebar-nav-before>
      <button class="sidebar-close" type="button" @click="setHidden(true)">« 收起選單</button>
    </template>
    <template #layout-bottom>
      <button class="sidebar-open" type="button" :aria-expanded="!hidden" @click="setHidden(false)">☰ 打開選單</button>
    </template>
  </Layout>
</template>
