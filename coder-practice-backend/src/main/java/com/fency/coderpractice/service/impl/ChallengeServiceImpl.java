package com.fency.coderpractice.service.impl;

import com.baomidou.mybatisplus.core.conditions.query.LambdaQueryWrapper;
import com.baomidou.mybatisplus.extension.plugins.pagination.Page;
import com.baomidou.mybatisplus.extension.service.impl.ServiceImpl;
import com.fency.coderpractice.entity.Challenge;
import com.fency.coderpractice.mapper.ChallengeMapper;
import com.fency.coderpractice.service.ChallengeService;
import com.fency.coderpractice.vo.ChallengeVO;
import org.springframework.beans.BeanUtils;
import org.springframework.stereotype.Service;

import java.util.List;
import java.util.stream.Collectors;

/**
 * 挑战服务实现类
 */
@Service
public class ChallengeServiceImpl extends ServiceImpl<ChallengeMapper, Challenge> implements ChallengeService {

    @Override
    public List<ChallengeVO> getChallengeList(Integer page, Integer pageSize, String difficulty, String category) {
        try {
            LambdaQueryWrapper<Challenge> wrapper = new LambdaQueryWrapper<>();
            wrapper.eq(Challenge::getStatus, 1);

            if (difficulty != null && !difficulty.isEmpty()) {
                wrapper.eq(Challenge::getDifficulty, difficulty);
            }

            if (category != null && !category.isEmpty()) {
                wrapper.eq(Challenge::getCategory, category);
            }

            wrapper.orderByDesc(Challenge::getCreateTime);

            Page<Challenge> challengePage = new Page<>(page != null ? page : 1, pageSize != null ? pageSize : 10);
            Page<Challenge> result = this.page(challengePage, wrapper);

            return result.getRecords().stream().map(challenge -> {
                ChallengeVO vo = new ChallengeVO();
                BeanUtils.copyProperties(challenge, vo);
                return vo;
            }).collect(Collectors.toList());
        } catch (Exception ex) {
            // 数据库不可用时降级到内置示例，保证开发阶段可用
            return buildFallbackList();
        }
    }

    @Override
    public Challenge getChallengeDetail(Long id) {
        try {
            return this.getById(id);
        } catch (Exception ex) {
            Challenge c = new Challenge();
            c.setId(id);
            c.setTitle("电商平台订单服务模块设计");
            c.setDescription("示例数据：数据库未连接，返回示例挑战");
            c.setDifficulty("中级");
            c.setCategory("后端开发");
            c.setReward(10000);
            return c;
        }
    }

    private List<ChallengeVO> buildFallbackList() {
        List<ChallengeVO> list = List.of(
                buildVo(1L, "企业级Spring Boot电商平台后端架构设计", "中级", "后端开发", 10000),
                buildVo(2L, "电商平台订单服务模块设计", "中级", "Java后端开发", 10000),
                buildVo(3L, "电商平台订单服务API设计与实现", "初级+", "后端开发", 9200)
        );
        return list;
    }

    private ChallengeVO buildVo(Long id, String title, String difficulty, String category, Integer reward) {
        ChallengeVO vo = new ChallengeVO();
        vo.setId(id);
        vo.setTitle(title);
        vo.setDifficulty(difficulty);
        vo.setCategory(category);
        vo.setReward(reward);
        return vo;
    }
}
