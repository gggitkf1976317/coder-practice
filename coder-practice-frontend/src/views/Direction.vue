<template>
  <section class="dir">
    <!-- 状态1: 选择技术方向 -->
    <template v-if="currentView === 'select'">
      <div class="head">
        <h1>选择你的技术方向</h1>
        <p>将军，请选择您要专精的技术领域</p>
        <p class="sub">AI 参谋长将为您定制专属的技术挑战</p>
      </div>

      <div class="chosen" v-if="selected">
        <div class="pill">
          <span class="icon">🗡️</span>
          已择征途：<span class="name">{{ selected }}</span>
          <span class="gear">⚙️</span>
        </div>
      </div>

      <div class="grid">
        <div
          class="card"
          :class="{ selected: selected === item.title }"
          v-for="item in items"
          :key="item.title"
          @click="select(item.title)"
        >
          <div class="icon">{{ item.icon }}</div>
          <h3 class="title">{{ item.title }}</h3>
          <p class="desc">{{ item.desc }}</p>
          <div class="tags">
            <span v-for="t in item.tags" :key="t" class="tag">{{ t }}</span>
          </div>
          <button v-if="selected === item.title" class="picked">✓ 已选择</button>
        </div>
      </div>

      <div class="start">
        <button class="btn" @click="goChallenge">⚔️ 开始挑战</button>
        <button class="btn ghost" @click="goHome">🏠 返回主页</button>
      </div>
    </template>

    <!-- 状态2: 加载动画 -->
    <template v-else-if="currentView === 'loading'">
      <!-- 保留技术方向卡片显示 -->
      <div class="grid">
        <div
          class="card"
          :class="{ selected: selected === item.title }"
          v-for="item in items"
          :key="item.title"
        >
          <div class="icon">{{ item.icon }}</div>
          <h3 class="title">{{ item.title }}</h3>
          <p class="desc">{{ item.desc }}</p>
          <div class="tags">
            <span v-for="t in item.tags" :key="t" class="tag">{{ t }}</span>
          </div>
          <button v-if="selected === item.title" class="picked">✓ 已选择</button>
        </div>
      </div>

      <!-- 加载区域 -->
      <div class="loading-section">
        <div class="loading-title">
          <span class="icon">⚔️</span>
          <span class="text">准备开始挑战</span>
        </div>

        <div class="loading-subtitle">
          已选择 <strong>{{ selected }}</strong> 方向，点击下方按钮开始您的技术挑战之旅
        </div>

        <div class="loading-salary">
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

        <div class="loading-actions">
          <button class="btn primary loading" disabled>
            <span class="icon">▶️</span>
            <span class="text">战役部署中...</span>
          </button>
          <button class="btn ghost" @click="goHome">
            <span class="icon">🏠</span>
            <span class="text">返回主页</span>
          </button>
        </div>
      </div>
    </template>

    <!-- 状态3: 显示挑战详情 -->
    <template v-else-if="currentView === 'challenge'">
      <!-- 返回军营按钮 -->
      <button class="back-button" @click="currentView = 'select'">
        <span class="icon">←</span>
        <span class="icon">🎯</span>
        <span class="text">返回军营</span>
      </button>

      <div class="challenge-page">
        <h1 class="challenge-title">{{ getChallengeData().title }}</h1>

        <div class="challenge-meta">
          <div class="meta-badge level">中级</div>
          <div class="meta-badge category">
            <span class="icon">🎨</span>
            <span>{{ selected }}</span>
          </div>
          <div class="meta-badge salary">
            <span class="icon">💰</span>
            <span class="label">目标军饷：</span>
            <span class="value">10000</span>
            <span class="unit">军饷/月</span>
          </div>
        </div>

        <div class="divider"></div>

        <!-- 将军令 -->
        <div class="challenge-section">
          <div class="section-header">
            <span class="icon">📋</span>
            <span class="text">将军令</span>
          </div>
          <div class="order-card">
            <div class="order-icon">📜</div>
            <div class="order-text">
              {{ getChallengeData().order }}
            </div>
          </div>
        </div>

        <!-- 兵器库 -->
        <div class="challenge-section">
          <div class="section-header">
            <span class="icon">⚔️</span>
            <span class="text">兵器库</span>
          </div>
          <p class="section-hint">请选择你认为合适的兵器投入到战场</p>

          <div class="weapons-grid">
            <div
              v-for="weapon in getChallengeData().weapons"
              :key="weapon"
              class="weapon-item"
              :class="{ selected: selectedWeapons.includes(weapon) }"
              @click="toggleWeapon(weapon)"
            >
              <div class="weapon-icon">🚀</div>
              <div class="weapon-name">{{ weapon }}</div>
            </div>
          </div>
        </div>

        <!-- 战场部署 -->
        <div class="challenge-section">
          <div class="section-header">
            <span class="icon">🎯</span>
            <span class="text">战场部署</span>
          </div>

          <div class="deploy-area">
            <div v-if="selectedWeapons.length === 0" class="deploy-placeholder">
              <span class="icon">🔍</span>
              <span class="text">将兵器拖拽到这里部署，或点击兵器进行选择</span>
            </div>
            <div v-else class="deployed-weapons">
              <div
                v-for="weapon in selectedWeapons"
                :key="weapon"
                class="deployed-weapon"
              >
                <span>{{ weapon }}</span>
                <button class="remove-btn" @click="toggleWeapon(weapon)">✕</button>
              </div>
            </div>
          </div>
        </div>

        <!-- 底部按钮 -->
        <div class="challenge-footer">
          <button class="action-btn primary" @click="showConfirmModal">
            <span class="icon">⚔️</span>
            <span>开始征战</span>
          </button>
          <button class="action-btn secondary" @click="resetWeapons">
            <span class="icon">🔄</span>
            <span>重新部署</span>
          </button>
        </div>
      </div>
    </template>

    <!-- 确认征战模态框 -->
    <div v-if="showModal" class="modal-overlay" @click="closeModal">
      <div class="modal-content" @click.stop>
        <div class="modal-header">
          <h3>localhost:5173 显示</h3>
        </div>
        <div class="modal-body">
          <p class="modal-title">开始征战</p>
          <p class="modal-description">
            选中的兵器：<strong>{{ selectedWeapons.join(', ') }}</strong>
          </p>
        </div>
        <div class="modal-actions">
          <button class="modal-btn confirm" @click="confirmBattle">确定</button>
        </div>
      </div>
    </div>
  </section>
