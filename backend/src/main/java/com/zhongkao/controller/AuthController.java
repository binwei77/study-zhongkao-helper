package com.zhongkao.controller;

import com.zhongkao.dto.ApiResponse;
import com.zhongkao.dto.LoginRequest;
import com.zhongkao.dto.RegisterRequest;
import com.zhongkao.service.UserService;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.*;

import java.util.Map;

/**
 * 认证控制器
 */
@Slf4j
@RestController
@RequestMapping("/auth")
@RequiredArgsConstructor
public class AuthController {

    private final UserService userService;

    /**
     * 用户登录
     * POST /api/auth/login
     */
    @PostMapping("/login")
    public ApiResponse<Map<String, Object>> login(@Valid @RequestBody LoginRequest request) {
        log.info("Login request for user: {}", request.getUsername());
        return userService.login(request);
    }

    /**
     * 用户注册
     * POST /api/auth/register
     */
    @PostMapping("/register")
    public ApiResponse<Map<String, Object>> register(@Valid @RequestBody RegisterRequest request) {
        log.info("Register request for user: {} with role: {}", request.getUsername(), request.getRole());
        return userService.register(request);
    }

    /**
     * 获取当前用户信息
     * GET /api/auth/me
     */
    @GetMapping("/me")
    public ApiResponse<Map<String, Object>> getCurrentUser() {
        var user = userService.getCurrentUser();
        if (user == null) {
            return ApiResponse.error(401, "未登录");
        }
        
        Map<String, Object> data = Map.of(
                "userId", user.getId(),
                "username", user.getUsername(),
                "email", user.getEmail(),
                "phone", user.getPhone() != null ? user.getPhone() : "",
                "role", user.getRole().name(),
                "enabled", user.getEnabled()
        );
        
        return ApiResponse.success(data);
    }

    /**
     * 刷新Token
     * POST /api/auth/refresh
     */
    @PostMapping("/refresh")
    public ApiResponse<Map<String, Object>> refreshToken() {
        // TODO: 实现Token刷新逻辑
        return ApiResponse.error("功能开发中");
    }

    /**
     * 退出登录
     * POST /api/auth/logout
     */
    @PostMapping("/logout")
    public ApiResponse<Void> logout() {
        // JWT是无状态的，客户端删除Token即可
        log.info("User logged out");
        return ApiResponse.success("退出成功", null);
    }
}
