package com.bookstore.pojo;

public class SecondType {
    private Integer id;
    private String name;
    private Integer firstTypeId;

    public SecondType(){}
    public SecondType(Integer id, String name, Integer firstTypeId) {
        this.id = id;
        this.name = name;
        this.firstTypeId = firstTypeId;
    }

    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    public Integer getFirstTypeId() { return firstTypeId; }
    public void setFirstTypeId(Integer firstTypeId) { this.firstTypeId = firstTypeId; }

    @Override
    public String toString() {
        return "SecondType{" +
                "id=" + id +
                ", name='" + name + '\'' +
                ", firstTypeId=" + firstTypeId +
                '}';
    }
}
