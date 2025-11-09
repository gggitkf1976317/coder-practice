package com.fency.coderpractice.controller;

import com.fency.coderpractice.common.Result;
import com.fency.coderpractice.entity.Challenge;
import com.fency.coderpractice.service.ChallengeService;
import com.fency.coderpractice.vo.ChallengeVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.web.bind.annotation.*;

import java.util.List;

/**
 * 挑战控制器
 */
@RestController
@RequestMapping("/api/challenges")
public class ChallengeController {

    @Autowired
    private ChallengeService challengeService;

    /**
     * 获取挑战列表
     */
    @GetMapping
    public Result<List<ChallengeVO>> getChallenges(
            @RequestParam(required = false) Integer page,
            @RequestParam(required = false) Integer pageSize,
            @RequestParam(required = false) String difficulty,
            @RequestParam(required = false) String category
    ) {
        List<ChallengeVO> challenges = challengeService.getChallengeList(page, pageSize, difficulty, category);
        return Result.success(challenges);
    }

    /**
     * 获取挑战详情
     */
    @GetMapping("/{id}")
    public Result<Challenge> getChallengeDetail(@PathVariable Long id) {
        Challenge challenge = challengeService.getChallengeDetail(id);
        if (challenge == null) {
            return Result.error(404, "挑战不存在");
        }
        return Result.success(challenge);
    }
}
