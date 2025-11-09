<template>
  <div class="leaderboard-card">
    <div class="rank-badge" :class="`rank-${rank}`">
      <span class="rank-number">{{ rank }}</span>
      <span v-if="badge" class="badge-text">{{ badge }}</span>
    </div>
    <div class="avatar">
      <img v-if="avatarUrl" :src="avatarUrl" :alt="name" />
      <div v-else class="avatar-placeholder">{{ name.charAt(0) }}</div>
    </div>
    <div class="info">
      <div class="name">{{ name }}</div>
      <div class="rank-level">{{ rankLevel }}</div>
    </div>
    <div class="score">
      <span class="score-value">{{ score }}</span>
    </div>
  </div>
</template>

<script setup lang="ts">
defineProps<{
  rank: number
  name: string
  avatarUrl?: string
  rankLevel: string
  score: string
  badge?: string
}>()
</script>

<style scoped>
.leaderboard-card {
  display: flex;
  align-items: center;
  gap: 16px;
  padding: 16px;
  background: #fff;
  border: 1px solid #e8d6b6;
  border-radius: 8px;
  transition: all 0.3s;
}

.leaderboard-card:hover {
  box-shadow: 0 4px 12px rgba(122, 82, 48, 0.1);
  transform: translateY(-2px);
}

.leaderboard-card.rank-1 {
  background: linear-gradient(135deg, #fff9e6 0%, #fff 100%);
  border-color: #d4af37;
}

.rank-badge {
  width: 48px;
  height: 48px;
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  background: #f5f5f5;
  border-radius: 8px;
  font-weight: bold;
}

.rank-badge.rank-1 {
  background: linear-gradient(135deg, #ffd700, #ffed4e);
  color: #7a5230;
}

.rank-badge.rank-2 {
  background: linear-gradient(135deg, #c0c0c0, #e8e8e8);
  color: #5a5a5a;
}

.rank-badge.rank-3 {
  background: linear-gradient(135deg, #cd7f32, #e6a855);
  color: #fff;
}

.rank-number {
  font-size: 20px;
}

.badge-text {
  font-size: 10px;
  margin-top: 2px;
}

.avatar {
  width: 48px;
  height: 48px;
  border-radius: 50%;
  overflow: hidden;
  background: #e8d6b6;
}

.avatar img {
  width: 100%;
  height: 100%;
  object-fit: cover;
}

.avatar-placeholder {
  width: 100%;
  height: 100%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 20px;
  font-weight: bold;
  color: #7a5230;
  background: #f5e6d3;
}

.info {
  flex: 1;
}

.name {
  font-size: 16px;
  font-weight: bold;
  color: #333;
  margin-bottom: 4px;
}

.rank-level {
  font-size: 12px;
  color: #999;
}

.score {
  font-size: 18px;
  font-weight: bold;
  color: #d4af37;
}
</style>
