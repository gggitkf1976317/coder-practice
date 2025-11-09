package com.fency.coderpractice.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.fency.coderpractice.entity.Leaderboard;
import com.fency.coderpractice.mapper.LeaderboardMapper;
import com.fency.coderpractice.service.LeaderboardService;
import com.fency.coderpractice.vo.LeaderboardVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

/**
 * 排行榜服务实现类
 */
@Service
public class LeaderboardServiceImpl implements LeaderboardService {

    @Autowired
    private LeaderboardMapper leaderboardMapper;

    @Override
    public List<LeaderboardVO> getLeaderboard(Integer limit) {
        try {
            LambdaQueryWrapper<Leaderboard> wrapper = new LambdaQueryWrapper<>();
            wrapper.orderByAsc(Leaderboard::getRankPosition);
            wrapper.last("LIMIT " + (limit != null ? limit : 100));

            List<Leaderboard> leaderboards = leaderboardMapper.selectList(wrapper);

            return leaderboards.stream().map(leaderboard -> {
                LeaderboardVO vo = new LeaderboardVO();
                vo.setRank(leaderboard.getRankPosition());
                vo.setName(leaderboard.getNickname() != null ? leaderboard.getNickname() : leaderboard.getUsername());
                vo.setAvatarUrl(leaderboard.getAvatarUrl());
                vo.setScore(formatScore(leaderboard.getTotalScore()));
                vo.setRankLevel(leaderboard.getRankLevel());
                vo.setBadge(getRankBadge(leaderboard.getRankPosition()));
                return vo;
            }).collect(Collectors.toList());
        } catch (Exception ex) {
            // 数据库没有表或不可用时，回退到示例榜单
            return buildFallback();
        }
    }

    @Override
    public void updateLeaderboard() {
        // 调用存储过程或者自定义SQL更新排行榜
        // 这里简化实现，实际可以通过定时任务调用
    }

    private List<LeaderboardVO> buildFallback() {
        return List.of(
                mock(1, "百世可乐", 15000, "状元"),
                mock(2, "newsd", 13000, "榜眼"),
                mock(3, "Hugo", 11000, "探花"),
                mock(4, "Carmela", 11000, "")
        );
    }

    private LeaderboardVO mock(int rank, String name, int score, String badge) {
        LeaderboardVO vo = new LeaderboardVO();
        vo.setRank(rank);
        vo.setName(name);
        vo.setScore(formatScore(score));
        vo.setBadge(badge);
        vo.setRankLevel(rank <= 10 ? "天下豪杰" : "江湖豪杰");
        return vo;
    }

    private String formatScore(Integer score) {
        if (score == null) return "0文";
        if (score >= 10000) {
            return String.format("%.1f万", score / 10000.0);
        }
        return score + "文";
    }

    private String getRankBadge(Integer rank) {
        if (rank == null) return "";
        switch (rank) {
            case 1: return "状元";
            case 2: return "榜眼";
            case 3: return "探花";
            default: return "";
        }
    }
}
