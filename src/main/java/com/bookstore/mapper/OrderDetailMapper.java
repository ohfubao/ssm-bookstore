package com.bookstore.mapper;

import com.bookstore.pojo.OrderDetail;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface OrderDetailMapper {
    // 批量插入订单详情（一个订单多条明细）
    int batchInsertDetail(@Param("list") List<OrderDetail> detailList);
    // 根据订单id查订单详情
    List<OrderDetail> findByOrderId(@Param("orderId") Integer orderId);
}

