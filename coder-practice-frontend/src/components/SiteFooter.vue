<template>
  <footer class="footer">
    <div class="inner">
      <div class="brand">
        <div class="logo">⚔️</div>
        <div>
          <div class="name">技术练兵场</div>
          <div class="slogan">代码如剑，调试如战</div>
        </div>
      </div>

      <div class="copyright">
        Copyright © 2025 CodeBear  版权所有
        <div class="icp">
          <span class="badge">📄 粤ICP备2025465914号</span>
        </div>
      </div>

      <div class="quote">
        <div class="text">“知己知彼，百战不殆”</div>
        <div class="from">— 孙子兵法</div>
      </div>
    </div>
  </footer>
</template>

<script setup lang="ts">
</script>

<style scoped>
.footer { background: linear-gradient(180deg, #4a2d1d 0%, #3a220f 100%); color: #f7e9c9; padding: 40px 24px; }
.inner { max-width: 1200px; margin: 0 auto; display: grid; grid-template-columns: 1.2fr 1fr 1fr; gap: 24px; align-items: center; }
.brand { display: flex; align-items: center; gap: 12px; }
.logo { font-size: 28px; }
.name { font-size: 24px; font-weight: 800; color: #f5d07a; }
.slogan { opacity: .9; margin-top: 6px; }
.copyright { text-align: center; }
.icp { margin-top: 8px; }
.badge { background: #5b3a23; padding: 8px 12px; border-radius: 8px; display: inline-block; }
.quote { text-align: right; }
.text { color: #f5d07a; font-weight: 800; }
.from { margin-top: 8px; opacity: .9; }
@media (max-width: 900px) { .inner { grid-template-columns: 1fr; text-align: center; }
  .quote { text-align: center; } .brand { justify-content: center; } }
</style>