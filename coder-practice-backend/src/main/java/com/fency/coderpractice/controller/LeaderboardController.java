package com.fency.coderpractice.controller;

import com.fency.coderpractice.common.Result;
import com.fency.coderpractice.service.LeaderboardService;
import com.fency.coderpractice.vo.LeaderboardVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 排行榜控制器
 */
@RestController
@RequestMapping("/api/leaderboard")
public class LeaderboardController {

    @Autowired
    private LeaderboardService leaderboardService;

    /**
     * 获取排行榜
     */
    @GetMapping
    public Result<List<LeaderboardVO>> getLeaderboard(
            @RequestParam(required = false, defaultValue = "100") Integer limit
    ) {
        List<LeaderboardVO> leaderboard = leaderboardService.getLeaderboard(limit);
        return Result.success(leaderboard);
    }
}
