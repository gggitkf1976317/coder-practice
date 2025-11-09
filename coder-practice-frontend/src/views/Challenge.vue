<template>
  <section class="challenge">
    <div class="header">
      <div class="info">
        <div class="level-badge">中级</div>
        <div class="category-badge">
          <span class="icon">🌐</span>
          <span class="text">{{ categoryName }}</span>
        </div>
        <div class="salary-target">
          <span class="coin">💰</span>
          <span class="label">目标军饷：</span>
          <span class="amount">10000</span>
          <span class="unit">军饷/月</span>
        </div>
      </div>
    </div>

    <div class="divider"></div>

    <div class="section">
      <div class="section-title">
        <span class="icon">📋</span>
        <span class="text">将军令</span>
      </div>
      <div class="order-box">
        <div class="order-icon">📜</div>
        <div class="order-content">
          {{ challengeOrder }}
        </div>
      </div>
    </div>

    <div class="section">
      <div class="section-title">
        <span class="icon">⚔️</span>
        <span class="text">兵器库</span>
      </div>
      <p class="hint">请选择你认为合适的兵器投入到战场</p>
      <div class="weapons-grid">
        <div
          v-for="weapon in weapons"
          :key="weapon"
          class="weapon-card"
          :class="{ selected: selectedWeapons.includes(weapon) }"
          @click="toggleWeapon(weapon)"
        >
          <div class="weapon-icon">🚀</div>
          <div class="weapon-name">{{ weapon }}</div>
        </div>
      </div>
    </div>

    <div class="section">
      <div class="section-title">
        <span class="icon">🛡️</span>
        <span class="text">战场部署</span>
      </div>
      <div class="deploy-box">
        <div class="deploy-icon">🛡️</div>
        <div class="deploy-text">
          将兵器拖拽到这里部署，或点击兵器进行选择
        </div>
      </div>
    </div>

    <div class="actions">
      <button class="btn primary" @click="startBattle">⚔️ 开始征战</button>
      <button class="btn ghost" @click="resetDeploy">🔄 重新部署</button>
    </div>
  </section>
</template>

<script setup lang="ts">
import { ref, computed, onMounted } from 'vue'
import { useRoute, useRouter } from 'vue-router'

const route = useRoute()
const router = useRouter()

const category = ref(route.query.category as string || '网络运维')
const selectedWeapons = ref<string[]>([])