</template>

<script setup lang="ts">
import { useRouter } from 'vue-router'
import { ref } from 'vue'

const router = useRouter()

// 当前视图状态: 'select' | 'loading' | 'challenge'
const currentView = ref<'select' | 'loading' | 'challenge'>('select')
const progress = ref(0)
const loadingMessage = ref('战役部署中...')

const messages = [
  '战役部署中...',
  '参谋长正在制定战术...',
  '正在召集援军...',
  '正在准备兵器...',
  '战术制定完成！'
]

function goChallenge() {
  if (!selected.value) {
    alert('请先选择一个技术方向')
    return
  }
  
  // 切换到加载视图
  currentView.value = 'loading'
  progress.value = 0
  loadingMessage.value = messages[0]
  
  // 开始加载动画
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
      // 等待一小会儿后切换到挑战视图
      setTimeout(() => {
        currentView.value = 'challenge'
      }, 500)
    }
  }, 30) // 30ms * (100/2) = 1.5秒完成
}

function goHome() {
  router.push({ name: 'home' })
}

// 技术方向列表（按截图展示顺序）
const items = ref([
  { title: '前端开发', icon: '🎨', desc: '专注于用户界面设计和交互体验，构建现代化的Web应用', tags: ['React','Vue','Angular','TypeScript','Webpack','Sass'] },
  { title: '后端开发', icon: '⚙️', desc: '关注服务器端逻辑、数据处理和API设计，构建稳定可靠的后端系统', tags: ['Java','Python','Go','Spring','Django','MySQL','Redis'] },
  { title: 'Java后端开发', icon: '☕', desc: '深度专精Java生态系统，构建企业级应用和微服务架构', tags: ['Spring Boot','Spring Cloud','MyBatis','JVM','MySQL','Redis','RabbitMQ'] },
  { title: '软件测试', icon: '🔍', desc: '专注于质量保证和测试策略，确保软件产品的稳定性和可靠性', tags: ['Selenium','JUnit','Postman','JMeter','Cypress','Jenkins'] },
  { title: 'AI算法', icon: '🤖', desc: '专注于人工智能和机器学习技术，构建智能化的解决方案', tags: ['Python','TensorFlow','PyTorch','Scikit-learn','NLP','Deep Learning'] },
  { title: 'Unity游戏开发', icon: '🎮', desc: '专注于游戏开发，使用Unity引擎创造精彩的游戏体验', tags: ['Unity','C#','游戏设计','3D建模','Shader','物理引擎'] },
  { title: '网络运维', icon: '🌐', desc: '专注于系统运维和网络架构，保障服务的稳定运行和高可用性', tags: ['Linux','Docker','Kubernetes','监控','CI/CD','云服务'] },
  { title: '全栈开发', icon: '🚀', desc: '精通前后端技术，能够独立完成完整的Web应用开发', tags: ['React/Vue','Node.js','Python','数据库','DevOps','云服务'] },
  { title: '小程序', icon: '📱', desc: '专注于移动端小程序开发，构建轻量级的移动应用', tags: ['微信小程序','支付宝小程序','uni-app','跨端开发','云开发'] },
])

