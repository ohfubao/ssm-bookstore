package com.bookstore.controller;

import com.bookstore.pojo.User;
import com.bookstore.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/user")
public class UserController {

    @Autowired
    private UserService userService;

    // 跳转到登录页面
    @RequestMapping("/toLogin")
    public String toLogin(){
        return "login";
    }

    // 登录表单提交
    @RequestMapping("/login")
    public String login(@RequestParam String username,
                        @RequestParam String password,
                        Model model,
                        HttpSession session){
        User user = userService.login(username, password);
        if(user != null){
            // 登录成功，存入session，和前面index.jsp里的 loginUser 保持一致
            session.setAttribute("loginUser",user);
            // role=1管理员 → 跳后台首页；role=0普通用户 → 跳前台首页
            if("1".equals(user.getRole())){
                return "redirect:/admin/toIndex";
            }else{
                return "redirect:/index";
            }
        }else{
            model.addAttribute("msg","用户名或密码错误");
            return "login";
        }
    }

    // 退出登录：只移除登录用户，保留session里其他数据（购物车等）
    @RequestMapping("/logout")
    public String logout(HttpSession session){
        session.removeAttribute("loginUser");
        //session.invalidate(); 销毁整个会话
        return "redirect:/index";
    }

    // 跳转到注册页面
    @RequestMapping("/toRegister")
    public String toRegister(){
        return "register";
    }

    // 注册提交，增加非空判断
    @RequestMapping("/register")
    public String register(String username, String password, Model model){
        if(username == null || username.trim().isEmpty()
                || password == null || password.trim().isEmpty()){
            model.addAttribute("msg","用户名和密码不能为空！");
            return "register";
        }
        try {
            System.out.println("收到注册：username="+username+",password="+password);
            userService.registerUser(username,password);
            System.out.println("====注册成功====");
        }catch (Exception e){
            System.out.println("====注册异常====");
            e.printStackTrace();
            model.addAttribute("msg","注册失败，用户名可能已存在");
            return "register";
        }
        return "redirect:/user/toLogin";
    }
}
