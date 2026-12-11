package com.bookstore.pojo;

public class FirstType {
    private Integer id;
    private String name;

    public FirstType() {
    }

    public FirstType(Integer id, String name) {
        this.id = id;
        this.name = name;
    }

    public Integer getId() {
        return id;
    }

    public void setId(Integer id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    @Override
    public String toString() {
        return "FirstType{" +
                "id=" + id +
                ", name='" + name + '\'' +
                '}';
    }
}
