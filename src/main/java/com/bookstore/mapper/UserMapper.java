package com.bookstore.mapper;

import com.bookstore.pojo.User;
import org.apache.ibatis.annotations.Param;

public interface UserMapper {
    // 根据用户名查询用户（登录用）
    User findByUsername(@Param("username") String username);
    // 新增用户（注册）
    int insertUser(User user);

    void registerUser(User user);
}

