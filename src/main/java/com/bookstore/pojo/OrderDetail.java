package com.bookstore.pojo;

public class OrderDetail {
    private Integer id;
    private Integer orderId;
    private Integer bookId;
    private Integer count;

    // 页面展示用，数据库不存在
    private String bookName;
    private String bookImage;
    private Double price;

    public OrderDetail() {
    }

    public OrderDetail(Integer id, Integer orderId, Integer bookId, Integer count) {
        this.id = id;
        this.orderId = orderId;
        this.bookId = bookId;
        this.count = count;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public Integer getOrderId() {
        return orderId;
    }

    public void setOrderId(Integer orderId) {
        this.orderId = orderId;
    }

    public Integer getBookId() {
        return bookId;
    }

    public void setBookId(Integer bookId) {
        this.bookId = bookId;
    }

    public Integer getCount() {
        return count;
    }

    public void setCount(Integer count) {
        this.count = count;
    }

    public String getBookName() {
        return bookName;
    }

    public void setBookName(String bookName) {
        this.bookName = bookName;
    }

    public String getBookImage() {
        return bookImage;
    }

    public void setBookImage(String bookImage) {
        this.bookImage = bookImage;
    }

    public Double getPrice() {
        return price;
    }

    public void setPrice(Double price) {
        this.price = price;
    }

    @Override
    public String toString() {
        return "OrderDetail{" +
                "id=" + id +
                ", orderId=" + orderId +
                ", bookId=" + bookId +
                ", count=" + count +
                ", bookName='" + bookName + '\'' +
                ", bookImage='" + bookImage + '\'' +
                ", price=" + price +
                '}';
    }
}
