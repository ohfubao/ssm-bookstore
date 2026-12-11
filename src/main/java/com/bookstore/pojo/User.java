package com.bookstore.pojo;

public class User {
    private Integer id;
    private String username;
    private String password;
    private String address;
    private String role; // admin / user

    // 无参构造
    public User(){}
    // 全参构造
    public User(Integer id, String username, String password, String address, String role) {
        this.id = id;
        this.username = username;
        this.password = password;
        this.address = address;
        this.role = role;
    }

    // getter、setter、toString
    public Integer getId() { return id; }
    public void setId(Integer id) { this.id = id; }
    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }
    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }
    public String getAddress() { return address; }
    public void setAddress(String address) { this.address = address; }
    public String getRole() { return role; }
    public void setRole(String role) { this.role = role; }

    @Override
    public String toString() {
        return "User{" +
                "id=" + id +
                ", username='" + username + '\'' +
                ", password='" + password + '\'' +
                ", address='" + address + '\'' +
                ", role='" + role + '\'' +
                '}';
    }
}
