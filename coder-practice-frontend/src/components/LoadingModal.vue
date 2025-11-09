<template>
  <div class="loading-modal-overlay" @click.self="handleCancel">
    <div class="loading-modal">
      <div class="loading-header">
        <img src="/banner.png" alt="加载中" class="loading-image" />
        <div class="progress-container">
          <div class="progress-bar">
            <div
              class="progress-fill"
              :style="{ width: progress + '%' }"
            ></div>
          </div>
          <div class="progress-text">{{ Math.round(progress) }}%</div>
        </div>
        <div class="loading-message">将军正在部署中...</div>
      </div>

      <div class="loading-actions">
        <button class="btn-deploying" disabled>
          <span class="btn-icon">▶️</span>
          部署中...
        </button>
        <button class="btn-reset" @click="handleReset">
          <span class="btn-icon">🔄</span>
          重新部署
        </button>
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
const props = defineProps({
  progress: {
    type: Number,
    default: 0
  }
})

const emit = defineEmits(['cancel', 'reset'])

function handleCancel() {
  emit('cancel')
}

function handleReset() {
  emit('reset')
}
</script>

<style scoped>
.loading-modal-overlay {
  position: fixed;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: rgba(0, 0, 0, 0.7);
  display: flex;
  align-items: center;
  justify-content: center;
  z-index: 1000;
  backdrop-filter: blur(4px);
}

.loading-modal {
  background: #f8ecd1;
  border: 3px solid #d4af37;
  border-radius: 16px;
  padding: 40px;
  max-width: 500px;
  width: 90%;
  box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
  text-align: center;
  position: relative;
}

.loading-header {
  margin-bottom: 32px;
}

.loading-image {
  width: 120px;
  height: 80px;
  object-fit: cover;
  border-radius: 8px;
  border: 2px solid #d4af37;
  margin-bottom: 24px;
}

.progress-container {
  margin-bottom: 20px;
}

.progress-bar {
  width: 100%;
  height: 12px;
  background: #e8d6b6;
  border-radius: 6px;
  overflow: hidden;
  border: 1px solid #d4af37;
  margin-bottom: 8px;
}

.progress-fill {
  height: 100%;
  background: linear-gradient(90deg, #d4af37 0%, #eac24b 50%, #d4af37 100%);
  border-radius: 6px;
  transition: width 0.3s ease;
  position: relative;
}

.progress-fill::after {
  content: '';
  position: absolute;
  top: 0;
  left: 0;
  right: 0;
  bottom: 0;
  background: linear-gradient(
    90deg,
    transparent 0%,
    rgba(255,255,255,0.3) 50%,
    transparent 100%
  );
  animation: shimmer 2s infinite;
}

@keyframes shimmer {
  0% { transform: translateX(-100%); }
  100% { transform: translateX(100%); }
}

.progress-text {
  font-size: 24px;
  font-weight: 800;
  color: #3b2a1d;
  letter-spacing: 1px;
}

.loading-message {
  font-size: 18px;
  color: #6e5a45;
  font-weight: 600;
  letter-spacing: 0.5px;
}

.loading-actions {
  display: flex;
  gap: 16px;
  justify-content: center;
  flex-wrap: wrap;
}

.btn-cancel, .btn-reset, .btn-deploying {
  display: flex;
  align-items: center;
  gap: 8px;
  padding: 12px 24px;
  font-size: 16px;
  font-weight: 700;
  border: none;
  border-radius: 8px;
  cursor: pointer;
  transition: all 0.3s ease;
  letter-spacing: 0.5px;
}

.btn-cancel, .btn-deploying {
  background: #8b562f;
  color: #fff;
  box-shadow: 0 4px 0 #6f4425, 0 8px 16px rgba(122,82,48,.25);
}

.btn-cancel:hover, .btn-deploying:hover {
  transform: translateY(-2px);
  filter: brightness(1.1);
}

.btn-deploying:disabled {
  background: #8b562f;
  color: #fff;
  cursor: not-allowed;
  opacity: 0.8;
}

.btn-reset {
  background: #6c757d;
  color: #fff;
  box-shadow: 0 4px 0 #545b62, 0 8px 16px rgba(108,117,125,.25);
}

.btn-reset:hover {
  transform: translateY(-2px);
  filter: brightness(1.1);
}

.btn-icon {
  font-size: 16px;
}

/* 加载动画 */
.loading-modal {
  animation: modalSlideIn 0.3s ease-out;
}

@keyframes modalSlideIn {
  from {
    opacity: 0;
    transform: scale(0.8) translateY(-20px);
  }
  to {
    opacity: 1;
    transform: scale(1) translateY(0);
  }
}

@media (max-width: 768px) {
  .loading-modal {
    padding: 24px;
    margin: 20px;
  }

  .loading-image {
    width: 100px;
    height: 60px;
  }

  .progress-text {
    font-size: 20px;
  }

  .loading-message {
    font-size: 16px;
  }

  .loading-actions {
    flex-direction: column;
    align-items: center;
  }

  .btn-cancel, .btn-reset {
    width: 100%;
    max-width: 200px;
  }
}
</style>