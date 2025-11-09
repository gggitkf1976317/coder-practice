<template>
  <section class="register">
    <div class="hero">
      <div class="hero-inner">
        <div class="icon">⚔️</div>
        <h1 class="title">技术练兵场</h1>
      </div>
    </div>

    <div class="form-wrap">
      <div class="card">
        <div class="card-title">
          <span class="card-icon">📝</span>
          将军登记
        </div>
        <p class="card-sub">填写你的信息，获得兵符认证</p>

        <form @submit.prevent="handleRegister">
          <label class="input">
            <span class="i">👤</span>
            <input v-model="username" placeholder="请输入将军名号" />
          </label>

          <label class="input">
            <span class="i">🏷️</span>
            <input v-model="email" placeholder="请输入战名（可选）" />
          </label>

          <label class="input">
            <span class="i">🔒</span>
            <input v-model="password" type="password" placeholder="请设置兵符密码" />
          </label>

          <label class="input">
            <span class="i">🔒</span>
            <input v-model="confirmPassword" type="password" placeholder="请确认兵符密码" />
          </label>

          <button class="submit" type="submit">⚔️ 领取兵符</button>
        </form>

        <div class="login">
          已有兵符？ <a href="#" @click.prevent="goLogin">立即登录</a>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup lang="ts">
import { ref } from 'vue'
import { useRouter } from 'vue-router'
import { useUserStore } from '../stores/user'

const router = useRouter()
const userStore = useUserStore()

const username = ref('')
const email = ref('')
const password = ref('')
const confirmPassword = ref('')

function handleRegister() {
  if (!username.value.trim()) {
    alert('请输入将军名号')
    return
  }
  if (!password.value.trim()) {
    alert('请设置兵符密码')
    return
  }
  if (password.value !== confirmPassword.value) {
    alert('两次密码输入不一致')
    return
  }
  
  // 注册成功后自动登录
  userStore.login(username.value)
  alert('注册成功！欢迎加入军营')
  router.push({ name: 'home' })
}

function goLogin() {
  router.push({ name: 'login' })
}
</script>

<style scoped>
.register { display: grid; grid-template-columns: 1fr 1fr; min-height: 100vh; }
.hero { 
  background: repeating-linear-gradient(135deg, #7a4b22, #7a4b22 24px, #6d3f1b 24px, #6d3f1b 48px); 
  color: #f6e9c9; 
  display: flex; 
  align-items: flex-start; 
  justify-content: center; 
  position: relative;
  padding-top: 80px;
}
.hero::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  height: 200px;
  background: linear-gradient(to top, rgba(0,0,0,0.6), transparent);
  pointer-events: none;
}
.hero-inner { max-width: 440px; padding: 20px; position: relative; z-index: 1; text-align: center; }
.icon { font-size: 36px; filter: drop-shadow(0 3px 6px rgba(0,0,0,.2)); margin: 0; }
.title { margin: 8px 0 0; font-size: 42px; color: #f0c14b; text-shadow: 0 3px 10px rgba(0,0,0,.22); }
.subtitle { opacity: .85; font-size: 16px; margin-bottom: 12px; }
.quotes { list-style: none; padding: 0; margin: 0; opacity: .5; line-height: 2; }

.form-wrap { 
  display: flex; 
  align-items: flex-start; 
  justify-content: center; 
  background: #fbf5e6; 
  position: relative;
  padding-top: 80px;
}
.form-wrap::after {
  content: '';
  position: absolute;
  bottom: 0;
  left: 0;
  right: 0;
  height: 200px;
  background: linear-gradient(to top, rgba(0,0,0,0.3), transparent);
  pointer-events: none;
}
.card { 
  width: 680px; 
  background: #fffaf0; 
  border: 3px solid #8b6f47; 
  box-shadow: 
    0 8px 16px rgba(0,0,0,.15),
    inset 0 0 0 1px rgba(255,255,255,.3); 
  border-radius: 8px; 
  padding: 32px; 
}
.card-title { font-size: 28px; font-weight: 800; color: #4a2d1d; display: flex; align-items: center; gap: 10px; }
.card-icon { font-size: 24px; }
.card-sub { color: #7a6a56; margin: 8px 0 24px; }
.input { display: flex; align-items: center; gap: 10px; border: 1px solid #e6d3a6; border-radius: 8px; padding: 12px 14px; background: #fff; margin-bottom: 16px; }
.input .i { opacity: .8; }
.input input { border: none; outline: none; width: 100%; background: transparent; font-size: 16px; }
.submit { width: 100%; padding: 16px; margin-top: 8px; background: #8b562f; color: #fff; border: none; border-radius: 8px; font-size: 18px; font-weight: 800; box-shadow: 0 6px 0 #6f4425, 0 12px 24px rgba(122,82,48,.25); cursor: pointer; }
.submit:hover { filter: brightness(1.05); }
.login { margin-top: 18px; text-align: right; color: #7a6a56; }
.login a { color: #c6901a; font-weight: 800; text-decoration: none; }
@media (max-width: 1024px) { .register { grid-template-columns: 1fr; } .hero { display: none; } }
</style>