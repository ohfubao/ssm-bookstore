package com.bookstore.service;
import com.bookstore.pojo.Author;
import java.util.List;

public interface AuthorService {
    // 新增：查询全部作者，给后台图书新增编辑下拉使用
    List<Author> findAllAuthor();
    List<Author> findAllAuthorForBook();


    // 新增：根据作者名字查询
    Author findAuthorByName(String name);
    // 新增：添加作者
    int addAuthor(Author author);
}
