<template>
  <div class="challenge-result">
    <!-- 返回导航 -->
    <div class="back-nav">
      <button class="back-btn" @click="goBack">
        <span class="back-icon">←</span>
        <span class="shield-icon">🛡️</span>
        返回军营
      </button>
    </div>

    <!-- 得分展示 -->
    <div class="score-display">
      <div class="score-header">
        <span class="close-btn" @click="goHome">✕</span>
      </div>
      <div class="score-content">
        <div class="score-number">{{ score }}</div>
        <div class="score-label">征战得分</div>
      </div>
    </div>

    <!-- 将军评价 -->
    <div class="general-evaluation">
      <div class="eval-header">
        <span class="medal-icon">🏅</span>
        <h3>将军评价</h3>
      </div>
      <div class="eval-content">
        <p class="eval-message">{{ evaluationMessage }}</p>
        <div class="reward-display">
          <span class="reward-amount">+{{ reward }} 军俸</span>
          <div class="reward-label">军俸变化</div>
          <div class="current-salary">当前军俸: {{ currentSalary }} 军俸/月</div>
        </div>
      </div>
    </div>

    <!-- 军团建议 -->
    <div class="team-suggestion">
      <div class="suggestion-header">
        <span class="team-icon">🏰</span>
        <h3>军团建议</h3>
      </div>
      <div class="suggestion-content">
        <p>{{ teamSuggestion }}</p>
      </div>
    </div>

    <!-- 战果分析 -->
    <div class="battle-analysis">
      <div class="analysis-header">
        <span class="chart-icon">📊</span>
        <h3>战果分析</h3>
      </div>
      <div class="analysis-content">
        <p>{{ analysisText }}</p>
      </div>
    </div>

    <!-- 正确策略 -->
    <div class="correct-strategy">
      <div class="strategy-header">
        <span class="check-icon">✅</span>
        <h3>正确策略</h3>
      </div>
      <div class="strategy-content">
        <div class="strategy-tags">
          <div
            v-for="strategy in correctStrategies"
            :key="strategy"
            class="strategy-tag"
          >
            <span class="weapon-icon">⚔️</span>
            {{ strategy }}
          </div>
        </div>
      </div>
    </div>

    <!-- 兵法解析 -->
    <div class="strategy-analysis">
      <div class="strategy-analysis-header">
        <span class="scroll-icon">📜</span>
        <h3>兵法解析</h3>
      </div>
      <div class="strategy-analysis-content">
        <h4>微前端架构选型点评</h4>
        <p>{{ strategyAnalysisText }}</p>

        <div class="architecture-diagram">
          <h5>🏗️ 完整架构图</h5>
          <div class="mermaid-placeholder">
            <div class="diagram-content">
              <p><strong>🔍 Mermaid 流程错误</strong></p>
              <p>{{ mermaidError }}</p>
              <h5>问题代码:</h5>
              <pre class="code-block">{{ problemCode }}</pre>
            </div>
          </div>
        </div>

        <div class="supplement-advice">
          <h5>🔍 补充建议</h5>
          <p>{{ supplementAdvice }}</p>
          <ol class="advice-list">
            <li v-for="advice in adviceList" :key="advice">{{ advice }}</li>
          </ol>
        </div>
      </div>
    </div>

    <!-- 实战建议 -->
    <div class="practice-advice">
      <div class="practice-header">
        <span class="bulb-icon">💡</span>
        <h3>实战建议</h3>
      </div>
      <div class="practice-content">
        <ul class="practice-list">
          <li v-for="practice in practiceList" :key="practice">{{ practice }}</li>
        </ul>
        <p class="practice-note">{{ practiceNote }}</p>
      </div>
    </div>

    <!-- 学习路线规划 -->
    <div class="learning-roadmap">
      <div class="roadmap-header">
        <span class="target-icon">🎯</span>
        <h3>学习路线规划</h3>
      </div>
      <div class="roadmap-content">
        <div class="roadmap-step" v-for="(step, index) in learningSteps" :key="index">
          <div class="step-icon" :class="step.status">{{ step.icon }}</div>
          <div class="step-content">
            <h4>{{ step.title }}</h4>
            <p>{{ step.description }}</p>
          </div>
        </div>
        <p class="roadmap-note">{{ roadmapNote }}</p>
      </div>
    </div>

    <!-- 将军选择 -->
    <div class="general-selection">
      <div class="selection-header">
        <span class="general-icon">👨‍💼</span>
        <h3>将军选择</h3>
      </div>
      <div class="selection-content">
        <div class="selected-strategies">
          <div
            v-for="selected in selectedStrategies"
            :key="selected"
            class="selected-tag"
          >
            ✅ {{ selected }}
          </div>
        </div>
      </div>
    </div>

    <!-- 智能推荐相关面试题 -->
    <div class="interview-recommendations">
      <div class="interview-header">
        <span class="interview-icon">📝</span>
        <h3>智能推荐相关面试题</h3>
      </div>
      <div class="interview-content">
        <div
          v-for="question in interviewQuestions"
          :key="question.id"
          class="interview-question"
        >
          <div class="question-header">
            <span class="question-title">{{ question.title }}</span>
            <span class="question-difficulty">{{ question.difficulty }}</span>
          </div>
          <div class="question-details">
            <span class="question-company">🏢 {{ question.company }}</span>
            <span class="question-tags">⚔️ {{ question.tags }}</span>
          </div>
        </div>
      </div>
    </div>

    <!-- 底部操作 -->
    <div class="result-actions">
      <button class="btn-back-home" @click="goHome">
        <span class="btn-icon">🏠</span>
        <span class="btn-text">返回大本营</span>
      </button>
      <button class="btn-view-history" @click="viewHistory">
        <span class="btn-icon">📜</span>
        <span class="btn-text">查看战史</span>
      </button>
      <button class="btn-try-again" @click="tryAgain">
        <span class="btn-icon">⚔️</span>
        <span class="btn-text">再次出征</span>
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'

