import { defineStore } from 'pinia'
import { ref } from 'vue'

export const useUserStore = defineStore('user', () => {
  const isLoggedIn = ref(false)
  const username = ref('')
  const salary = ref(10000)

  function login(name: string) {
    isLoggedIn.value = true
    username.value = name
    // 保存到 localStorage
    localStorage.setItem('isLoggedIn', 'true')
    localStorage.setItem('username', name)
  }

  function logout() {
    isLoggedIn.value = false
    username.value = ''
    salary.value = 10000
    localStorage.removeItem('isLoggedIn')
    localStorage.removeItem('username')
  }

  // 初始化时从 localStorage 恢复状态
  function init() {
    const savedLogin = localStorage.getItem('isLoggedIn')
    const savedUsername = localStorage.getItem('username')
    if (savedLogin === 'true' && savedUsername) {
      isLoggedIn.value = true
      username.value = savedUsername
    }
  }

  return {
    isLoggedIn,
    username,
    salary,
    login,
    logout,
    init
  }
})
