<template>
  <header class="nav">
    <div class="nav-inner">
      <div class="brand">
        <span class="logo">⚔️</span>
        <span class="title">技术练兵场</span>
      </div>
      <div class="actions">
        <template v-if="!userStore.isLoggedIn">
          <button class="btn ghost" @click="goLogin">登录</button>
          <button class="btn primary" @click="goRegister">注册</button>
        </template>
        <template v-else>
          <div class="user-info">
            <span class="avatar">👤</span>
            <span class="username">{{ userStore.username }}</span>
            <div class="salary">
              <span class="coin">💰</span>
              <span class="amount">{{ userStore.salary }}</span>
              <span class="unit">⭐</span>
            </div>
            <button class="btn-logout" @click="handleLogout">▼</button>
          </div>
        </template>
      </div>
    </div>
  </header>
</template>

<script setup lang="ts">
import { onMounted } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '../stores/user'

const router = useRouter()
const userStore = useUserStore()

onMounted(() => {
  userStore.init()
})

function goRegister() { router.push({ name: 'register' }) }
function goLogin() { router.push({ name: 'login' }) }
function handleLogout() {
  if (confirm('确定要退出军营吗？')) {
    userStore.logout()
    router.push({ name: 'home' })
  }
}
</script>

<style scoped>
.nav { position: sticky; top: 0; z-index: 50; background: #f6e9c9; box-shadow: 0 2px 6px rgba(122,82,48,.1); }
.nav-inner { max-width: 1200px; margin: 0 auto; display: flex; align-items: center; justify-content: space-between; padding: 12px 16px; }
.brand { display: flex; align-items: center; gap: 8px; color: #7a5230; font-weight: 700; }
.title { font-size: 20px; }
.btn { padding: 8px 14px; border-radius: 8px; cursor: pointer; border: 1px solid transparent; }
.btn.ghost { background: transparent; color: #7a5230; border-color: #e8d6b6; }
.btn.primary { background: #d4af37; color: #333; }
.btn:hover { filter: brightness(1.05); }

.user-info {
  display: flex;
  align-items: center;
  gap: 12px;
  background: #fffaf0;
  border: 2px solid #d4af37;
  border-radius: 8px;
  padding: 8px 12px;
}
.avatar { font-size: 24px; }
.username { 
  color: #4a2d1d; 
  font-weight: 600; 
  font-size: 16px;
}
.salary {
  display: flex;
  align-items: center;
  gap: 4px;
  background: linear-gradient(135deg, #f0c14b, #d4af37);
  padding: 4px 10px;
  border-radius: 6px;
  font-weight: 700;
  color: #4a2d1d;
}
.coin { font-size: 16px; }
.amount { font-size: 16px; }
.unit { font-size: 14px; }
.btn-logout {
  background: transparent;
  border: none;
  cursor: pointer;
  font-size: 12px;
  color: #7a5230;
  padding: 4px;
}
.btn-logout:hover {
  color: #d4af37;
}
</style>