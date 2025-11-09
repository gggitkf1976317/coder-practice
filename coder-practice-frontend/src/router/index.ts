import { createRouter, createWebHistory, RouteRecordRaw } from 'vue-router'
import Home from '../views/Home.vue'
import Register from '../views/Register.vue'
import Login from '../views/Login.vue'
import Direction from '../views/Direction.vue'
import Loading from '../views/Loading.vue'
import Challenge from '../views/Challenge.vue'
import ChallengeDetail from '../views/ChallengeDetail.vue'
import ChallengeResult from '../views/ChallengeResult.vue'

const routes: RouteRecordRaw[] = [
  { path: '/', name: 'home', component: Home },
  { path: '/register', name: 'register', component: Register },
  { path: '/login', name: 'login', component: Login },
  { path: '/direction', name: 'direction', component: Direction },
  { path: '/loading', name: 'loading', component: Loading },
  { path: '/challenge', name: 'challenge', component: Challenge },
  { path: '/challenge-detail/:id?', name: 'challenge-detail', component: ChallengeDetail },
  { path: '/challenge-result/:id?', name: 'challenge-result', component: ChallengeResult },
]

const router = createRouter({
  history: createWebHistory(),
  routes,
  scrollBehavior(to, from, savedPosition) {
    if (savedPosition) return savedPosition
    return { left: 0, top: 0 }
  },
})

export default router

