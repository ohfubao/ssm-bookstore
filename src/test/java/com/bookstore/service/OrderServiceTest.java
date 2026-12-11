package com.bookstore.service;

import com.bookstore.pojo.Book;
import com.bookstore.pojo.CartItem;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;
import java.util.HashMap;
import java.util.Map;

@RunWith(SpringJUnit4ClassRunner.class)
@ContextConfiguration("classpath:applicationContext.xml")
public class OrderServiceTest {

    @Autowired
    private OrderService orderService;

    @Test
    public void testCreateOrder(){
        // 模拟购物车：key=图书id
        Map<Integer, CartItem> cartMap = new HashMap<>();
        // 模拟图书
        Book book = new Book();
        book.setId(1);
        book.setName("Java编程思想");
        book.setStock(10);
        book.setPrice(59.9);
        CartItem cartItem = new CartItem(book,2);
        cartMap.put(1, cartItem);

        // 用户id=1
        Integer orderId = orderService.createOrder(1, cartMap,"江西省南昌市青山湖区");
        System.out.println("生成订单号：" + orderId);
    }
}

