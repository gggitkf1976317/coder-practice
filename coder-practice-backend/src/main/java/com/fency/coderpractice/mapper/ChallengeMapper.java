package com.fency.coderpractice.mapper;

import com.baomidou.mybatisplus.core.mapper.BaseMapper;
import com.fency.coderpractice.entity.Challenge;
import org.apache.ibatis.annotations.Mapper;

/**
 * 挑战Mapper
 */
@Mapper
public interface ChallengeMapper extends BaseMapper<Challenge> {
}
