package com.fency.coderpractice.service;

import com.fency.coderpractice.vo.LeaderboardVO;

import java.util.List;

/**
 * 排行榜服务接口
 */
public interface LeaderboardService {

    /**
     * 获取排行榜
     */
    List<LeaderboardVO> getLeaderboard(Integer limit);

    /**
     * 更新排行榜
     */
    void updateLeaderboard();
}
