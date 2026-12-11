package com.bookstore.controller;

import com.bookstore.pojo.Book;
import com.bookstore.pojo.CartItem;
import com.bookstore.service.BookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import org.springframework.ui.Model;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;


import javax.servlet.http.HttpSession;
import java.util.HashMap;
import java.util.Map;

@Controller
@RequestMapping("/cart")
public class CartController {

    @Autowired
    private BookService bookService;

    // 添加购物车
    @RequestMapping("/add")
    public String addCart(@RequestParam Integer bookId,
                          @RequestParam(defaultValue = "1") Integer count,
                          HttpSession session){
        Map<Integer,CartItem> cartMap = (Map<Integer, CartItem>) session.getAttribute("cart");
        if(cartMap == null){
            cartMap = new HashMap<>();
        }
        Book book = bookService.findById(bookId);
        if(cartMap.containsKey(bookId)){
            // 已经存在，数量累加
            CartItem oldItem = cartMap.get(bookId);
            oldItem.setCount(oldItem.getCount() + count);
        }else{
            // 新加入购物车
            cartMap.put(bookId,new CartItem(book,count));
        }
        session.setAttribute("cart",cartMap);
        return "redirect:/cart/list";
    }

    // 购物车页面
    @RequestMapping("/list")
    public String cartList(){
        return "cart";
    }

    // 跳转到结算页面
    @RequestMapping("/toSettle")
    public String toSettle(HttpSession session, Model model) {
        Map<Integer, CartItem> cartMap = (Map<Integer, CartItem>) session.getAttribute("cart");
        List<CartItem> cartList = new ArrayList<>();
        BigDecimal totalMoney = BigDecimal.ZERO;

        if(cartMap != null && cartMap.size() > 0){
            cartList = new ArrayList<>(cartMap.values());
            for(CartItem item : cartList){
                BigDecimal price = new BigDecimal(item.getBook().getPrice().toString());
                BigDecimal count = new BigDecimal(item.getCount().toString());
                totalMoney = totalMoney.add(price.multiply(count));
            }
        }
        model.addAttribute("cartList", cartList);
        model.addAttribute("totalMoney", totalMoney);
        return "order_submit";
    }


    // 修改购物车数量
    @RequestMapping("/update")
    public String updateCart(@RequestParam Integer bookId,
                             @RequestParam Integer count,
                             HttpSession session){
        Map<Integer,CartItem> cartMap = (Map<Integer, CartItem>) session.getAttribute("cart");
        if(cartMap != null && cartMap.containsKey(bookId)){
            cartMap.get(bookId).setCount(count);
        }
        return "redirect:/cart/list";
    }

    // 删除购物车商品
    @RequestMapping("/remove")
    public String removeCart(@RequestParam Integer bookId, HttpSession session){
        Map<Integer,CartItem> cartMap = (Map<Integer, CartItem>) session.getAttribute("cart");
        if(cartMap != null){
            cartMap.remove(bookId);
        }
        return "redirect:/cart/list";
    }
}
