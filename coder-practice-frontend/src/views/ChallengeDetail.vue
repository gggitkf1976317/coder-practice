<template>
  <div class="challenge-detail">
    <!-- 返回按钮 -->
    <div class="back-nav">
      <button class="back-btn" @click="goBack">
        <span class="back-icon">←</span>
        <span class="back-text">返回军营</span>
      </button>
    </div>

    <!-- 挑战标题区域 -->
    <div class="challenge-header">
      <h1 class="challenge-title">{{ challenge.title }}</h1>
      <div class="challenge-meta">
        <span class="difficulty-tag">{{ challenge.difficulty }}</span>
        <span class="category-tag">
          <span class="flower-icon">🌸</span>
          {{ challenge.category }}
        </span>
        <span class="reward-tag">
          <span class="coin-icon">💰</span>
          目标军俸: {{ challenge.reward }} 军俸/月
        </span>
      </div>
    </div>

    <!-- 将军令 -->
    <section class="general-order">
      <div class="section-header">
        <span class="scroll-icon">📜</span>
        <h2>将军令</h2>
      </div>
      <div class="order-content">
        <div class="order-text">
          {{ challenge.description }}
        </div>
      </div>
    </section>

    <!-- 兵器库 -->
    <section class="weapon-arsenal">
      <div class="section-header">
        <span class="weapon-icon">⚔️</span>
        <h2>兵器库</h2>
      </div>
      <p class="arsenal-desc">请选择你认为合适的兵器投入到战场</p>

      <WeaponSelection
        :available-weapons="availableWeapons"
        @weapons-selected="handleWeaponsSelected"
        @deploy="handleDeploy"
      />
    </section>

    <!-- 战场部署 -->
    <BattleDeployment
      v-if="selectedWeapons.length > 0"
      :selected-weapons="selectedWeapons"
      @start-battle="handleStartBattle"
      @reset-deployment="handleResetDeployment"
    />

    <!-- 加载模态框 -->
    <LoadingModal
      v-if="isDeploying"
      :progress="deployProgress"
      @cancel="handleCancelDeployment"
    />
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'
import { useChallengeStore } from '../stores/challenge'
import WeaponSelection from '../components/WeaponSelection.vue'
import BattleDeployment from '../components/BattleDeployment.vue'
import LoadingModal from '../components/LoadingModal.vue'

const route = useRoute()
const router = useRouter()
const challengeStore = useChallengeStore()

const challenge = ref({
  id: 1,
  title: 'React企业级前端架构与性能优化',
  description: '某互联网公司需要开发一个面向百万用户的企业级前端应用，要求使用React技术栈构建高性能、可扩展的前端架构。应用需要支持复杂的用户交互、实时数据更新、多端适配，并具备良好的可维护性和开发效率。系统需包含用户管理、数据可视化、实时通知、权限控制等核心模块，要求实现组件化设计、状态管理、代码分割、服务端渲染等企业级特性。',
  difficulty: '高级',
  category: '前端开发',
  reward: 30643
})

const availableWeapons = ref([
  { id: 1, name: 'React', category: 'framework', selected: true, type: 'primary' },
  { id: 2, name: 'TypeScript', category: 'language', selected: true, type: 'primary' },
  { id: 3, name: 'Redux Toolkit', category: 'state', selected: true, type: 'primary' },
  { id: 4, name: 'React Router v6', category: 'routing', selected: true, type: 'primary' },
  { id: 5, name: 'Webpack 5', category: 'build', selected: false, type: 'secondary' },
  { id: 6, name: 'Vite', category: 'build', selected: false, type: 'secondary' },
  { id: 7, name: 'Next.js', category: 'framework', selected: false, type: 'secondary' },
  { id: 8, name: 'Ant Design', category: 'ui', selected: false, type: 'secondary' },
  { id: 9, name: 'Styled Components', category: 'styling', selected: false, type: 'secondary' },
  { id: 10, name: 'Jest', category: 'test', selected: false, type: 'secondary' },
  { id: 11, name: 'React Query', category: 'data', selected: false, type: 'secondary' },
  { id: 12, name: 'Cypress', category: 'test', selected: false, type: 'secondary' },
  { id: 13, name: 'Bootstrap', category: 'ui', selected: false, type: 'secondary' }
])

const selectedWeapons = ref([])
const isDeploying = ref(false)
const deployProgress = ref(0)

const difficulty = computed(() => challenge.value.difficulty)

function handleWeaponsSelected(weapons) {
  selectedWeapons.value = weapons
}

function handleDeploy() {
  if (selectedWeapons.value.length === 0) {
    alert('请至少选择一件兵器！')
    return
  }
  handleStartBattle()
}