// 根据不同技术方向显示不同的内容
const categoryMap: Record<string, { name: string; order: string; weapons: string[] }> = {
  '前端开发': {
    name: '前端开发',
    order: '某互联网公司需要开发一个现代化的用户管理系统，要求使用React或Vue框架，实现响应式布局和良好的用户体验。作为前端工程师，你需要选择合适的技术栈来实现这一目标，确保系统的可维护性和性能。',
    weapons: ['React', 'Vue', 'Angular', 'TypeScript', 'Webpack', 'Sass', 'Redux', 'Vite', 'Next.js', 'Nuxt.js', 'Tailwind CSS', 'Ant Design']
  },
  '后端开发': {
    name: '后端开发',
    order: '某互联网公司需要对其核心业务系统进行容器化改造，要求使用Docker和Kubernetes进行部署，并建立完善的监控告警体系。系统需要支持自动扩容、服务发现、负载均衡、日志收集、性能监控等功能。作为后端工程师，你需要选择合适的技术栈来实现这一目标，确保系统的高可用性和可维护性。',
    weapons: ['Java', 'Python', 'Go', 'Spring', 'Django', 'MySQL', 'Redis', 'Kafka', 'MongoDB', 'Elasticsearch', 'RabbitMQ', 'Nginx']
  },
  'Java后端开发': {
    name: 'Java后端开发',
    order: '深度专精Java生态系统，构建企业级应用和微服务架构。需要掌握Spring Boot、Spring Cloud、MyBatis等核心技术，以及MySQL、Redis、RabbitMQ等中间件。',
    weapons: ['Spring Boot', 'Spring Cloud', 'MyBatis', 'JVM', 'MySQL', 'Redis', 'RabbitMQ', 'Dubbo', 'Netty', 'Tomcat', 'Maven', 'Gradle']
  },
  '软件测试': {
    name: '软件测试',
    order: '专注于质量保证和测试策略，确保软件产品的稳定性和可靠性。需要掌握自动化测试、性能测试、安全测试等技术。',
    weapons: ['Selenium', 'JUnit', 'Postman', 'JMeter', 'Cypress', 'Jenkins', 'TestNG', 'Appium', 'LoadRunner', 'SonarQube', 'Git', 'Docker']
  },
  'AI算法': {
    name: 'AI算法',
    order: '专注于人工智能和机器学习技术，构建智能化的解决方案。需要掌握深度学习、自然语言处理、计算机视觉等核心技术。',
    weapons: ['Python', 'TensorFlow', 'PyTorch', 'Scikit-learn', 'NLP', 'Deep Learning', 'Keras', 'Pandas', 'NumPy', 'OpenCV', 'Jupyter', 'CUDA']
  },
  'Unity游戏开发': {
    name: 'Unity游戏开发',
    order: '专注于游戏开发，使用Unity引擎创造精彩的游戏体验。需要掌握C#、游戏设计、3D建模、物理引擎等技术。',
    weapons: ['Unity', 'C#', '游戏设计', '3D建模', 'Shader', '物理引擎', 'UI设计', '动画', '特效', '优化', 'VR', 'AR']
  },
  '网络运维': {
    name: '网络运维',
    order: '某互联网公司需要对其核心业务系统进行容器化改造，要求使用Docker和Kubernetes进行部署，并建立完善的监控告警体系。系统需要支持自动扩容、服务发现、负载均衡、日志收集、性能监控等功能。作为网络运维工程师，你需要选择合适的技术栈来实现这一目标，确保系统的高可用性和可维护性。',
    weapons: ['Docker', 'Kubernetes', 'Prometheus', 'Grafana', 'ELK Stack', 'Nginx', 'HAProxy', 'Ansible', 'Jenkins', 'GitLab CI', 'Zabbix', 'Consul', 'Traefik', 'Fluentd', 'Apache Tomcat', 'WordPress', 'MongoDB', 'CodeCloud', 'RDB', 'MyBatis', 'Struts', 'jQuery', 'Shell脚本', 'Servlet']
  },
  '全栈开发': {
    name: '全栈开发',
    order: '精通前后端技术，能够独立完成完整的Web应用开发。需要掌握前端框架、后端技术、数据库、DevOps等全栈技能。',
    weapons: ['React/Vue', 'Node.js', 'Python', '数据库', 'DevOps', '云服务', 'Docker', 'Kubernetes', 'MongoDB', 'PostgreSQL', 'GraphQL', 'Microservices']
  },
  '小程序': {
    name: '小程序',
    order: '专注于移动端小程序开发，构建轻量级的移动应用。需要掌握微信小程序、支付宝小程序、uni-app等技术。',
    weapons: ['微信小程序', '支付宝小程序', 'uni-app', '跨端开发', '云开发', 'WXML', 'WXSS', 'JavaScript', 'TypeScript', 'Taro', 'mpvue', 'WePY']
  }
}

const categoryName = computed(() => categoryMap[category.value]?.name || category.value)
const challengeOrder = computed(() => categoryMap[category.value]?.order || '请选择你的技术方向后开始挑战')
const weapons = computed(() => categoryMap[category.value]?.weapons || [])

function toggleWeapon(weapon: string) {
  const index = selectedWeapons.value.indexOf(weapon)
  if (index > -1) {
    selectedWeapons.value.splice(index, 1)
  } else {
    selectedWeapons.value.push(weapon)
  }
}

function startBattle() {
  if (selectedWeapons.value.length === 0) {
    alert('请先选择兵器后再开始征战')
    return
  }
  alert(`战役部署中...\n已选择兵器：${selectedWeapons.value.join(', ')}`)
  // 这里可以跳转到具体的挑战页面或开始答题
}

function resetDeploy() {
  selectedWeapons.value = []
}

onMounted(() => {
  // 如果 URL 中有 category 参数，使用它
  if (route.query.category) {
    category.value = route.query.category as string
  }
})
</script>

