package com.bookstore.service.impl;

import com.bookstore.mapper.BookMapper;
import com.bookstore.mapper.OrderDetailMapper;
import com.bookstore.mapper.OrderMapper;
import com.bookstore.pojo.Book;
import com.bookstore.pojo.CartItem;
import com.bookstore.pojo.Order;
import com.bookstore.pojo.OrderDetail;
import com.bookstore.service.OrderService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.*;

@Service
public class OrderServiceImpl implements OrderService {

    // 注入3个mapper：订单、订单详情、图书
    @Autowired
    private OrderMapper orderMapper;
    @Autowired
    private OrderDetailMapper orderDetailMapper;
    @Autowired
    private BookMapper bookMapper;


    @Override
    public int insertOrder(Order order) {
        return orderMapper.insertOrder(order);
    }

    @Override
    public List<Order> getByUserId(Integer userId) {
        return orderMapper.getByUserId(userId);
    }

    @Override
    public Order getOrderById(Integer id) {
        return orderMapper.getOrderById(id);
    }

    @Override
    public void updateOrderStatus(Integer id, Integer status) {
        orderMapper.updateOrderStatus(id, status);
    }

    // 后台：查全部订单
    @Override
    public List<Order> listAllOrder() {
        return orderMapper.listAllOrder();
    }




    /**
     * @Transactional：事务注解
     * 方法里面所有数据库操作，要么全部成功，要么全部回滚
     */
    @Override
    @Transactional
    public Integer createOrder(Integer userId, Map<Integer, CartItem> cartMap, String receiveAddress) {
        // ========= 第1步：遍历购物车，先校验库存 =========
        for(CartItem item : cartMap.values()){
            Book book = item.getBook();
            Integer buyCount = item.getCount();
            // 判断：图书库存 < 用户要买的数量
            if(book.getStock() < buyCount){
                throw new RuntimeException("图书【"+book.getName()+"】库存不足！");
            }
        }

        // ========= 第2步：循环扣减库存 =========
        for(CartItem item : cartMap.values()){
            Book book = item.getBook();
            // 调用mapper扣减库存，返回受影响行数
            int rows = bookMapper.reduceStock(book.getId(), item.getCount());
            // rows=0 代表扣减失败（并发超卖、库存不够）
            if(rows == 0){
                throw new RuntimeException("图书【"+book.getName()+"】库存不足，下单失败");
            }
        }

        // ========= 第3步：新增订单主记录 t_order =========
        Order order = new Order();
        order.setUserId(userId);
        // 计算订单总金额
        double total = 0.0;
        for(CartItem item : cartMap.values()){
            total += item.getBook().getPrice() * item.getCount();
        }
        order.setTotal(total);
        order.setStatus(1); // 1=待付款
        order.setReceiveAddress(receiveAddress);
        order.setCreateTime(new Date());
        // 插入订单
        orderMapper.insertOrder(order);
        // 获取自增订单id（前提：OrderMapper.xml配置useGeneratedKeys）
        Integer orderId = order.getId();

        // ========= 第4步：组装订单详情，批量插入 t_order_detail =========
        List<OrderDetail> detailList = new ArrayList<>();
        for(CartItem item : cartMap.values()){
            OrderDetail detail = new OrderDetail();
            detail.setOrderId(orderId);
            detail.setBookId(item.getBook().getId());
            detail.setCount(item.getCount());
            detailList.add(detail);
        }
        orderDetailMapper.batchInsertDetail(detailList);

        // 全部成功，返回订单编号
        return orderId;
    }
}

