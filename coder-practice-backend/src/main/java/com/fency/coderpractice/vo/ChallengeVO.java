package com.fency.coderpractice.vo;

import lombok.Data;

import java.math.BigDecimal;

/**
 * 挑战题目视图对象
 */
@Data
public class ChallengeVO {

    private Long id;

    private String title;

    private String description;

    private String difficulty;

    private String category;

    private Integer reward;

    private BigDecimal passRate;

    private Integer totalAttempts;

    private String tags;
}
