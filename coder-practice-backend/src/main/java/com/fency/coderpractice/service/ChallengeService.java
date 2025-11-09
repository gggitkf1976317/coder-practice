package com.fency.coderpractice.service;

import com.baomidou.mybatisplus.extension.service.IService;
import com.fency.coderpractice.entity.Challenge;
import com.fency.coderpractice.vo.ChallengeVO;

import java.util.List;

/**
 * 挑战服务接口
 */
public interface ChallengeService extends IService<Challenge> {

    /**
     * 获取挑战列表
     */
    List<ChallengeVO> getChallengeList(Integer page, Integer pageSize, String difficulty, String category);

    /**
     * 获取挑战详情
     */
    Challenge getChallengeDetail(Long id);
}
