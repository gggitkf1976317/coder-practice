package com.fency.coderpractice.vo;

import lombok.Data;

/**
 * 排行榜视图对象
 */
@Data
public class LeaderboardVO {

    private Integer rank;

    private String name;

    private String avatarUrl;

    private String score;

    private String rankLevel;

    private String badge;
}
