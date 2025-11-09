import request from './request'

export interface Challenge {
  id: number
  title: string
  description?: string
  difficulty: string
  category: string
  reward: number
  passRate?: number
  totalAttempts?: number
  tags?: string
}

export interface ChallengeQuery {
  page?: number
  pageSize?: number
  difficulty?: string
  category?: string
}

/**
 * 获取挑战列表
 */
export function getChallenges(params?: ChallengeQuery) {
  return request({
    url: '/api/challenges',
    method: 'get',
    params,
  })
}

/**
 * 获取挑战详情
 */
export function getChallengeDetail(id: number) {
  return request({
    url: `/api/challenges/${id}`,
    method: 'get',
  })
}
