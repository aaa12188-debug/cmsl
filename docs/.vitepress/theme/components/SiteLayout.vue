<script setup lang="ts">
import { ref, onMounted } from 'vue'
import DefaultTheme from 'vitepress/theme'

const { Layout } = DefaultTheme
const hidden = ref(false)

function toggle() {
  hidden.value = !hidden.value
  document.documentElement.classList.toggle('sidebar-hidden', hidden.value)
  try { localStorage.setItem('cmsl-sidebar-hidden', hidden.value ? '1' : '0') } catch {}
}

onMounted(() => {
  hidden.value = document.documentElement.classList.contains('sidebar-hidden')
})
</script>

<template>
  <Layout>
    <template #layout-bottom>
      <button
        class="sidebar-toggle" type="button" :aria-expanded="!hidden"
        :aria-label="hidden ? '打開選單' : '收起選單'" :title="hidden ? '打開選單' : '收起選單'"
        @click="toggle"
      ><i /><i /><i /></button>
    </template>
  </Layout>
</template>
