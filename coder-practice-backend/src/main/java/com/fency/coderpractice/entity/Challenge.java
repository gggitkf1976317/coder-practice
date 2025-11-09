package com.fency.coderpractice.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.math.BigDecimal;
import java.time.LocalDateTime;

/**
 * 挑战题目实体类
 */
@Data
@TableName("challenge")
public class Challenge {

    @TableId(type = IdType.AUTO)
    private Long id;

    private String title;

    private String description;

    private String content;

    private String difficulty;

    private String category;

    private Integer reward;

    private BigDecimal passRate;

    private Integer totalAttempts;

    private Integer totalPassed;

    private String testCases;

    private String hints;

    private String tags;

    private Integer isAiGenerated;

    private Integer status;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}
