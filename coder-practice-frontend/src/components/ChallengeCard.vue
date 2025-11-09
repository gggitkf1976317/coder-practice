<template>
  <div class="challenge-card">
    <div class="challenge-header">
      <h3 class="challenge-title">{{ title }}</h3>
      <div class="challenge-tags">
        <span class="tag difficulty" :class="`difficulty-${difficultyClass}`">
          {{ difficulty }}
        </span>
        <span v-if="category" class="tag category">{{ category }}</span>
      </div>
    </div>
    
    <p class="challenge-description">{{ description }}</p>
    
    <div class="challenge-footer">
      <div class="reward">
        <span class="reward-icon">💰</span>
        <span class="reward-value">{{ reward }} 文</span>
      </div>
      <button class="btn-start" @click="$emit('start', id)">
        <span class="btn-icon">⚔️</span>
        开始征战
      </button>
    </div>
  </div>
</template>

<script setup lang="ts">
import { computed } from 'vue'

const props = defineProps<{
  id: number
  title: string
  description?: string
  difficulty: string
  category?: string
  reward: number
}>()

defineEmits<{
  start: [id: number]
}>()

const difficultyClass = computed(() => {
  const map: Record<string, string> = {
    '初级': 'junior',
    '初级+': 'junior-plus',
    '中级': 'medium',
    '高级': 'senior',
    '终极': 'ultimate',
  }
  return map[props.difficulty] || 'medium'
})
</script>

<style scoped>
.challenge-card {
  background: #fff;
  border: 1px solid #e8d6b6;
  border-radius: 8px;
  padding: 20px;
  transition: all 0.3s;
  height: 100%;
  display: flex;
  flex-direction: column;
}

.challenge-card:hover {
  box-shadow: 0 4px 12px rgba(122, 82, 48, 0.15);
  transform: translateY(-4px);
  border-color: #d4af37;
}

.challenge-header {
  margin-bottom: 12px;
}

.challenge-title {
  font-size: 18px;
  font-weight: bold;
  color: #333;
  margin: 0 0 8px 0;
  line-height: 1.4;
}

.challenge-tags {
  display: flex;
  gap: 8px;
  flex-wrap: wrap;
}

.tag {
  display: inline-block;
  padding: 4px 12px;
  border-radius: 4px;
  font-size: 12px;
  font-weight: 500;
}

.tag.difficulty {
  background: #f5e6d3;
  color: #7a5230;
}

.tag.difficulty-junior {
  background: #e8f5e9;
  color: #2e7d32;
}

.tag.difficulty-junior-plus {
  background: #fff3e0;
  color: #f57c00;
}

.tag.difficulty-medium {
  background: #fff9c4;
  color: #f57f17;
}

.tag.difficulty-senior {
  background: #ffebee;
  color: #c62828;
}

.tag.difficulty-ultimate {
  background: #f3e5f5;
  color: #6a1b9a;
}

.tag.category {
  background: #e3f2fd;
  color: #1565c0;
}

.challenge-description {
  flex: 1;
  font-size: 14px;
  line-height: 1.6;
  color: #666;
  margin: 0 0 16px 0;
  overflow: hidden;
  text-overflow: ellipsis;
  display: -webkit-box;
  -webkit-line-clamp: 3;
  -webkit-box-orient: vertical;
}

.challenge-footer {
  display: flex;
  align-items: center;
  justify-content: space-between;
  padding-top: 16px;
  border-top: 1px solid #f0f0f0;
}

.reward {
  display: flex;
  align-items: center;
  gap: 6px;
  font-size: 16px;
  font-weight: bold;
  color: #d4af37;
}

.reward-icon {
  font-size: 18px;
}

.btn-start {
  display: flex;
  align-items: center;
  gap: 6px;
  padding: 8px 16px;
  background: var(--brown);
  color: #fff;
  border: none;
  border-radius: 6px;
  font-size: 14px;
  font-weight: 500;
  cursor: pointer;
  transition: all 0.3s;
}

.btn-start:hover {
  filter: brightness(1.1);
  transform: scale(1.05);
}

.btn-icon {
  font-size: 16px;
}
</style>
