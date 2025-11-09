package com.fency.coderpractice.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.fency.coderpractice.entity.Leaderboard;
import org.apache.ibatis.annotations.Mapper;

/**
 * 排行榜Mapper
 */
@Mapper
public interface LeaderboardMapper extends BaseMapper<Leaderboard> {
}
