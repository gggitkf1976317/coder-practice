import { defineStore } from 'pinia'
import { ref } from 'vue'
import { getChallenges, type Challenge } from '../api/challenge'

export const useChallengeStore = defineStore('challenge', () => {
  const challenges = ref<Challenge[]>([])
  const loading = ref(false)
  const error = ref<string | null>(null)

  /**
   * 加载挑战列表
   */
  async function loadChallenges(params?: any) {
    loading.value = true
    error.value = null
    
    try {
      const res = await getChallenges(params)
      challenges.value = res.data || []
    } catch (e: any) {
      error.value = e.message || '加载失败'
      console.error('加载挑战列表失败:', e)
    } finally {
      loading.value = false
    }
  }

  return {
    challenges,
    loading,
    error,
    loadChallenges,
  }
})