const route = useRoute()
const router = useRouter()

const score = ref(85)
const reward = ref(2758)
const currentSalary = ref(33401)

const evaluationMessage = computed(() => {
  if (score.value >= 90) return '技艺超群，公司给你都不是问题！'
  if (score.value >= 80) return '技术大佬，公司给你都不是问题！'
  if (score.value >= 70) return '技术不错，继续努力！'
  if (score.value >= 60) return '基础扎实，还需精进！'
  return '需要加强训练，继续学习！'
})

const teamSuggestion = ref('建议投递React宇宙厂、组件帝国等一线大厂')

const analysisText = ref('你的技术选型非常精准，React + TypeScript 是现代企业级前端标配，Module Federation 和 qiankun 的组合也完美契合了微前端的核心诉求。不过遗漏了 single-spa、Webpack 5 这类底层支撑框架，以及一些状态管理和工程化工具，这些虽然不是致命缺陷，但在实际项目中会成为协作和扩展的瓶颈。')

const correctStrategies = ref([
  'React', 'TypeScript', 'Module Federation', 'qiankun', 'single-spa', 'Webpack 5', 'Vite',
  'Micro Frontends', 'Zustand', 'Jotai', 'React Query', 'SWR', 'Nx', 'Turborepo', 'Ant Design'
])

const strategyAnalysisText = ref('你这波操作可以说是相当老练了，四个选项全都命中要害：')

const mermaidError = ref('Parse error on line 10: ... > G G ---> H[状态管理(Zustand/Jotai)] ------ Expecting \'SQE\', \'DOUBLECIRCLEEND\', \'PE\', \'-)\', \'STADIUMEND\', \'SUBROUTINEEND\', \'PIPE\', \'CYLINDEREND\', \'DIAMOND_STOP\', \'TAGEND\', \'TRAPEND\', \'INVTRAPEND\', \'UNICODE_TEXT\', \'TEXT\', \'TAGSTART\', got \'PS\'')

const problemCode = ref(`graph TD
    A[主应用 - React + TS] --> B(qiankun 微前端容器)
    B --> C[子应用注册中心]
    C --> D[React 子应用]
    C --> E[Vue 子应用]
    C --> F[Angular 子应用]
    D --> G[Module Federation 共享组件]
    E --> G
    F --> G
    G --> H[状态管理(Zustand/Jotai)]
    B --> I[权限控制 + 动态路由]
    B --> J[性能监控 + 日志上报]`)

const supplementAdvice = ref('你当前的技术栈已经能够满足大部分场景需求，但如果想打造一个真正"企业级"的平台，下面几个方向值得深入：')

const adviceList = ref([
  'single-spa: qiankun 底层就是它，了解其生命周期有助于排查疑难杂症',
  'Webpack 5 + Vite: Module Federation 的运行环境，熟悉配置和优化技巧很重要',
  '状态管理: Zustand、Jotai 或 React Query/SWR，适合不同规模的状态同步场景',
  '工程化工具链: Nx/Turborepo 可大幅提升多包项目的构建速度和维护体验'
])

