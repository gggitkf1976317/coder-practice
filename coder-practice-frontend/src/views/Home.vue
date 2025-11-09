<template>
  <div class="page">
    <!-- 英雄区 -->
    <section class="hero banner" id="hero">
      <div class="mask"></div>
      <div class="hero-content">
        <h1 class="hero-title">技术练兵如沙场点兵</h1>
        <p class="hero-subtitle">每一段代码都是你的武器，每一次调试都是你的战役</p>
        <button class="btn-primary large" @click="goStart">
          开始攻坚
        </button>
      </div>
    </section>

    <!-- 欢迎面板 -->
    <section class="welcome" id="welcome">
      <div class="welcome-card">
        <h2 class="welcome-title">欢迎归来，将军！</h2>
        <p class="welcome-quote">“兵者，国之大事，死生之地，存亡之道，不可不察也。” - 孙子兵法</p>
        <div class="welcome-stats">
          <div class="stat"><span class="label">当前俸禄：</span><span class="value">文/月</span></div>
          <div class="stat"><span class="label">军中地位：</span><span class="value">技术先锋</span></div>
        </div>
        <div class="seal">⚔️</div>
      </div>
    </section>

    <!-- 排行榜区（三栏） -->
    <section class="leaderboard-section" id="leaderboard">
      <LeaderboardBoard>
        <template #top10>
          <div class="list">
            <div v-for="item in top10" :key="item.rank" class="row">
              <span class="rank">{{ item.rank }}</span>
              <span class="name">{{ item.name }}</span>
              <span class="score">{{ item.score }}</span>
            </div>
          </div>
        </template>
        <template #mid10>
          <div class="list">
            <div v-for="item in mid10" :key="item.rank" class="row">
              <span class="rank">{{ item.rank }}</span>
              <span class="name">{{ item.name }}</span>
              <span class="score">{{ item.score }}</span>
            </div>
          </div>
        </template>
        <template #tail10>
          <div class="list">
            <div v-for="item in tail10" :key="item.rank" class="row">
              <span class="rank">{{ item.rank }}</span>
              <span class="name">{{ item.name }}</span>
              <span class="score">{{ item.score }}</span>
            </div>
          </div>
        </template>
      </LeaderboardBoard>
    </section>

    <!-- 功能营地（两栏样式） -->
    <section class="camp-duo" id="camp">
      <div class="panel">
        <div class="panel-header">
          <span class="icon">🎯</span>
        <h3>攻坚营</h3>
          <button class="chip">新挑战</button>
        </div>
        <p class="panel-desc">基于当前俸禄，AI 参谋长为你定制技术攻坚战役</p>
        <button class="cta" @click="goStart">
          <span class="cta-icon">⚔️</span>
          开始攻坚
        </button>
      </div>
      <div class="panel">
        <div class="panel-header">
          <span class="icon">📜</span>
        <h3>史料馆</h3>
          <button class="chip">回顾</button>
        </div>
        <p class="panel-desc">查阅征战档案，回顾将军的成长轨迹</p>
        <button class="cta" @click="handleHistory">
          <span class="cta-icon">📘</span>
          查阅史料
        </button>
      </div>
    </section>

    <!-- 精选关卡 -->
    <section class="challenges" id="challenges">
      
      <div class="filters">
        <select v-model="selectedDifficulty" @change="applyFilter" class="filter-select">
          <option value="">全部难度</option>
          <option value="初级">初级</option>
          <option value="初级+">初级+</option>
          <option value="中级">中级</option>
          <option value="高级">高级</option>
          <option value="终极">终极</option>
        </select>
        <select v-model="selectedCategory" @change="applyFilter" class="filter-select">
          <option value="">全部分类</option>
          <option value="Java后端开发">Java后端开发</option>
          <option value="前端开发">前端开发</option>
          <option value="后端开发">后端开发</option>
          <option value="AI开发">AI开发</option>
        </select>
      </div>

      <ChallengeList :items="pagedChallenges" v-model:page="page" :pages="totalPages" @start="handleStart" />
    </section>

  </div>
</template>

