package com.fency.coderpractice.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 用户挑战记录实体类
 */
@Data
@TableName("user_challenge")
public class UserChallenge {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long userId;

    private Long challengeId;

    private String status;

    private String codeSubmission;

    private String testResult;

    private Integer score;

    private Integer attempts;

    private Integer timeSpent;

    private LocalDateTime startTime;

    private LocalDateTime finishTime;

    @TableField(fill = FieldFill.INSERT)
    private LocalDateTime createTime;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}
