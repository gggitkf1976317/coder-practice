<template>
  <div class="battle-deployment">
    <div class="deployment-header">
      <span class="shield-icon">🛡️</span>
      <h3>战场部署</h3>
    </div>

    <div class="deployment-area">
      <div class="deployment-indicator">🛡️</div>
      <div class="selected-weapons">
        <div
          v-for="weapon in selectedWeapons"
          :key="weapon.id"
          class="deployed-weapon"
        >
          <span class="weapon-icon">⚔️</span>
          <span class="weapon-name">{{ weapon.name }}</span>
          <button class="remove-btn" @click="removeWeapon(weapon)">×</button>
        </div>
      </div>
    </div>

    <div class="deployment-actions">
      <button
        class="btn-start-battle"
        :disabled="selectedWeapons.length === 0"
        @click="handleStartBattle"
      >
        <span class="btn-icon">⚔️</span>
        开始征战
      </button>
      <button
        class="btn-reset-deployment"
        @click="handleResetDeployment"
      >
        <span class="btn-icon">📋</span>
        重新部署
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
const props = defineProps({
  selectedWeapons: {
    type: Array,
    required: true
  }
})

const emit = defineEmits(['start-battle', 'reset-deployment', 'weapon-removed'])

function removeWeapon(weapon) {
  weapon.selected = false
  emit('weapon-removed', weapon)
}

function handleStartBattle() {
  if (props.selectedWeapons.length === 0) {
    alert('请至少选择一件兵器！')
    return
  }
  emit('start-battle')
}

function handleResetDeployment() {
  emit('reset-deployment')
}
</script>

<style scoped>
.battle-deployment {
  background: #fff9e6;
  border: 3px solid #eac24b;
  border-radius: 12px;
  padding: 24px;
  margin-top: 32px;
  box-shadow: 0 8px 24px rgba(234,194,75,.15);
}

.deployment-header {
  display: flex;
  align-items: center;
  gap: 12px;
  margin-bottom: 20px;
}

.deployment-header h3 {
  font-size: 24px;
  font-weight: 800;
  color: #3b2a1d;
  margin: 0;
  letter-spacing: 1px;
}

.shield-icon {
  font-size: 28px;
}

.deployment-area {
  background: #fff;
  border: 2px dashed #d4af37;
  border-radius: 8px;
  padding: 20px;
  margin-bottom: 24px;
  min-height: 120px;
  position: relative;
}

.deployment-indicator {
  position: absolute;
  top: -15px;
  left: 20px;
  background: #f8ecd1;
  padding: 0 8px;
  color: #7a5230;
  font-size: 18px;
}

.selected-weapons {
  display: grid;
  grid-template-columns: repeat(4, 1fr);
  gap: 12px;
  justify-items: center;
}

.deployed-weapon {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  background: #8b562f;
  color: #fff;
  padding: 16px 12px;
  border-radius: 8px;
  border: 2px solid #7a5230;
  box-shadow: 0 4px 12px rgba(122,82,48,.2);
  position: relative;
  transition: all 0.3s ease;
  width: 100%;
  max-width: 120px;
  text-align: center;
}

.deployed-weapon:hover {
  transform: translateY(-2px);
  box-shadow: 0 6px 16px rgba(122,82,48,.3);
}

.weapon-icon {
  font-size: 18px;
}

.weapon-name {
  font-weight: 700;
  font-size: 14px;
  letter-spacing: 0.5px;
}

.remove-btn {
  position: absolute;
  top: -8px;
  right: -8px;
  background: rgba(255,255,255,0.9);
  border: 1px solid #ccc;
  color: #666;
  width: 20px;
  height: 20px;
  border-radius: 50%;
  cursor: pointer;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 14px;
  font-weight: bold;
  transition: all 0.2s ease;
}

.remove-btn:hover {
  background: #fff;
  color: #333;
  transform: scale(1.1);
}

.deployment-actions {
  display: flex;
  gap: 16px;
  justify-content: center;
  flex-wrap: wrap;
}

.btn-start-battle, .btn-reset-deployment {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 16px 32px;
  font-size: 18px;
  font-weight: 700;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
  letter-spacing: 1px;
}

.btn-start-battle {
  background: linear-gradient(135deg, #d4af37 0%, #b8941f 100%);
  color: #fff;
  box-shadow: 0 6px 0 #a08220, 0 12px 24px rgba(212,175,55,.3);
}

.btn-start-battle:hover:not(:disabled) {
  transform: translateY(-2px);
  filter: brightness(1.1);
}

.btn-start-battle:disabled {
  background: #999;
  color: #ccc;
  cursor: not-allowed;
  box-shadow: 0 4px 0 #777, 0 8px 16px rgba(0,0,0,.1);
}

.btn-reset-deployment {
  background: #6c757d;
  color: #fff;
  box-shadow: 0 6px 0 #545b62, 0 12px 24px rgba(108,117,125,.25);
}

.btn-reset-deployment:hover {
  transform: translateY(-2px);
  filter: brightness(1.1);
}

.btn-icon {
  font-size: 20px;
}

/* 空状态样式 */
.deployment-area:empty::before {
  content: '请选择兵器进行部署...';
  position: absolute;
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  color: #999;
  font-style: italic;
  font-size: 16px;
}

@media (max-width: 768px) {
  .battle-deployment {
    padding: 16px;
  }

  .deployment-header h3 {
    font-size: 20px;
  }

  .deployment-area {
    padding: 16px;
    min-height: 100px;
  }

  .selected-weapons {
    grid-template-columns: repeat(2, 1fr);
  }

  .deployed-weapon {
    padding: 12px 8px;
    max-width: none;
  }

  .weapon-name {
    font-size: 12px;
  }

  .deployment-actions {
    flex-direction: column;
    align-items: center;
  }

  .btn-start-battle, .btn-reset-deployment {
    width: 100%;
    max-width: 280px;
  }
}
</style>