<script setup lang="ts">
import { onMounted, ref, computed } from 'vue'
import { useRouter, useRoute } from 'vue-router'
import { useChallengeStore } from '../stores/challenge'
import { useLeaderboardStore } from '../stores/leaderboard'
import ChallengeCard from '../components/ChallengeCard.vue'
import ChallengeList from '../components/ChallengeList.vue'
import LeaderboardBoard from '../components/LeaderboardBoard.vue'

const challengeStore = useChallengeStore()
const leaderboardStore = useLeaderboardStore()
const router = useRouter()
const route = useRoute()

const selectedDifficulty = ref('')
const selectedCategory = ref('')
const page = ref(1)
const pageSize = 6

// 三栏展示数据
const top10 = ref<any[]>([])
const mid10 = ref<any[]>([])
const tail10 = ref<any[]>([])

// 关卡数据源与分页
const rawChallenges = ref<any[]>([])
const filteredChallenges = computed(() => {
  return rawChallenges.value.filter(c =>
    (!selectedDifficulty.value || c.difficulty === selectedDifficulty.value) &&
    (!selectedCategory.value || c.category === selectedCategory.value)
  )
})
const totalPages = computed(() => Math.max(1, Math.ceil(filteredChallenges.value.length / pageSize)))
const pagedChallenges = computed(() => {
  const start = (page.value - 1) * pageSize
  return filteredChallenges.value.slice(start, start + pageSize)
})

function splitLeaderboard(list: any[]) {
  const copy = list.slice(0, 30)
  top10.value = copy.slice(0, 10)
  mid10.value = copy.slice(10, 20)
  tail10.value = copy.slice(20, 30)
}

function fallbackLeaderboard() {
  const names = ['百世可乐','newsd','Hugo','Carmela','qwer','嘿鱼.','haha','哈哈哈','小明','Jackson']
  const sample = Array.from({ length: 30 }, (_, i) => ({
    rank: i + 1,
    name: names[i % names.length],
    score: i < 10 ? '1.5万文' : i < 20 ? '1.1万文' : '8,400文'
  }))
  splitLeaderboard(sample)
}

function fallbackChallenges() {
  const demo = [
    '企业级Spring Boot电商平台后端架构设计',
    '电商平台订单服务模块设计',
    '电商平台订单服务架构设计',
    '电商平台订单服务API设计与实现',
  ]
  rawChallenges.value = Array.from({ length: 15 }, (_, i) => ({
    id: i + 1,
    title: demo[i % demo.length],
    description: '某电商公司需要开发一个订单服务模块，要求使用Java技术栈，支持高并发下单请求、订单状态管理、支付回调处理等功能。系统需要具备良好的扩展性，能够支持未来业务增长。',
    difficulty: i % 3 === 0 ? '初级+' : '中级',
    category: 'Java后端开发',
    reward: i % 5 === 0 ? 9200 : 10000,
  }))
}

function scrollToSection(id: string) {
  document.getElementById(id)?.scrollIntoView({ behavior: 'smooth' })
}

function goStart() {
  const token = localStorage.getItem('token')
  if (!token) {
    alert('请先登录')
    router.push({ name: 'login' })
    return
  }
  router.push({ name: 'direction' })
}

async function applyFilter() {
  page.value = 1
}

async function loadChallenges() {
  try {
    await challengeStore.loadChallenges({ page: 1, pageSize: 50 })
    const data = challengeStore.challenges
    rawChallenges.value = data && data.length ? data : []
    if (!rawChallenges.value.length) {
      fallbackChallenges()
    } else if (rawChallenges.value.length < 6) {
      // 为了符合二排展示（6个），不足时用示例补齐
      const need = 6 - rawChallenges.value.length
      const demo = [
        '企业级Spring Boot电商平台后端架构设计',
        '电商平台订单服务模块设计',
        '电商平台订单服务API设计与实现',
      ]
      for (let i = 0; i < need; i++) {
        rawChallenges.value.push({
          id: 1000 + i,
          title: demo[i % demo.length],
          description: '示例关卡：用于补齐展示为两排（开发环境占位）',
          difficulty: i % 2 === 0 ? '中级' : '初级+',
          category: '后端开发',
          reward: i % 2 === 0 ? 10000 : 9200,
        })
      }
    }
  } catch {
    fallbackChallenges()
  }
}

