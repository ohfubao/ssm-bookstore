package com.bookstore.pojo;

import java.util.Date;
import java.util.List;

public class Order {
    private Integer id;
    private Integer userId; //对应user_id
    private Double total;
    private Integer status; // 0未付款 1已付款
    private Date createTime; //对应create_time
    // 新增收货地址字段
    private String receiveAddress; //对应receive_address

    // ==========新增：订单明细集合，名字和xml保持一致==========
    private List<OrderDetail> orderDetailList;

    public Order() {
    }

    public Order(Integer id, Integer userId, Double total, String receiveAddress, Integer status, Date createTime) {
        this.id = id;
        this.userId = userId;
        this.total = total;
        this.receiveAddress = receiveAddress;
        this.status = status;
        this.createTime = createTime;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getUserId() {
        return userId;
    }

    public void setUserId(Integer userId) {
        this.userId = userId;
    }

    public Double getTotal() {
        return total;
    }

    public void setTotal(Double total) {
        this.total = total;
    }

    public Integer getStatus() {
        return status;
    }

    public void setStatus(Integer status) {
        this.status = status;
    }

    public Date getCreateTime() {
        return createTime;
    }

    public void setCreateTime(Date createTime) {
        this.createTime = createTime;
    }

    // 收货地址 get、set
    public String getReceiveAddress() {
        return receiveAddress;
    }

    public void setReceiveAddress(String receiveAddress) {
        this.receiveAddress = receiveAddress;
    }

    // ========== 明细集合的 get、set ==========
    public List<OrderDetail> getOrderDetailList() {
        return orderDetailList;
    }

    public void setOrderDetailList(List<OrderDetail> orderDetailList) {
        this.orderDetailList = orderDetailList;
    }

    @Override
    public String toString() {
        return "Order{" +
                "id=" + id +
                ", userId=" + userId +
                ", total=" + total +
                ", receiveAddress='" + receiveAddress + '\'' +
                ", status=" + status +
                ", createTime=" + createTime +
                ", orderDetailList=" + orderDetailList +
                '}';
    }
}