const selected = ref('')
function select(name: string) {
  selected.value = name
}

// 选中的兵器
const selectedWeapons = ref<string[]>([])
// 模态框状态
const showModal = ref(false)

// 切换兵器选择状态
function toggleWeapon(weapon: string) {
  const index = selectedWeapons.value.indexOf(weapon)
  if (index > -1) {
    selectedWeapons.value.splice(index, 1)
  } else {
    selectedWeapons.value.push(weapon)
  }
}

// 重置兵器选择
function resetWeapons() {
  selectedWeapons.value = []
}

// 显示确认模态框
function showConfirmModal() {
  if (selectedWeapons.value.length === 0) {
    alert('请至少选择一个兵器')
    return
  }
  showModal.value = true
}

// 关闭模态框
function closeModal() {
  showModal.value = false
}

// 确认征战
function confirmBattle() {
  console.log('confirmBattle called', selectedWeapons.value, selected.value)
  showModal.value = false

  // 跳转到挑战详情页面
  router.push({
    name: 'challenge-detail',
    params: { id: '1' },
    query: {
      weapons: selectedWeapons.value.join(','),
      category: selected.value
    }
  }).then(() => {
    console.log('Navigation successful')
  }).catch(error => {
    console.error('Navigation failed:', error)
  })
}