<style scoped>
.challenge {
  max-width: 1400px;
  margin: 0 auto;
  padding: 40px 20px;
  background: #fffcf2;
  min-height: 100vh;
}

.header {
  margin-bottom: 30px;
}

.info {
  display: flex;
  align-items: center;
  gap: 20px;
  flex-wrap: wrap;
}

.level-badge {
  background: #fffaf0;
  border: 2px solid #8b6f47;
  border-radius: 8px;
  padding: 8px 16px;
  font-weight: 700;
  color: #4a2d1d;
  font-size: 18px;
}

.category-badge {
  display: flex;
  align-items: center;
  gap: 8px;
  background: #fffaf0;
  border: 2px solid #d4af37;
  border-radius: 8px;
  padding: 8px 16px;
  font-weight: 600;
  color: #4a2d1d;
  font-size: 16px;
}

.salary-target {
  display: flex;
  align-items: center;
  gap: 6px;
  background: linear-gradient(135deg, #f0c14b, #d4af37);
  border-radius: 8px;
  padding: 10px 18px;
  font-weight: 700;
  color: #4a2d1d;
  font-size: 16px;
  box-shadow: 0 4px 8px rgba(212, 175, 55, 0.3);
}

.coin { font-size: 20px; }
.amount { font-size: 20px; color: #8b4513; }
.unit { font-size: 14px; }

.divider {
  height: 3px;
  background: linear-gradient(90deg, #d4af37, transparent);
  margin: 30px 0;
}

.section {
  margin-bottom: 40px;
}

.section-title {
  display: flex;
  align-items: center;
  gap: 10px;
  font-size: 24px;
  font-weight: 800;
  color: #4a2d1d;
  margin-bottom: 20px;
}

.section-title .icon { font-size: 28px; }

.order-box {
  background: #fffaf0;
  border: 3px solid #d4af37;
  border-radius: 12px;
  padding: 30px;
  display: flex;
  gap: 20px;
  box-shadow: 0 6px 16px rgba(122, 82, 48, 0.15);
}

.order-icon {
  font-size: 48px;
  flex-shrink: 0;
}

.order-content {
  font-size: 16px;
  line-height: 1.8;
  color: #4a2d1d;
}

.hint {
  color: #7a5230;
  font-style: italic;
  margin-bottom: 20px;
  font-size: 15px;
}

.weapons-grid {
  display: grid;
  grid-template-columns: repeat(auto-fill, minmax(220px, 1fr));
  gap: 16px;
}

.weapon-card {
  background: #fffaf0;
  border: 2px solid #d0b07a;
  border-radius: 8px;
  padding: 20px;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 10px;
  cursor: pointer;
  transition: all 0.3s ease;
}

.weapon-card:hover {
  border-color: #d4af37;
  box-shadow: 0 4px 12px rgba(212, 175, 55, 0.3);
  transform: translateY(-2px);
}

.weapon-card.selected {
  background: linear-gradient(135deg, #fff8dc, #fffaf0);
  border: 3px solid #d4af37;
  box-shadow: 0 6px 16px rgba(212, 175, 55, 0.4);
}

.weapon-icon {
  font-size: 32px;
}

.weapon-name {
  font-size: 16px;
  font-weight: 600;
  color: #4a2d1d;
  text-align: center;
}

.deploy-box {
  background: #fffaf0;
  border: 3px dashed #d4af37;
  border-radius: 12px;
  padding: 60px 40px;
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 16px;
  min-height: 200px;
  justify-content: center;
}

.deploy-icon {
  font-size: 48px;
}

.deploy-text {
  color: #7a5230;
  font-size: 16px;
  font-style: italic;
}

.actions {
  display: flex;
  gap: 20px;
  justify-content: center;
  margin-top: 40px;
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
  gap: 8px;
}

.btn.primary {
  background: linear-gradient(135deg, #d4af37, #b8941f);
  color: #fff;
  box-shadow: 0 6px 16px rgba(212, 175, 55, 0.4);
}

.btn.primary:hover {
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
</style>





