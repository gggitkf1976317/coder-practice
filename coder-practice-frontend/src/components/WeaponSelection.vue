<template>
  <div class="weapon-selection">
    <!-- 技术栈网格 -->
    <div class="tech-grid">
      <!-- 核心技术（棕色选中状态） -->
      <div class="tech-row primary-row">
        <div
          v-for="weapon in primaryWeapons"
          :key="weapon.id"
          class="tech-card primary"
          :class="{ selected: weapon.selected }"
          @click="toggleWeapon(weapon)"
        >
          <div class="tech-icon">🔧</div>
          <span class="tech-name">{{ weapon.name }}</span>
        </div>
      </div>

      <!-- 辅助技术（浅色未选中状态） -->
      <div class="tech-row secondary-row">
        <div
          v-for="weapon in secondaryWeapons"
          :key="weapon.id"
          class="tech-card secondary"
          :class="{ selected: weapon.selected }"
          @click="toggleWeapon(weapon)"
        >
          <div class="tech-icon">🔧</div>
          <span class="tech-name">{{ weapon.name }}</span>
        </div>
      </div>
    </div>

    <!-- 战场部署区域 -->
    <div class="deployment-section" v-if="selectedWeapons.length > 0">
      <div class="deployment-header">
        <div class="deployment-icon">🔷</div>
        <h3 class="deployment-title">战场部署</h3>
      </div>

      <div class="deployment-area">
        <div class="deployed-weapons">
          <div
            v-for="weapon in selectedWeapons"
            :key="weapon.id"
            class="weapon-chip"
          >
            <div class="weapon-icon">🔧</div>
            <span class="weapon-name">{{ weapon.name }}</span>
            <button class="remove-btn" @click="removeWeapon(weapon)">×</button>
          </div>
        </div>
      </div>

      <div class="deployment-actions">
        <button class="btn-start-battle" @click="handleDeploy">
          ⚔️ 开始征战
        </button>
        <button class="btn-reset" @click="handleReset">
          🔄 重新部署
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'

interface Weapon {
  id: number
  name: string
  category: string
  selected: boolean
  type: 'primary' | 'secondary'
}

const props = defineProps<{
  availableWeapons: Weapon[]
}>()

const emit = defineEmits<{
  'weapons-selected': [weapons: Weapon[]]
  'deploy': []
}>()

// 分离主要技术和次要技术
const primaryWeapons = computed(() =>
  props.availableWeapons.filter(w => w.type === 'primary')
)

const secondaryWeapons = computed(() =>
  props.availableWeapons.filter(w => w.type === 'secondary')
)

const selectedWeapons = computed(() =>
  props.availableWeapons.filter(weapon => weapon.selected)
)

function toggleWeapon(weapon: Weapon) {
  weapon.selected = !weapon.selected
  emit('weapons-selected', selectedWeapons.value)
}

function removeWeapon(weapon: Weapon) {
  weapon.selected = false
  emit('weapons-selected', selectedWeapons.value)
}

function handleDeploy() {
  if (selectedWeapons.value.length === 0) {
    alert('请至少选择一件兵器！')
    return
  }
  emit('deploy')
}

function handleReset() {
  props.availableWeapons.forEach(weapon => {
    weapon.selected = false
  })
  emit('weapons-selected', [])
}
</script>

<style scoped>
.weapon-selection {
  width: 100%;
  margin-bottom: 32px;
}

.tech-grid {
  margin-bottom: 32px;
}

.tech-row {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 16px;
  margin-bottom: 16px;
}

.tech-card {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  padding: 16px 20px;
  border: 2px solid #d4af37;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
  background: #fff8dc;
  color: #3b2a1d;
  min-height: 60px;
}

/* 主要技术默认选中棕色 */
.tech-card.primary.selected {
  background: #8b4513;
  color: white;
  border-color: #6b3410;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(139, 69, 19, 0.3);
}

/* 次要技术未选中浅色 */
.tech-card.secondary {
  background: #fff8dc;
  color: #8b7355;
}

.tech-card.secondary.selected {
  background: #8b4513;
  color: white;
  border-color: #6b3410;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(139, 69, 19, 0.3);
}

.tech-card:hover {
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(139, 69, 19, 0.2);
}

.tech-icon {
  font-size: 20px;
}

.tech-name {
  font-weight: 600;
  font-size: 16px;
}

/* 战场部署区域 */
.deployment-section {
  background: #fffef5;
  border: 3px solid #d4af37;
  border-radius: 12px;
  padding: 32px;
  margin-top: 32px;
}

.deployment-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 24px;
  justify-content: center;
}

.deployment-icon {
  font-size: 28px;
}

.deployment-title {
  font-size: 24px;
  font-weight: 800;
  color: #3b2a1d;
  margin: 0;
}

.deployment-area {
  background: #fff;
  border: 2px dashed #d4af37;
  border-radius: 12px;
  padding: 24px;
  margin-bottom: 24px;
  min-height: 100px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.deployed-weapons {
  display: flex;
  flex-wrap: wrap;
  gap: 12px;
  justify-content: center;
}

.weapon-chip {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 12px 16px;
  background: #8b4513;
  color: white;
  border-radius: 25px;
  font-weight: 600;
  font-size: 14px;
}

.weapon-icon {
  font-size: 16px;
}

.weapon-name {
  white-space: nowrap;
}

.remove-btn {
  background: none;
  border: none;
  color: white;
  font-size: 18px;
  cursor: pointer;
  margin-left: 4px;
  padding: 0 4px;
  border-radius: 50%;
  transition: background 0.2s;
  line-height: 1;
}

.remove-btn:hover {
  background: rgba(255, 255, 255, 0.2);
}

.deployment-actions {
  display: flex;
  justify-content: center;
  gap: 16px;
}

.btn-start-battle {
  padding: 16px 32px;
  background: #8b4513;
  color: white;
  border: none;
  border-radius: 8px;
  font-size: 18px;
  font-weight: 700;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 8px;
}

.btn-start-battle:hover {
  background: #6b3410;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(139, 69, 19, 0.3);
}

.btn-reset {
  padding: 16px 32px;
  background: #f8f9fa;
  color: #6c757d;
  border: 2px solid #dee2e6;
  border-radius: 8px;
  font-size: 18px;
  font-weight: 700;
  cursor: pointer;
  transition: all 0.3s ease;
  display: flex;
  align-items: center;
  gap: 8px;
}

.btn-reset:hover {
  background: #e9ecef;
  transform: translateY(-2px);
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
}

@media (max-width: 768px) {
  .tech-row {
    grid-template-columns: repeat(2, 1fr);
  }

  .deployment-actions {
    flex-direction: column;
    align-items: center;
  }

  .btn-start-battle,
  .btn-reset {
    width: 100%;
    max-width: 300px;
  }
}
</style>