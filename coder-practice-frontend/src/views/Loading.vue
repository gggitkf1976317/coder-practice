<template>
  <section class="loading-page">
    <div class="content">
      <div class="title">
        <span class="icon">⚔️</span>
        <span class="text">准备开始挑战</span>
      </div>

      <div class="subtitle">
        已选择 <strong>{{ categoryName }}</strong> 方向，点击下方按钮开始您的技术挑战之旅
      </div>

      <div class="salary">
        <span class="label">当前俸禄：</span>
        <span class="amount">10000</span>
        <span class="unit">文/月</span>
      </div>

      <div class="loading-box">
        <div class="progress-bar">
          <div class="progress-fill" :style="{ width: progress + '%' }"></div>
        </div>
        <div class="progress-text">{{ progress }}%</div>
        <div class="loading-message">{{ loadingMessage }}</div>
      </div>

      <div class="actions">
        <button class="btn primary" @click="handleStart" :disabled="!isReady">
          <span class="icon">▶️</span>
          <span class="text">{{ buttonText }}</span>
        </button>
        <button class="btn ghost" @click="goBack">
          <span class="icon">🏠</span>
          <span class="text">返回主页</span>
        </button>
      </div>
    </div>
  </section>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'

const route = useRoute()
const router = useRouter()

const category = ref(route.query.category as string || '前端开发')
const progress = ref(0)
const isReady = ref(false)
const loadingMessage = ref('战役部署中...')

const categoryName = computed(() => category.value)
const buttonText = computed(() => isReady.value ? '战役部署中...' : '开始挑战')

const messages = [
  '战役部署中...',
  '参谋长正在制定战术...',
  '正在召集援军...',
  '正在准备兵器...',
  '战术制定完成！'
]

onMounted(() => {
  let messageIndex = 0
  let progressValue = 0

  const interval = setInterval(() => {
    progressValue += 2
    progress.value = Math.min(progressValue, 100)

    // 每 20% 切换一次消息
    if (progressValue % 20 === 0 && messageIndex < messages.length - 1) {
      messageIndex++
      loadingMessage.value = messages[messageIndex]
    }

    if (progressValue >= 100) {
      clearInterval(interval)
      loadingMessage.value = messages[messages.length - 1]
      // 等待一小会儿后自动跳转
      setTimeout(() => {
        router.push({
          name: 'challenge',
          query: { category: category.value }
        })
      }, 500)
    }
  }, 30) // 30ms * (100/2) = 1.5秒完成
})

function handleStart() {
  router.push({
    name: 'challenge',
    query: { category: category.value }
  })
}

function goBack() {
  router.push({ name: 'home' })
}
</script>

<style scoped>
.loading-page {
  min-height: 100vh;
  background: linear-gradient(180deg, #fffcf2 0%, #f6e9c9 100%);
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
}

.content {
  max-width: 900px;
  width: 100%;
  text-align: center;
}

.title {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  font-size: 36px;
  font-weight: 800;
  color: #4a2d1d;
  margin-bottom: 20px;
}

.title .icon {
  font-size: 42px;
}

.subtitle {
  font-size: 18px;
  color: #7a5230;
  margin-bottom: 30px;
  line-height: 1.6;
}

.subtitle strong {
  color: #d4af37;
  font-weight: 700;
}

.salary {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  background: linear-gradient(135deg, #f0c14b, #d4af37);
  padding: 12px 24px;
  border-radius: 8px;
  font-weight: 700;
  color: #4a2d1d;
  font-size: 18px;
  box-shadow: 0 4px 12px rgba(212, 175, 55, 0.3);
  margin-bottom: 50px;
}

.amount {
  font-size: 24px;
  color: #8b4513;
}

.loading-box {
  background: #fffaf0;
  border: 3px solid #d4af37;
  border-radius: 12px;
  padding: 60px 50px;
  margin-bottom: 40px;
  box-shadow: 0 6px 20px rgba(122, 82, 48, 0.15);
}

.progress-bar {
  width: 100%;
  height: 24px;
  background: #e8d6b6;
  border-radius: 12px;
  overflow: hidden;
  margin-bottom: 20px;
  box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.1);
}

.progress-fill {
  height: 100%;
  background: linear-gradient(90deg, #d4af37, #f0c14b);
  border-radius: 12px;
  transition: width 0.3s ease;
  box-shadow: 0 2px 8px rgba(212, 175, 55, 0.5);
}

.progress-text {
  font-size: 32px;
  font-weight: 800;
  color: #4a2d1d;
  margin-bottom: 16px;
}

.loading-message {
  font-size: 18px;
  color: #7a5230;
  font-style: italic;
  animation: pulse 1.5s ease-in-out infinite;
}

@keyframes pulse {
  0%, 100% {
    opacity: 1;
  }
  50% {
    opacity: 0.6;
  }
}

.actions {
  display: flex;
  gap: 20px;
  justify-content: center;
}

.btn {
  padding: 14px 32px;
  border-radius: 10px;
  font-size: 18px;
  font-weight: 700;
  cursor: pointer;
  border: 2px solid transparent;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 10px;
}

.btn:disabled {
  opacity: 0.6;
  cursor: not-allowed;
}

.btn.primary {
  background: linear-gradient(135deg, #d4af37, #b8941f);
  color: #fff;
  box-shadow: 0 6px 16px rgba(212, 175, 55, 0.4);
}

.btn.primary:hover:not(:disabled) {
  transform: translateY(-2px);
  box-shadow: 0 8px 20px rgba(212, 175, 55, 0.5);
}

.btn.ghost {
  background: #fffaf0;
  color: #7a5230;
  border-color: #d0b07a;
}

.btn.ghost:hover {
  border-color: #d4af37;
  background: #fff8dc;
}

.btn .icon {
  font-size: 20px;
}
</style>