const practiceList = ref([
  '在本地尝试搭建一个完整的 Module Federation 示例，体验远程模块加载的过程',
  '用 qiankun 注册至少两个不同技术栈的子应用（比如 Vue 和 React），观察通信机制',
  '引入 Zustand 或 SWR 处理跨应用的数据共享逻辑'
])

const practiceNote = ref('记住一句话：微前端不仅是技术选型的问题，更是组织架构的映射。好的架构能让团队各自为战却步调一致。')

const learningSteps = ref([
  { icon: '✅', title: '补全基础知识', description: '阅读 qiankun 和 Module Federation 的官方文档核心章节', status: 'completed' },
  { icon: '🔨', title: '动手实验', description: '搭建一个"主站+后台管理系统+营销活动页"的三合一 demo', status: 'in-progress' },
  { icon: '🚀', title: '进阶挑战', description: '研究如何通过 Webpack/Vite 实现更细粒度的资源拆分和懒加载', status: 'pending' }
])

const roadmapNote = ref('别急着投简历，先把这套体系跑通一遍，到时候面试官都不在话下。')

const selectedStrategies = ref(['React', 'TypeScript', 'Module Federation', 'qiankun'])

const interviewQuestions = ref([
  {
    id: 1,
    title: 'React微前端架构设计与实战',
    difficulty: '高级',
    company: '字节跳动',
    tags: 'React, 微前端'
  },
  {
    id: 2,
    title: 'Module Federation在企业级项目中的应用场景',
    difficulty: '中级',
    company: '蚂蚁金服',
    tags: 'Webpack, Module Federation'
  },
  {
    id: 3,
    title: 'qiankun微前端框架原理及优劣分析',
    difficulty: '中级',
    company: '阿里云',
    tags: 'qiankun, 微前端'
  },
  {
    id: 4,
    title: 'TypeScript在大型前端项目中的最佳实战',
    difficulty: '中级',
    company: '腾讯IWeb',
    tags: 'TypeScript'
  },
  {
    id: 5,
    title: 'React状态管理方案对比: Redux vs Zustand vs Jotai',
    difficulty: '中级',
    company: '美团前端',
    tags: 'React, 状态管理'
  }
])

function goBack() {
  router.go(-1)
}

function goHome() {
  router.push({ name: 'home' })
}

function viewHistory() {
  router.push({ name: 'challenge-analysis', params: { id: route.params.id } })
}

function tryAgain() {
  router.push({ name: 'challenge-detail', params: { id: route.params.id } })
}

onMounted(() => {
  // 从路由参数获取数据
  const routeScore = route.query.score
  const routeWeapons = route.query.weapons

  if (routeScore) {
    score.value = parseInt(routeScore)
  }

  // 根据得分计算奖励
  if (score.value >= 90) reward.value = 3000
  else if (score.value >= 80) reward.value = 2000
  else if (score.value >= 70) reward.value = 1500
  else if (score.value >= 60) reward.value = 1000
  else reward.value = 500
})
</script>

<style scoped>
.challenge-result {
  min-height: 100vh;
  background: #f8ecd1;
  padding: 20px;
}

.back-nav {
  margin-bottom: 20px;
}

.back-btn {
  display: flex;
  align-items: center;
  gap: 8px;
  background: transparent;
  border: none;
  color: #6e5a45;
  font-size: 16px;
  font-weight: 600;
  cursor: pointer;
  padding: 8px 12px;
  border-radius: 6px;
  transition: all 0.3s ease;
}

.back-btn:hover {
  background: rgba(110, 90, 69, 0.1);
  color: #3b2a1d;
}

.back-icon {
  font-size: 18px;
}

.shield-icon {
  font-size: 16px;
}

