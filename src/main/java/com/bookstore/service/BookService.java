package com.bookstore.service;

import com.bookstore.pojo.Book;
import java.util.List;

public interface BookService {
    // 获取推荐新书（原来的 findNewBooks）List<Book> findNewBooks();-->废弃代码A
    // 根据二级分类id查询图书
    List<Book> findBySecondType(Integer secondTypeId);
    // 推荐图书
    List<Book> findRecommendBooks();
    // 最新上架图书
    List<Book> findLatestBooks();

    // 根据id查询图书详情
    Book findById(Integer id);
    // 新增图书（后台）
    int addBook(Book book);
    // 修改图书（后台）
    int updateBook(Book book);
    // 删除图书（后台）
    int deleteBook(Integer id);

    //新增：后台查询全部图书，专门给后台列表使用
    List<Book> findAllBook();
}