function handleStartChallenge(id: number) {
  alert(`挑战 ${id} 功能开发中...`)
}

function handleAIGenerate() {
  alert('AI 出题功能开发中...')
}

// 开始征战按钮：未登录提示登录，已登录跳转至登录后的“开始攻坚”页（这里跳到 /login 占位）
function handleStart(id: number) {
  const token = localStorage.getItem('token')
  if (!token) {
    alert('请先登录')
    router.push({ name: 'login' })
    return
  }
  // 已登录，跳转到“选择你的技术方向”页面（对应第2~5张图片场景）
  router.push({ name: 'direction' })
}

function handleHistory() {
  alert('史料馆即将上线，敬请期待')
}

onMounted(async () => {
  await Promise.all([
    loadChallenges(),
    leaderboardStore.loadLeaderboard(100).then((res: any) => {
      const data = res?.data || res
      if (!data || data.length === 0) {
        fallbackLeaderboard()
      } else {
        splitLeaderboard(data)
      }
    }).catch(() => fallbackLeaderboard()),
  ])
  // 如果从方向页带着 category 返回，则自动选中并滚到精选关卡
  const cate = (route.query.category as string) || ''
  if (cate) {
    selectedCategory.value = cate
    await applyFilter()
    scrollToSection('challenges')
  }
})
</script>

<style scoped>
.page { display: flex; flex-direction: column; min-height: 100vh; }