function handleStartBattle() {
  isDeploying.value = true
  deployProgress.value = 0

  // 模拟部署进度
  const interval = setInterval(() => {
    deployProgress.value += Math.random() * 15
    if (deployProgress.value >= 99) {
      deployProgress.value = 99
      setTimeout(() => {
        clearInterval(interval)
        isDeploying.value = false
        // 跳转到结果页面
        router.push({
          name: 'challenge-result',
          params: { id: challenge.value.id },
          query: {
            weapons: selectedWeapons.value.map(w => w.name).join(','),
            score: 85
          }
        })
      }, 1000)
    }
  }, 200)
}

function handleResetDeployment() {
  selectedWeapons.value = []
  availableWeapons.value.forEach(weapon => {
    weapon.selected = false
  })
}

function handleCancelDeployment() {
  isDeploying.value = false
  deployProgress.value = 0
}

function goBack() {
  router.back()
}

onMounted(() => {
  // 如果有路由参数，加载对应的挑战
  const challengeId = route.params.id
  if (challengeId) {
    // 这里可以调用API加载挑战详情
    // challengeStore.loadChallengeDetail(challengeId)
  }
})
</script>

<style scoped>
.challenge-detail {
  max-width: 1200px;
  margin: 0 auto;
  padding: 20px 24px 40px;
  background: #f8ecd1;
  min-height: 100vh;
}

/* 返回按钮样式 */
.back-nav {
  margin-bottom: 24px;
}

.back-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 8px 16px;
  background: rgba(255, 255, 255, 0.8);
  border: 1px solid #d4af37;
  border-radius: 20px;
  color: #7a5230;
  font-weight: 600;
  cursor: pointer;
  transition: all 0.3s ease;
}

.back-btn:hover {
  background: #fff;
  transform: translateX(-2px);
}

.back-icon {
  font-size: 16px;
  font-weight: bold;
}

.back-text {
  font-size: 14px;
}

.challenge-header {
  margin-bottom: 40px;
}

.challenge-title {
  font-size: 36px;
  font-weight: 800;
  color: #3b2a1d;
  margin: 0 0 20px 0;
  letter-spacing: 1px;
}

.challenge-meta {
  display: flex;
  gap: 16px;
  flex-wrap: wrap;
  align-items: center;
}

.difficulty-tag {
  padding: 8px 16px;
  border: 2px solid #7a5230;
  background: #7a5230;
  color: white;
  font-weight: 700;
  border-radius: 6px;
  font-size: 14px;
}

.difficulty-tag.中级 {
  border-color: #d4af37;
  background: #d4af37;
  color: #3b2a1d;
}

.difficulty-tag.高级 {
  border-color: #8b4513;
  background: #8b4513;
  color: white;
}

.category-tag, .reward-tag {
  padding: 8px 16px;
  background: #eac24b;
  color: #5a3f2e;
  font-weight: 700;
  border-radius: 6px;
  font-size: 14px;
  display: flex;
  align-items: center;
  gap: 6px;
}

.reward-tag {
  background: #f4e4a6;
  border: 1px solid #d4af37;
}

.flower-icon, .coin-icon {
  font-size: 16px;
}

/* 将军令样式 */
.general-order {
  background: #fffdf6;
  border: 3px solid #d4af37;
  border-radius: 12px;
  padding: 32px;
  margin-bottom: 40px;
  box-shadow: 0 8px 24px rgba(122,82,48,.15);
}

.section-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 24px;
}

.section-header h2 {
  font-size: 28px;
  font-weight: 800;
  color: #3b2a1d;
  margin: 0;
  letter-spacing: 1px;
}

.scroll-icon, .weapon-icon {
  font-size: 28px;
}

.order-content {
  position: relative;
}

.order-text {
  background: #fff9e6;
  border: 2px solid #eac24b;
  border-left: 6px solid #d4af37;
  padding: 24px;
  border-radius: 8px;
  line-height: 1.8;
  font-size: 16px;
  color: #3b2a1d;
  box-shadow: inset 0 2px 4px rgba(212,175,55,.1);
}

/* 兵器库样式 */
.weapon-arsenal {
  background: #fffdf6;
  border: 3px solid #d4af37;
  border-radius: 12px;
  padding: 32px;
  margin-bottom: 40px;
  box-shadow: 0 8px 24px rgba(122,82,48,.15);
}

.arsenal-desc {
  color: #6e5a45;
  font-size: 16px;
  margin: 0 0 32px 0;
  font-style: italic;
}

@media (max-width: 768px) {
  .challenge-detail {
    padding: 20px 16px;
  }

  .challenge-title {
    font-size: 24px;
  }

  .challenge-meta {
    flex-direction: column;
    align-items: flex-start;
  }

  .general-order, .weapon-arsenal {
    padding: 20px;
  }

  .section-header h2 {
    font-size: 20px;
  }
}
</style>