package com.snowinguniverse.onlinecourse.util;

import com.snowinguniverse.onlinecourse.security.JwtAuthenticationToken;
import org.springframework.security.core.Authentication;
import org.springframework.security.core.context.SecurityContextHolder;

public final class UserContext {

    private UserContext() {}

    public static Long getCurrentUserId() {
        JwtAuthenticationToken auth = getAuthentication();
        return auth.getUserId();
    }

    public static String getCurrentEmail() {
        JwtAuthenticationToken auth = getAuthentication();
        return auth.getEmail();
    }

    public static String getCurrentRole() {
        JwtAuthenticationToken auth = getAuthentication();
        return auth.getAuthorities().iterator().next()
                .getAuthority().replace("ROLE_", "").toLowerCase();
    }

    private static JwtAuthenticationToken getAuthentication() {
        Authentication auth = SecurityContextHolder.getContext().getAuthentication();
        if (auth instanceof JwtAuthenticationToken jwtAuth) {
            return jwtAuth;
        }
        throw new RuntimeException("当前用户未认证");
    }
}