// 根据技术方向获取挑战数据
function getChallengeData() {
  const challenges: Record<string, { title: string; order: string; weapons: string[] }> = {
    '前端开发': {
      title: 'React组件化电商前端应用开发',
      order: '某电商平台需要开发一个新的商品展示页面，要求使用React技术栈实现组件化开发，支持动态数据加载、用户交互动效和响应式布局。页面需包含商品列表、筛选功能、加入购物车等核心功能，同时要求代码结构清晰、易于维护和扩展。',
      weapons: ['React', 'TypeScript', 'React Router', 'Redux Toolkit', 'Axios', 'Styled Components', 'Ant Design', 'Webpack', 'Jest', 'React.lazy', 'CSS Modules', 'Vue.js', 'Angular', 'jQuery', 'Backbone.js', 'RequireJS', 'Gulp', 'Grunt', 'Bootstrap CSS', 'Lodash']
    },
    '后端开发': {
      title: '电商平台订单服务架构设计',
      order: '某电商公司需要重构其订单服务模块，要求支持高并发订单处理、分布式事务一致性、订单状态实时追踪等功能。系统需要与用户服务、商品服务、支付服务等多个微服务进行交互，要求具备良好的扩展性和容错能力。技术栈要求使用主流后端技术，支持容器化部署和监控告警。',
      weapons: ['Spring Boot', 'MySQL', 'Redis', 'RabbitMQ', 'MyBatis', 'Spring Cloud', 'Docker', 'Nginx', 'Prometheus', 'Elasticsearch', 'Kafka', 'MongoDB', 'Hibernate', 'Servlet', 'Struts', 'JSP', 'EJB', 'CodeCloud', 'RDB', 'DDD架构', 'PHP', 'MCP服务', '单体架构', 'Oracle', 'WebSphere']
    },
    'Java后端开发': {
      title: '高并发秒杀系统架构设计',
      order: '某电商平台需要设计一个高并发秒杀系统，要求能够支持每秒10万+的请求量。系统需要解决超卖问题、保证数据一致性，并实现限流、降级、熔断等保护机制。同时需要设计合理的缓存策略和数据库优化方案。',
      weapons: ['Spring Boot', 'Spring Cloud', 'MyBatis Plus', 'Redis', 'RabbitMQ', 'MySQL', 'Sentinel', 'Nacos', 'Seata', 'Dubbo', 'Netty', 'Elasticsearch', 'JVM调优', 'Docker', 'Kubernetes', 'Prometheus', 'Grafana', 'Jenkins', 'Nginx', 'Kafka']
    },
    '软件测试': {
      title: '电商平台自动化测试体系建设',
      order: '某电商平台需要建立完善的自动化测试体系，包括单元测试、接口测试、UI自动化测试和性能测试。要求设计测试用例、搭建测试环境、编写测试脚本，并集成到CI/CD流程中，实现持续测试和质量监控。',
      weapons: ['Selenium', 'JUnit', 'TestNG', 'Postman', 'JMeter', 'Cypress', 'Appium', 'Jenkins', 'Allure', 'Mock.js', 'Pytest', 'Robot Framework', 'Gatling', 'LoadRunner', 'SonarQube', 'Docker', 'Git', 'Maven', 'Gradle', 'Jacoco']
    },
    'AI算法': {
      title: '智能推荐系统算法设计',
      order: '某视频平台需要设计一套智能推荐系统，要求基于用户行为数据、内容特征和协同过滤算法，为用户推荐个性化内容。系统需要支持实时推荐、冷启动处理，并能够持续优化推荐效果。',
      weapons: ['Python', 'TensorFlow', 'PyTorch', 'Scikit-learn', 'Pandas', 'NumPy', 'Keras', 'XGBoost', 'LightGBM', 'FastAPI', 'Jupyter', 'MLflow', 'Docker', 'Redis', 'MySQL', 'Elasticsearch', 'Spark', 'Hadoop', 'NLTK', 'OpenCV']
    },
    'Unity游戏开发': {
      title: '3D动作冒险游戏开发',
      order: '某游戏公司需要开发一款3D动作冒险游戏，要求实现角色控制、战斗系统、关卡设计、AI敌人、粒子特效等功能。游戏需要优化性能、支持多平台发布，并实现完善的UI系统和音效系统。',
      weapons: ['Unity', 'C#', 'Shader Graph', 'Animator', 'NavMesh', 'Particle System', 'Post Processing', 'Cinemachine', 'TextMeshPro', 'Input System', 'Physics', 'Audio Mixer', 'Addressables', 'DOTween', 'Photon', 'Mirror', 'Git', 'Blender', 'Maya', 'Spine']
    },
    '网络运维': {
      title: '企业级容器化部署与监控系统设计',
      order: '某互联网公司需要对其核心业务系统进行容器化改造，要求使用Docker和Kubernetes实现应用的自动化部署、弹性伸缩和高可用性保障。同时需要搭建完善的监控体系，包括系统性能监控、日志收集分析、告警机制等。要求能够支持数百台服务器的集群管理，具备故障自动恢复能力和可视化运维界面。',
      weapons: ['Docker', 'Kubernetes', 'Prometheus', 'Grafana', 'ELK Stack', 'Ansible', 'Jenkins', 'Nginx', 'HAProxy', 'Zabbix', 'Shell脚本', 'GitLab CI', 'Docker Swarm', 'Apache HTTP Server', 'Tomcat', 'IIS', 'Subversion', 'Servlet', 'Struts', 'WebLogic']
    },
    '全栈开发': {
      title: '社交媒体平台全栈开发',
      order: '某创业公司需要开发一个社交媒体平台，要求实现用户注册登录、发布动态、评论点赞、关注系统、消息推送等功能。前端需要实现响应式设计，后端需要设计RESTful API，并实现数据库设计、缓存策略和文件存储。',
      weapons: ['React', 'Vue.js', 'Node.js', 'Express', 'Koa', 'MongoDB', 'Redis', 'MySQL', 'WebSocket', 'AWS S3', 'Docker', 'Nginx', 'TypeScript', 'Vite', 'Pinia', 'Axios', 'JWT', 'Socket.io', 'Multer', 'PM2']
    },
    '小程序': {
      title: '外卖点餐小程序开发',
      order: '某餐饮连锁企业需要开发一款外卖点餐小程序，要求实现商家展示、菜品浏览、购物车、下单支付、订单管理、配送跟踪等功能。小程序需要支持微信支付、定位服务，并实现良好的用户体验和性能优化。',
      weapons: ['微信小程序', 'uni-app', 'Taro', 'Vant Weapp', '微信支付', '腾讯地图', '云开发', 'Pinia', 'Vuex', 'TypeScript', 'WXML', 'WXSS', 'WXS', 'npm', 'ESLint', 'Prettier', 'Git', 'WebSocket', '分包加载', '骨架屏']
    }
  }

  return challenges[selected.value] || challenges['网络运维']
}
</script>

