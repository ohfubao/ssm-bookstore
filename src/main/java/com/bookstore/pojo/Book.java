package com.bookstore.pojo;

public class Book {
    // 数据库原有字段
    private Integer id;
    private String name;
    private Integer secondTypeId;
    private Integer authorId;
    private Integer publishId;
    private Double price;
    private Integer stock;
    private String image;
    private Integer isRecommend;

    // 新增：直接保存作者名字
    private String author;

    // ========== 数据库没有！联表查询用来展示的字段 ==========
    private String authorName;
    private String publishName;
    private String secondTypeName;

    public Book(){}

    // 原有 getter、setter 全部保留
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public Integer getSecondTypeId() { return secondTypeId; }
    public void setSecondTypeId(Integer secondTypeId) { this.secondTypeId = secondTypeId; }
    public Integer getAuthorId() { return authorId; }
    public void setAuthorId(Integer authorId) { this.authorId = authorId; }
    public Integer getPublishId() { return publishId; }
    public void setPublishId(Integer publishId) { this.publishId = publishId; }
    public Double getPrice() { return price; }
    public void setPrice(Double price) { this.price = price; }
    public Integer getStock() { return stock; }
    public void setStock(Integer stock) { this.stock = stock; }
    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }
    public Integer getIsRecommend() { return isRecommend; }
    public void setIsRecommend(Integer isRecommend) { this.isRecommend = isRecommend; }
    public String getAuthorName() { return authorName; }
    public void setAuthorName(String authorName) { this.authorName = authorName; }
    public String getPublishName() { return publishName; }
    public void setPublishName(String publishName) { this.publishName = publishName; }
    public String getSecondTypeName() { return secondTypeName; }
    public void setSecondTypeName(String secondTypeName) { this.secondTypeName = secondTypeName; }

    // 新增 author 的 get、set
    public String getAuthor() {
        return author;
    }
    public void setAuthor(String author) {
        this.author = author;
    }

    @Override
    public String toString() {
        return "Book{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", secondTypeId=" + secondTypeId +
                ", authorId=" + authorId +
                ", publishId=" + publishId +
                ", price=" + price +
                ", stock=" + stock +
                ", image='" + image + '\'' +
                ", isRecommend=" + isRecommend +
                ", author='" + author + '\'' +
                ", authorName='" + authorName + '\'' +
                ", publishName='" + publishName + '\'' +
                ", secondTypeName='" + secondTypeName + '\'' +
                '}';
    }
}
