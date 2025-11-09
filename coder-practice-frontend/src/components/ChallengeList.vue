<template>
  <div class="challenge-board">
    <div class="board-header">
      <div class="title">
        <span class="icon">🏆</span>
        精选关卡
      </div>
    </div>

    <div class="grid">
      <div v-for="item in items" :key="item.id" class="card">
        <div class="card-head">
          <h3 class="card-title">{{ item.title }}</h3>
          <div class="badges">
            <span class="badge level">{{ item.difficulty || '中级' }}</span>
            <span class="badge cate">{{ item.category || '后端开发' }}</span>
          </div>
        </div>
        <p class="desc">{{ item.description || '……' }}</p>
        <div class="meta">
          <span class="reward">💰 {{ (item.reward || 10000).toLocaleString() }} 文</span>
          <button class="start" @click="$emit('start', item.id)">⚔️ 开始征战</button>
        </div>
      </div>
    </div>

    <div class="pager">
      <button class="prev" :disabled="page<=1" @click="$emit('update:page', page-1)">‹ 上一页</button>
      <button v-for="p in pages" :key="p" class="p" :class="{active: p===page}" @click="$emit('update:page', p)">{{ p }}</button>
      <button class="next" :disabled="page>=pages" @click="$emit('update:page', page+1)">下一页 ›</button>
    </div>
  </div>
</template>

<script setup lang="ts">
interface Item { id: number; title: string; description?: string; difficulty?: string; category?: string; reward?: number }
const props = defineProps<{ items: Item[]; page: number; pages: number }>()
</script>

<style scoped>
.challenge-board { background: #fffbe9; border: 2px solid #e6c77a; border-radius: 12px; padding: 20px; box-shadow: 0 12px 28px rgba(122,82,48,.16); }
.board-header { display: flex; align-items: center; margin-bottom: 12px; }
.title { font-size: 26px; font-weight: 800; color: #5a3f2e; display: flex; align-items: center; gap: 8px; }
.grid { display: grid; grid-template-columns: repeat(3, 1fr); gap: 18px; }
.card { background: #fff; border: 1px solid #ead7a6; border-radius: 10px; padding: 16px; display: flex; flex-direction: column; gap: 12px; }
.card-head { display: flex; align-items: start; justify-content: space-between; gap: 12px; }
.card-title { margin: 0; font-size: 20px; color: #3b2a1d; font-weight: 800; }
.badges { display: flex; gap: 8px; }
.badge { padding: 4px 10px; border-radius: 16px; font-size: 12px; background: #fff3cf; color: #a46b09; border: 1px solid #e6c77a; }
.desc { color: #665a46; margin: 0; line-height: 1.6; height: 66px; overflow: hidden; }
.meta { display: flex; align-items: center; justify-content: space-between; }
.reward { color: #d39f10; font-weight: 800; }
.start { background: #8b562f; color: #fff; border: none; border-radius: 6px; padding: 8px 14px; cursor: pointer; }
.pager { display: flex; align-items: center; justify-content: center; gap: 8px; margin-top: 16px; }
.prev,.next,.p { padding: 8px 14px; border: 1px solid #e6c77a; background: #fff; border-radius: 6px; cursor: pointer; }
.p.active { background: #f2c94c; font-weight: 800; }
.prev:disabled,.next:disabled { opacity: .5; cursor: not-allowed; }
@media (max-width: 1024px) { .grid { grid-template-columns: repeat(2, 1fr); } }
@media (max-width: 640px) { .grid { grid-template-columns: 1fr; } }
</style>