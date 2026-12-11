package com.bookstore.controller;

import com.bookstore.pojo.Book;
import com.bookstore.pojo.SecondType;
import com.bookstore.service.BookService;
import com.bookstore.service.SecondTypeService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import java.util.List;

@Controller
public class BookController {

    @Autowired
    private BookService bookService;
    // 新增注入分类服务
    @Autowired
    private SecondTypeService secondTypeService;

    @RequestMapping("/")
    public String root() {
        return "forward:/index";
    }

    // 首页：保留推荐、最新，额外传入分类列表给导航
    @RequestMapping("/index")
    public String index(Model model){
        List<Book> recommendList = bookService.findRecommendBooks();
        List<Book> latestList = bookService.findLatestBooks();
        // 新增：全部分类，给导航
        List<SecondType> typeList = secondTypeService.getAllType();

        model.addAttribute("recommendList", recommendList);
        model.addAttribute("latestList", latestList);
        model.addAttribute("typeList", typeList);
        return "index";
    }

    // 分类图书列表：保留原有逻辑，同时也把分类列表传过来，列表页也有导航
    @RequestMapping("/book/list")
    public String bookList(@RequestParam Integer secondTypeId, Model model){
        List<Book> bookList = bookService.findBySecondType(secondTypeId);
        List<SecondType> typeList = secondTypeService.getAllType();

        model.addAttribute("bookList",bookList);
        model.addAttribute("typeList", typeList);
        model.addAttribute("activeTypeId", secondTypeId);
        return "book_list";
    }

    // 图书详情 完全不变
    @RequestMapping("/book/detail")
    public String bookDetail(@RequestParam Integer id, Model model){
        Book book = bookService.findById(id);
        model.addAttribute("book",book);
        return "book_detail";
    }
}