/* 得分展示 */
.score-display {
  background: linear-gradient(135deg, #8b562f 0%, #7a5230 100%);
  border-radius: 12px;
  padding: 40px 20px;
  text-align: center;
  color: #fff;
  margin-bottom: 32px;
  position: relative;
  box-shadow: 0 12px 28px rgba(122,82,48,.3);
}

.score-header {
  position: absolute;
  top: 16px;
  right: 16px;
}

.close-btn {
  background: rgba(255,255,255,0.2);
  border: none;
  color: #fff;
  width: 32px;
  height: 32px;
  border-radius: 50%;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 18px;
  font-weight: bold;
  transition: all 0.2s ease;
}

.close-btn:hover {
  background: rgba(255,255,255,0.3);
  transform: scale(1.1);
}

.score-number {
  font-size: 72px;
  font-weight: 800;
  color: #4caf50;
  margin-bottom: 8px;
  text-shadow: 0 4px 8px rgba(0,0,0,0.3);
}

.score-label {
  font-size: 24px;
  font-weight: 600;
  letter-spacing: 2px;
}

/* 将军评价 */
.general-evaluation {
  background: #fffdf6;
  border: 3px solid #d4af37;
  border-radius: 12px;
  padding: 32px;
  margin-bottom: 32px;
  box-shadow: 0 8px 24px rgba(122,82,48,.15);
}

.eval-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 20px;
}

.eval-header h3 {
  font-size: 24px;
  font-weight: 800;
  color: #3b2a1d;
  margin: 0;
  letter-spacing: 1px;
}

.medal-icon {
  font-size: 28px;
}

.eval-message {
  font-size: 18px;
  color: #6e5a45;
  margin: 0 0 24px 0;
  text-align: center;
  font-weight: 600;
}

.reward-display {
  text-align: center;
}

.reward-amount {
  display: block;
  font-size: 48px;
  font-weight: 800;
  color: #4caf50;
  margin-bottom: 8px;
  letter-spacing: 1px;
}

.reward-label {
  font-size: 16px;
  color: #6e5a45;
  margin-bottom: 12px;
  font-weight: 600;
}

.current-salary {
  font-size: 18px;
  color: #d4af37;
  font-weight: 700;
}

/* 军团建议、战果分析等通用样式 */
.team-suggestion, .battle-analysis, .correct-strategy, .strategy-analysis,
.practice-advice, .learning-roadmap, .general-selection, .interview-recommendations {
  background: #fffdf6;
  border: 3px solid #d4af37;
  border-radius: 12px;
  padding: 32px;
  margin-bottom: 32px;
  box-shadow: 0 8px 24px rgba(122,82,48,.15);
}

.suggestion-header, .analysis-header, .strategy-header, .strategy-analysis-header,
.practice-header, .roadmap-header, .selection-header, .interview-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 20px;
}

.suggestion-header h3, .analysis-header h3, .strategy-header h3, .strategy-analysis-header h3,
.practice-header h3, .roadmap-header h3, .selection-header h3, .interview-header h3 {
  font-size: 24px;
  font-weight: 800;
  color: #3b2a1d;
  margin: 0;
  letter-spacing: 1px;
}

.team-icon, .chart-icon, .check-icon, .scroll-icon, .bulb-icon, .target-icon,
.general-icon, .interview-icon {
  font-size: 28px;
}

/* 正确策略标签 */
.strategy-tags {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
}

.strategy-tag {
  background: #4caf50;
  color: #fff;
  padding: 8px 16px;
  border-radius: 20px;
  display: flex;
  align-items: center;
  gap: 6px;
  font-weight: 600;
  font-size: 14px;
}

/* 兵法解析 */
.strategy-analysis-content h4 {
  color: #3b2a1d;
  margin: 0 0 16px 0;
  font-size: 20px;
  font-weight: 700;
}

.architecture-diagram {
  margin: 24px 0;
  padding: 20px;
  background: #f9f9f9;
  border-radius: 8px;
  border: 1px solid #ddd;
}

.architecture-diagram h5 {
  color: #3b2a1d;
  margin: 0 0 12px 0;
  font-size: 16px;
}

.mermaid-placeholder {
  background: #ffe6e6;
  border: 1px solid #ffcccc;
  border-radius: 6px;
  padding: 16px;
}

.diagram-content p {
  margin: 8px 0;
  color: #666;
}

.code-block {
  background: #f4f4f4;
  border: 1px solid #ddd;
  border-radius: 4px;
  padding: 12px;
  font-family: 'Courier New', monospace;
  font-size: 12px;
  color: #333;
  overflow-x: auto;
  white-space: pre-wrap;
}

.supplement-advice h5 {
  color: #3b2a1d;
  margin: 24px 0 12px 0;
  font-size: 16px;
}

.advice-list {
  padding-left: 20px;
  margin: 12px 0;
}

.advice-list li {
  margin-bottom: 8px;
  color: #6e5a45;
  line-height: 1.6;
}

