package com.bookstore.adminController;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;

@Controller
@RequestMapping("/admin")
public class AdminIndexController {
    @RequestMapping("/toIndex")
    public String adminIndex(){
        return "admin/index";
    }
}
