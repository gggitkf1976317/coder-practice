import request from './request'

export interface LeaderboardItem {
  rank: number
  name: string
  avatarUrl?: string
  score: string
  rankLevel: string
  badge?: string
}

/**
 * 获取排行榜
 */
export function getLeaderboard(limit = 100) {
  return request({
    url: '/api/leaderboard',
    method: 'get',
    params: { limit },
  })
}
