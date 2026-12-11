package com.bookstore.service;

import com.bookstore.pojo.CartItem;
import com.bookstore.pojo.Order;

import java.util.List;
import java.util.Map;

public interface OrderService {
    /**
     * 创建订单
     * @param userId 用户id
     * @param cartMap 购物车 map：key=图书id，value=购物车项CartItem
     * @return 生成的订单id
     */
    // 原来：Integer createOrder(Integer userId, Map<Integer, CartItem> cartMap);
// 修改为
    Integer createOrder(Integer userId, Map<Integer, CartItem> cartMap, String receiveAddress);

    // 新增订单
    int insertOrder(Order order);

    // 前台：获取用户自己订单
    List<Order> getByUserId(Integer userId);

    // 根据id查订单
    Order getOrderById(Integer id);

    // 修改订单状态
    void updateOrderStatus(Integer id, Integer status);

    // 后台：全部订单
    List<Order> listAllOrder();

}
