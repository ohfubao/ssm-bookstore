package com.bookstore.controller;

import com.bookstore.pojo.CartItem;
import com.bookstore.pojo.Order;
import com.bookstore.pojo.User;
import com.bookstore.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Map;

@Controller
@RequestMapping("/order")
public class OrderController {

    @Autowired
    private OrderService orderService;

    // 提交订单
    @RequestMapping("/submit")
    public String submitOrder(Model model, HttpSession session, HttpServletRequest request){
        // 接收页面传过来的收货地址
        String receiveAddress = request.getParameter("receiveAddress");

        User loginUser = (User) session.getAttribute("loginUser");
        if(loginUser == null){
            model.addAttribute("msg","请先登录！");
            return "login";
        }
        Map<Integer, CartItem> cartMap = (Map<Integer, CartItem>) session.getAttribute("cart");
        if(cartMap == null || cartMap.size() == 0){
            model.addAttribute("msg","购物车为空！");
            return "cart";
        }
        try{
            // 创建订单
            Integer orderId = orderService.createOrder(loginUser.getId(), cartMap, receiveAddress);
            // 下单成功清空购物车
            session.removeAttribute("cart");
            model.addAttribute("receiveAddress", receiveAddress);
            return "order_success";
        }catch (Exception e){
            e.printStackTrace();
            model.addAttribute("msg","下单失败："+e.getMessage());
            return "cart";
        }
    }


    // 我的订单列表（这个才是正确的，查询当前登录用户自己的订单）
    @RequestMapping("/list")
    public String orderList(HttpSession session, Model model){
        User loginUser = (User) session.getAttribute("loginUser");
        // 新增：判断是否登录
        if(loginUser == null){
            // 没登录，跳转到登录页面
            return "redirect:/login.jsp";
        }
        // 下面是你原本的逻辑，保留不变
        System.out.println("=== loginUser.id = " + loginUser.getId());
        List<Order> orderList = orderService.getByUserId(loginUser.getId());
        System.out.println("=== 查到的订单总数：" + orderList.size());
        for (Order order : orderList) {
            System.out.println("=== 订单id：" + order.getId());
        }
        model.addAttribute("orderList", orderList);
        return "order_list";
    }

    /**
     * 跳转修改订单状态页面
     */
    @RequestMapping("/toEdit")
    public String toEditOrder(Integer id, Model model){
        // 根据id查到订单，回显
        Order order = orderService.getOrderById(id);
        model.addAttribute("order",order);
        return "adminOrderEdit"; // 对应jsp文件名 adminOrderEdit.jsp
    }

    /**
     * 提交修改状态
     */
    @RequestMapping("/doEdit")
    public String doEditOrder(Integer id,Integer status){
        orderService.updateOrderStatus(id,status);
        // 修改完成，重定向回到后台订单列表页面
        return "redirect:/admin/order/list";
    }

}
