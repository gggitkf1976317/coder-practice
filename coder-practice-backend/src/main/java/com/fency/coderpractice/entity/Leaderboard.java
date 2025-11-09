package com.fency.coderpractice.entity;

import com.baomidou.mybatisplus.annotation.*;
import lombok.Data;

import java.time.LocalDateTime;

/**
 * 排行榜实体类
 */
@Data
@TableName("leaderboard")
public class Leaderboard {

    @TableId(type = IdType.AUTO)
    private Long id;

    private Long userId;

    private String username;

    private String nickname;

    private String avatarUrl;

    private Integer totalScore;

    private String rankLevel;

    private Integer rankPosition;

    @TableField(fill = FieldFill.INSERT_UPDATE)
    private LocalDateTime updateTime;
}