/* 实战建议 */
.practice-list {
  list-style: none;
  padding: 0;
  margin: 16px 0;
}

.practice-list li {
  background: #fff9e6;
  border-left: 4px solid #d4af37;
  padding: 12px 16px;
  margin-bottom: 12px;
  border-radius: 0 6px 6px 0;
}

.practice-note {
  font-style: italic;
  color: #8a6a2e;
  text-align: center;
  margin-top: 20px;
  font-weight: 600;
}

/* 学习路线规划 */
.roadmap-step {
  display: flex;
  align-items: flex-start;
  gap: 16px;
  margin-bottom: 20px;
  padding: 16px;
  background: #fff9e6;
  border-radius: 8px;
  border: 1px solid #eac24b;
}

.step-icon {
  font-size: 24px;
  min-width: 32px;
  text-align: center;
}

.step-icon.completed { color: #4caf50; }
.step-icon.in-progress { color: #ff9800; }
.step-icon.pending { color: #999; }

.step-content h4 {
  margin: 0 0 8px 0;
  color: #3b2a1d;
  font-size: 16px;
}

.step-content p {
  margin: 0;
  color: #6e5a45;
  line-height: 1.5;
}

.roadmap-note {
  font-style: italic;
  color: #8a6a2e;
  text-align: center;
  margin-top: 20px;
  font-weight: 600;
}

/* 将军选择 */
.selected-strategies {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
}

.selected-tag {
  background: #4caf50;
  color: #fff;
  padding: 8px 16px;
  border-radius: 20px;
  font-weight: 600;
  font-size: 14px;
}

/* 智能推荐面试题 */
.interview-question {
  background: #fff;
  border: 1px solid #eac24b;
  border-radius: 8px;
  padding: 16px;
  margin-bottom: 16px;
  transition: all 0.3s ease;
}

.interview-question:hover {
  box-shadow: 0 4px 12px rgba(122,82,48,.1);
  transform: translateY(-1px);
}

.question-header {
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 8px;
}

.question-title {
  font-weight: 700;
  color: #3b2a1d;
  font-size: 16px;
}

.question-difficulty {
  background: #d4af37;
  color: #3b2a1d;
  padding: 4px 12px;
  border-radius: 12px;
  font-size: 12px;
  font-weight: 600;
}

.question-details {
  display: flex;
  gap: 16px;
  flex-wrap: wrap;
}

.question-company, .question-tags {
  color: #6e5a45;
  font-size: 14px;
  display: flex;
  align-items: center;
  gap: 4px;
}

/* 底部操作 */
.result-actions {
  display: flex;
  gap: 16px;
  justify-content: center;
  flex-wrap: wrap;
  max-width: 600px;
  margin: 0 auto;
}

.btn-back-home, .btn-view-history, .btn-try-again {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  padding: 20px 24px;
  border: none;
  border-radius: 12px;
  cursor: pointer;
  transition: all 0.3s ease;
  min-width: 140px;
  font-weight: 700;
}

.btn-back-home {
  background: #8b562f;
  color: #fff;
  box-shadow: 0 6px 0 #6f4425, 0 12px 24px rgba(122,82,48,.25);
}

.btn-view-history {
  background: #6c757d;
  color: #fff;
  box-shadow: 0 6px 0 #545b62, 0 12px 24px rgba(108,117,125,.25);
}

.btn-try-again {
  background: #d4af37;
  color: #3b2a1d;
  box-shadow: 0 6px 0 #b8941f, 0 12px 24px rgba(212,175,55,.25);
}

.btn-back-home:hover, .btn-view-history:hover, .btn-try-again:hover {
  transform: translateY(-2px);
  filter: brightness(1.1);
}

.btn-icon {
  font-size: 24px;
}

.btn-text {
  font-size: 14px;
  letter-spacing: 0.5px;
}

@media (max-width: 768px) {
  .challenge-result {
    padding: 16px;
  }

  .score-display {
    padding: 32px 16px;
  }

  .score-number {
    font-size: 56px;
  }

  .score-label {
    font-size: 20px;
  }

  .general-evaluation, .team-suggestion {
    padding: 20px;
  }

  .eval-header h3, .suggestion-header h3 {
    font-size: 20px;
  }

  .reward-amount {
    font-size: 36px;
  }

  .result-actions {
    flex-direction: column;
    align-items: center;
  }

  .btn-back-home, .btn-view-history, .btn-try-again {
    width: 100%;
    max-width: 280px;
  }
}
</style>