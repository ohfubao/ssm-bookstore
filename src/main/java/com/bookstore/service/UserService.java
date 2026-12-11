package com.bookstore.service;

import com.bookstore.pojo.User;

public interface UserService {
    /**
     * 登录校验
     * @param username 用户名
     * @param password 密码
     * @return 用户对象，null代表登录失败
     */
    User login(String username, String password);

    void registerUser(String username, String password);
}

