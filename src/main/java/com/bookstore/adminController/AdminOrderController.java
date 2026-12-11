package com.bookstore.adminController;

import com.bookstore.pojo.Order;
import com.bookstore.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpServletRequest;
import java.util.List;

@Controller
@RequestMapping("/admin/order")
public class AdminOrderController {

    // 注入OrderService
    @Autowired
    private OrderService orderService;

    // 跳转到后台主页
    @RequestMapping("/toIndex")
    public String toAdminIndex(){
        // 视图名，不要写 .jsp，不要写全路径
        return "admin/index";
    }

    @RequestMapping("/list")
    public String orderList(HttpServletRequest request){
        // 后台：查全部订单
        List<Order> orderList = orderService.listAllOrder();
        request.setAttribute("orderList", orderList);
        return "admin/order_list";

    }

    // 跳转修改页面
    @RequestMapping("/toEdit")
    public String toEditOrder(Integer id, Model model){
        Order order = orderService.getOrderById(id);
        model.addAttribute("order",order);
        return "adminOrderEdit";
    }

    // 提交修改
    @RequestMapping("/doEdit")
    public String doEditOrder(Integer id,Integer status){
        orderService.updateOrderStatus(id,status);
        return "redirect:/admin/order/list";
    }


}
