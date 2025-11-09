package com.fency.coderpractice.controller;

import java.time.OffsetDateTime;
import java.util.Map;

import com.fency.coderpractice.common.Result;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;

/**
 * 健康检查控制器
 */
@RestController
@RequestMapping("/api")
public class HealthController {

    @GetMapping("/health")
    public Result<Map<String, Object>> health() {
        Map<String, Object> data = Map.of(
                "status", "ok",
                "time", OffsetDateTime.now().toString(),
                "service", "coder-practice-backend",
                "version", "v1.0.0"
        );
        return Result.success(data);
    }
}

