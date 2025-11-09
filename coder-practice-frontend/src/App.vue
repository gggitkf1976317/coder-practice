<template>
  <NavBar v-if="!hideChrome" />
  <router-view />
  <SiteFooter v-if="!hideChrome" />
</template>

<script setup lang="ts">
import NavBar from './components/NavBar.vue'
import SiteFooter from './components/SiteFooter.vue'
import { useRoute } from 'vue-router'
import { computed } from 'vue'

const route = useRoute()
const hideChrome = computed(() => ['login', 'register', 'direction'].includes((route.name as string) || ''))
</script>

<style>
html, body, #app { height: 100%; }
</style>

