package com.bookstore.mapper;

import com.bookstore.pojo.Order;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface OrderMapper {
    // 新增订单
    int insertOrder(Order order);

    // 根据用户id查询该用户订单（前台：我的订单）
    List<Order> getByUserId(@Param("userId") Integer userId);

    // 根据id查询单个订单
    Order getOrderById(Integer id);

    // 修改订单状态
    void updateOrderStatus(@Param("id") Integer id, @Param("status") Integer status);

    // 后台：查询全部订单
    List<Order> listAllOrder();
}
