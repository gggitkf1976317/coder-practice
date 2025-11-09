import { defineStore } from 'pinia'
import { ref } from 'vue'
import { getLeaderboard, type LeaderboardItem } from '../api/leaderboard'

export const useLeaderboardStore = defineStore('leaderboard', () => {
  const leaderboard = ref<LeaderboardItem[]>([])
  const loading = ref(false)
  const error = ref<string | null>(null)

  /**
   * 加载排行榜
   */
  async function loadLeaderboard(limit = 100) {
    loading.value = true
    error.value = null
    
    try {
      const res = await getLeaderboard(limit)
      leaderboard.value = res.data || []
    } catch (e: any) {
      error.value = e.message || '加载失败'
      console.error('加载排行榜失败:', e)
    } finally {
      loading.value = false
    }
  }

  /**
   * 获取前N名
   */
  function getTopN(n: number) {
    return leaderboard.value.slice(0, n)
  }

  return {
    leaderboard,
    loading,
    error,
    loadLeaderboard,
    getTopN,
  }
})