<style scoped>
.dir { background: #fbf5e6; min-height: calc(100vh - 64px); padding: 24px 0 60px; }
.head { text-align: center; margin: 24px 0; }
.head h1 { font-size: 48px; margin: 0 0 8px; }
.head p { margin: 6px 0; color: #7b6a56; }
.head .sub { color: #bd8a1b; font-weight: 700; }

.chosen { display: flex; justify-content: center; margin: 10px 0 18px; }
.pill { background: #f4e4b9; color: #8a6a2e; padding: 10px 18px; border-radius: 28px; box-shadow: 0 2px 0 #d8c38f; display: inline-flex; align-items: center; gap: 10px; }
.pill .icon { font-size: 18px; }
.pill .gear { margin-left: 6px; }

.grid { max-width: 1200px; margin: 0 auto; display: grid; grid-template-columns: repeat(3, 1fr); gap: 18px; }
.card { position: relative; background: #fffaf0; border: 1px solid #d0b07a; border-radius: 12px; padding: 20px; box-shadow: 0 6px 18px rgba(122,82,48,.15); cursor: pointer; }
.card .icon { font-size: 40px; }
.card .title { font-size: 26px; margin: 10px 0; }
.card .desc { color: #6f5e48; min-height: 56px; }
.tags { display: flex; flex-wrap: wrap; gap: 8px; margin-top: 12px; }
.tag { background: #f3e1ba; padding: 6px 10px; border-radius: 16px; font-size: 12px; }
.card.selected { outline: 4px solid #e0b84a; }
.picked { position: absolute; top: 10px; right: 10px; background: #e0b84a; border: none; color: #5a3f2e; padding: 6px 10px; border-radius: 16px; font-weight: 800; }

.start { max-width: 1200px; margin: 24px auto 0; display: flex; gap: 16px; justify-content: center; align-items: center; }
.btn { padding: 14px 28px; border: none; border-radius: 8px; background: linear-gradient(135deg, #d4af37, #b8870b); color: #fff; font-size: 18px; font-weight: 800; box-shadow: 0 6px 0 #8a6c14; cursor: pointer; }
.btn.ghost { background: #fff; color: #5a3f2e; border: 1px solid #d0b07a; box-shadow: none; }
.btn:disabled { opacity: 0.6; cursor: not-allowed; }

/* 加载视图样式 */
.loading-section {
  max-width: 1200px;
  margin: 30px auto 0;
  text-align: center;
  background: #fffaf0;
  border: 3px solid #d4af37;
  border-radius: 12px;
  padding: 30px;
  box-shadow: 0 6px 20px rgba(122, 82, 48, 0.15);
}

.loading-title {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 10px;
  font-size: 28px;
  font-weight: 800;
  color: #4a2d1d;
  margin-bottom: 12px;
}

.loading-title .icon {
  font-size: 32px;
}

.loading-subtitle {
  font-size: 16px;
  color: #7a5230;
  margin-bottom: 20px;
  line-height: 1.5;
}

.loading-subtitle strong {
  color: #d4af37;
  font-weight: 700;
}

.loading-salary {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  background: linear-gradient(135deg, #f0c14b, #d4af37);
  padding: 8px 16px;
  border-radius: 6px;
  font-weight: 700;
  color: #4a2d1d;
  font-size: 16px;
  box-shadow: 0 3px 8px rgba(212, 175, 55, 0.3);
  margin-bottom: 30px;
}

.loading-salary .amount {
  font-size: 20px;
  color: #8b4513;
}

.loading-box {
  background: #fffaf0;
  border: 3px solid #d4af37;
  border-radius: 10px;
  padding: 40px 35px;
  margin-bottom: 30px;
  box-shadow: 0 4px 16px rgba(122, 82, 48, 0.15);
}

.progress-bar {
  width: 100%;
  height: 20px;
  background: #e8d6b6;
  border-radius: 10px;
  overflow: hidden;
  margin-bottom: 16px;
  box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.1);
}

.progress-fill {
  height: 100%;
  background: linear-gradient(90deg, #d4af37, #f0c14b);
  border-radius: 10px;
  transition: width 0.3s ease;
  box-shadow: 0 2px 6px rgba(212, 175, 55, 0.5);
}

.progress-text {
  font-size: 28px;
  font-weight: 800;
  color: #4a2d1d;
  margin-bottom: 12px;
}

.loading-message {
  font-size: 16px;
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

.loading-actions {
  display: flex;
  gap: 20px;
  justify-content: center;
}

.btn.primary {
  display: flex;
  align-items: center;
  gap: 10px;
}

.btn .icon {
  font-size: 20px;
}

/* 返回军营按钮 */
.back-button {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  background: #fff;
  border: 2px solid #d0b07a;
  border-radius: 8px;
  padding: 10px 20px;
  font-size: 16px;
  font-weight: 600;
  color: #5a3f2e;
  cursor: pointer;
  margin-bottom: 20px;
  transition: all 0.3s ease;
  box-shadow: 0 2px 6px rgba(122, 82, 48, 0.1);
}

.back-button:hover {
  background: #f9f5eb;
  border-color: #d4af37;
  box-shadow: 0 4px 10px rgba(122, 82, 48, 0.15);
  transform: translateX(-2px);
}

.back-button .icon {
  font-size: 18px;
}

/* 挑战详情页样式 */
.challenge-page {
  max-width: 1400px;
  margin: 0 auto;
  background: #fffbf0;
  border: 4px solid #d4af37;
  border-radius: 16px;
  padding: 40px;
  box-shadow: 0 8px 24px rgba(122, 82, 48, 0.2);
}

.challenge-title {
  font-size: 36px;
  color: #4a2d1d;
  margin: 0 0 20px 0;
  text-align: left;
}

.challenge-meta {
  display: flex;
  gap: 16px;
  align-items: center;
  margin-bottom: 20px;
}

.meta-badge {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 8px 16px;
  border-radius: 20px;
  font-size: 15px;
  font-weight: 600;
}

.meta-badge.level {
  background: #fff;
  border: 2px solid #4a2d1d;
  color: #4a2d1d;
}

.meta-badge.category {
  background: linear-gradient(135deg, #f0d9a8, #e0c894);
  color: #4a2d1d;
}

.meta-badge.salary {
  background: linear-gradient(135deg, #ffe8b8, #ffd98a);
  color: #4a2d1d;
}

.meta-badge .icon {
  font-size: 18px;
}

.meta-badge.salary .value {
  font-size: 18px;
  font-weight: 800;
}

.divider {
  height: 2px;
  background: linear-gradient(to right, transparent, #d4af37, transparent);
  margin: 20px 0 30px 0;
}

.challenge-section {
  margin-bottom: 40px;
}

.section-header {
  display: flex;
  align-items: center;
  gap: 10px;
  font-size: 24px;
  font-weight: 800;
  color: #4a2d1d;
  margin-bottom: 16px;
}

.section-header .icon {
  font-size: 28px;
}

.section-hint {
  color: #7a5230;
  font-size: 15px;
  font-style: italic;
  margin: 0 0 16px 0;
}

.order-card {
  background: #fffaf5;
  border: 3px solid #c9a870;
  border-radius: 12px;
  padding: 24px;
  display: flex;
  gap: 16px;
  align-items: flex-start;
  box-shadow: 0 4px 12px rgba(122, 82, 48, 0.1);
}

.order-icon {
  font-size: 32px;
  flex-shrink: 0;
}

.order-text {
  flex: 1;
  color: #4a2d1d;
  font-size: 16px;
  line-height: 1.8;
}

.weapons-grid {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
}

.weapon-item {
  background: #fffdf8;
  border: 2px solid #c9a870;
  border-radius: 10px;
  padding: 20px;
  text-align: center;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 2px 8px rgba(122, 82, 48, 0.08);
}

.weapon-item:hover {
  border-color: #d4af37;
  box-shadow: 0 4px 12px rgba(212, 175, 55, 0.2);
  transform: translateY(-2px);
}

.weapon-item.selected {
  border-color: #d4af37;
  background: linear-gradient(135deg, #fff9e6, #fff4d4);
  border-width: 3px;
  box-shadow: 0 4px 16px rgba(212, 175, 55, 0.3);
}

.weapon-icon {
  font-size: 36px;
  margin-bottom: 8px;
}

.weapon-name {
  color: #4a2d1d;
  font-size: 15px;
  font-weight: 600;
}

.deploy-area {
  background: #fffdf8;
  border: 3px dashed #c9a870;
  border-radius: 12px;
  padding: 40px;
  min-height: 160px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.deploy-placeholder {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 12px;
  color: #8a6a4e;
  font-size: 16px;
}

.deploy-placeholder .icon {
  font-size: 40px;
}

.deployed-weapons {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  width: 100%;
}

.deployed-weapon {
  display: inline-flex;
  align-items: center;
  gap: 8px;
  background: linear-gradient(135deg, #fff9e6, #ffedc4);
  border: 2px solid #d4af37;
  border-radius: 20px;
  padding: 8px 16px;
  font-size: 15px;
  font-weight: 600;
  color: #4a2d1d;
}

.remove-btn {
  background: #c9a870;
  border: none;
  color: #fff;
  border-radius: 50%;
  width: 20px;
  height: 20px;
  display: flex;
  align-items: center;
  justify-content: center;
  cursor: pointer;
  font-size: 14px;
  line-height: 1;
  transition: background 0.2s;
}

.remove-btn:hover {
  background: #a88a5d;
}

.challenge-footer {
  display: flex;
  gap: 16px;
  justify-content: center;
  margin-top: 40px;
  padding-top: 30px;
  border-top: 2px solid #e8d6b6;
}

.action-btn {
  display: inline-flex;
  align-items: center;
  gap: 10px;
  padding: 14px 32px;
  border: none;
  border-radius: 8px;
  font-size: 18px;
  font-weight: 800;
  cursor: pointer;
  transition: all 0.3s ease;
}

.action-btn.primary {
  background: linear-gradient(135deg, #8b5a2b, #6d4524);
  color: #fff;
  box-shadow: 0 6px 0 #4a2d1d;
}

.action-btn.primary:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 0 #4a2d1d;
}

.action-btn.primary:active {
  transform: translateY(2px);
  box-shadow: 0 2px 0 #4a2d1d;
}

.action-btn.secondary {
  background: linear-gradient(135deg, #6ba3d4, #4a8bc2);
  color: #fff;
  box-shadow: 0 6px 0 #2e5f8d;
}

.action-btn.secondary:hover {
  transform: translateY(-2px);
  box-shadow: 0 8px 0 #2e5f8d;
}

.action-btn.secondary:active {
  transform: translateY(2px);
  box-shadow: 0 2px 0 #2e5f8d;
}

.action-btn .icon {
  font-size: 20px;
}

/* 确认征战模态框样式 */
.modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.6);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
}

.modal-content {
  background: #fff;
  border-radius: 8px;
  padding: 0;
  min-width: 320px;
  max-width: 500px;
  box-shadow: 0 8px 32px rgba(0, 0, 0, 0.3);
}

.modal-header {
  background: #f5f5f5;
  padding: 12px 20px;
  border-bottom: 1px solid #e0e0e0;
  border-radius: 8px 8px 0 0;
}

.modal-header h3 {
  margin: 0;
  font-size: 14px;
  font-weight: 600;
  color: #333;
}

.modal-body {
  padding: 24px 20px;
}

.modal-title {
  font-size: 18px;
  font-weight: 600;
  color: #333;
  margin: 0 0 12px 0;
}

.modal-description {
  font-size: 14px;
  color: #666;
  line-height: 1.5;
  margin: 0;
}

.modal-description strong {
  color: #333;
  font-weight: 600;
}

.modal-actions {
  padding: 16px 20px;
  border-top: 1px solid #e0e0e0;
  display: flex;
  justify-content: flex-end;
  gap: 12px;
}

.modal-btn {
  padding: 8px 20px;
  border: none;
  border-radius: 4px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.2s ease;
}

.modal-btn.confirm {
  background: #007bff;
  color: #fff;
}

.modal-btn.confirm:hover {
  background: #0056b3;
}

.modal-btn.cancel {
  background: #6c757d;
  color: #fff;
}

.modal-btn.cancel:hover {
  background: #545b62;
}

@media (max-width: 1024px) { 
  .grid { grid-template-columns: 1fr; padding: 0 16px; }
  .weapons-grid { grid-template-columns: repeat(2, 1fr); }
  .challenge-page { padding: 24px; }
}
</style>