/* 英雄区（使用 banner 背景） */
.banner { 
  position: relative; 
  background-image: url('/banner.png');
  background-size: cover; 
  background-position: center; 
  background-repeat: no-repeat;
}
.hero { height: 72vh; display: flex; align-items: center; justify-content: center; color: #fff; text-align: center; }
.mask { position: absolute; inset: 0; background: rgba(0,0,0,.25); }
.hero-content { position: relative; z-index: 1; padding: 0 24px; }
.hero-title { font-size: 56px; font-weight: 800; letter-spacing: 2px; text-shadow: 0 4px 16px rgba(0,0,0,.45); margin: 0 0 16px 0; }
.hero-subtitle { font-size: 20px; opacity: .95; margin: 0 0 28px 0; text-shadow: 0 2px 8px rgba(0,0,0,.35); }
.btn-primary.large { padding: 14px 36px; font-size: 18px; background: #d4af37; color: #333; border: none; border-radius: 10px; box-shadow: 0 8px 18px rgba(212,175,55,.35); cursor: pointer; }
.btn-primary.large:hover { transform: translateY(-2px); filter: brightness(1.03); }

/* 欢迎面板 */
.welcome { background: linear-gradient(180deg, #f8ecd1 0%, #fbf5e6 100%); padding-top: 60px; padding-bottom: 40px; }
.welcome-card { max-width: 1200px; margin: 0 auto; position: relative; background: #fffdf6; border: 3px solid #d4af37; border-radius: 10px; box-shadow: 0 10px 30px rgba(122,82,48,.2); padding: 48px 28px; }
.welcome-title { text-align: center; font-size: 42px; font-weight: 800; color: #3d2a1b; margin: 0 0 24px 0; position: relative; }
.welcome-title::after { content: ''; display: block; width: 160px; height: 4px; background: linear-gradient(90deg, transparent, #d4af37, transparent); margin: 16px auto 0; border-radius: 2px; }
.welcome-quote { text-align: center; color: #6e5a45; font-size: 18px; margin: 12px 0 32px; }
.welcome-stats { display: flex; justify-content: center; gap: 48px; color: #3b2a1d; font-weight: 700; font-size: 20px; }
.stat .label { color: #6e5a45; margin-right: 8px; font-weight: 700; }
.stat .value { color: #2f2a26; }
.seal { position: absolute; left: 50%; bottom: -28px; transform: translateX(-50%); background: #fff; width: 86px; height: 64px; display: flex; align-items: center; justify-content: center; border-radius: 8px; box-shadow: 0 8px 20px rgba(0,0,0,.12); font-size: 34px; }

/* 排行榜列表内部行样式 */
.list { display: flex; flex-direction: column; gap: 12px; }
.row { display: grid; grid-template-columns: 40px 1fr auto; align-items: center; padding: 10px 12px; background: #fff; border: 1px solid #ecd7a3; border-radius: 8px; box-shadow: inset 0 1px 0 #fff; }
.rank { font-weight: 800; color: #8a6a2e; }
.name { color: #3b2a1d; font-weight: 600; }
.score { color: #cc9a13; font-weight: 700; }

/* 两栏功能营地 */
.camp-duo { max-width: 1200px; margin: 0 auto; display: grid; grid-template-columns: repeat(2, 1fr); gap: 28px; }
.panel { background: #fffdf3; border: 3px solid #d5b468; border-radius: 8px; box-shadow: 0 12px 24px rgba(122,82,48,.18); padding: 24px; }
.panel-header { display: flex; align-items: center; gap: 10px; margin-bottom: 18px; }
.panel-header h3 { margin: 0; font-size: 28px; color: #3b2a1d; font-weight: 800; letter-spacing: 1px; }
.panel-header .icon { font-size: 28px; }
.chip { margin-left: auto; background: #eac24b; border: none; color: #5a3f2e; font-weight: 800; border-radius: 6px; padding: 6px 12px; cursor: pointer; }
.panel-desc { color: #6e5a45; margin: 0 0 16px 0; font-size: 18px; }
.cta { width: 100%; display: inline-flex; align-items: center; justify-content: center; gap: 10px; padding: 18px; background: #8b562f; color: #fff; border: none; border-radius: 6px; font-size: 18px; font-weight: 800; box-shadow: 0 6px 0 #6f4425, 0 12px 24px rgba(122,82,48,.25); cursor: pointer; }
.cta:hover { filter: brightness(1.05); transform: translateY(-1px); }

/* 通用区块样式 */
section { padding: 80px 24px; }
.section-header { text-align: center; margin-bottom: 48px; }
.section-title { font-size: 36px; font-weight: bold; color: #333; margin: 0 0 12px 0; }
.section-subtitle { font-size: 16px; color: #999; margin: 0; }

.leaderboard-section { background: linear-gradient(135deg, #fff9e6 0%, #fff 100%); }
.leaderboard-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(320px, 1fr)); gap: 16px; max-width: 1200px; margin: 0 auto; }
.view-more { text-align: center; margin-top: 32px; }
.btn-secondary { padding: 10px 24px; background: var(--brown); color: #fff; border: none; border-radius: 6px; font-size: 14px; cursor: pointer; transition: all .3s; }
.btn-secondary:hover { filter: brightness(1.1); transform: translateY(-2px); }

.challenges { background: #fff; max-width: 1400px; margin: 0 auto; }
.filters { display: flex; gap: 16px; justify-content: center; margin-bottom: 32px; flex-wrap: wrap; }
.filter-select { padding: 10px 16px; border: 1px solid #e8d6b6; border-radius: 6px; font-size: 14px; background: #fff; cursor: pointer; transition: all .3s; }
.filter-select:hover, .filter-select:focus { border-color: #d4af37; outline: none; }
.challenges-grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(320px, 1fr)); gap: 24px; }


.loading, .error, .empty { text-align: center; padding: 48px 24px; font-size: 16px; color: #999; }
.error { color: #e74c3c; }

@media (max-width: 1024px) { .camp-duo { grid-template-columns: 1fr; } }
@media (max-width: 768px) {
  .hero-title { font-size: 34px; }
  .hero-subtitle { font-size: 16px; }
  .welcome-title { font-size: 28px; }
  .welcome-stats { flex-direction: column; gap: 12px; }
  .section-title { font-size: 28px; }
  .challenges-grid, .leaderboard-grid { grid-template-columns: 1fr; }
}
</style>

