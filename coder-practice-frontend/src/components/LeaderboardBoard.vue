<template>
  <div class="board">
    <div class="board-header">
      <div class="title">
        <span class="icon">⚔️</span>
        <span>群雄逐鹿</span>
        <span class="icon">⚔️</span>
      </div>
      <p class="subtitle">天下英雄，尽在此榜</p>
      <button class="wealth">财富榜</button>
    </div>

    <div class="cols">
      <div class="col">
        <h3 class="col-title">🏛️ 天下英豪</h3>
        <p class="col-sub">第1-10名</p>
        <slot name="top10" />
      </div>
      <div class="col">
        <h3 class="col-title">⚔️ 江湖豪杰</h3>
        <p class="col-sub">第11-20名</p>
        <slot name="mid10" />
      </div>
      <div class="col">
        <h3 class="col-title">☀️ 后起之秀</h3>
        <p class="col-sub">第21-30名</p>
        <slot name="tail10" />
      </div>
    </div>
  </div>
</template>

<script setup lang="ts">
</script>

<style scoped>
.board { background: #fffdf5; border: 2px solid #e5c87a; border-radius: 12px; box-shadow: 0 8px 30px rgba(122,82,48,.15); padding: 24px; position: relative; }
.board-header { display: flex; align-items: center; }
.title { font-size: 28px; font-weight: 800; color: #5a3f2e; display: flex; align-items: center; gap: 12px; }
.subtitle { color: #9a8b74; margin: 6px 0 0 0; }
.wealth { margin-left: auto; background: #f3c736; border: none; border-radius: 20px; padding: 8px 16px; cursor: pointer; }
.cols { display: grid; grid-template-columns: repeat(3, 1fr); gap: 20px; margin-top: 20px; }
.col { background: #fff9e9; border: 2px solid #e5c87a; border-radius: 10px; padding: 16px; min-height: 240px; }
.col-title { margin: 0 0 6px 0; color: #cc9a13; }
.col-sub { margin: 0 0 12px 0; color: #a99168; }
@media (max-width: 900px) { .cols { grid-template-columns: 1fr; } }
</style>