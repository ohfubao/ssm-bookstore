package com.bookstore.service.impl;

import com.bookstore.mapper.BookMapper;
import com.bookstore.pojo.Book;
import com.bookstore.service.BookService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class BookServiceImpl implements BookService {

    @Autowired
    private BookMapper bookMapper;


    @Override
    public List<Book> findBySecondType(Integer secondTypeId) {
        // 根据二级分类id查询图书列表
        return bookMapper.findBySecondType(secondTypeId);
    }

    @Override
    public Book findById(Integer id) {
        // 根据id查询单本图书详情
        return bookMapper.findById(id);
    }

    @Override
    public int addBook(Book book) {
        // 后续你需要在BookMapper新增insertBook方法和xml语句，这里先占位
        return bookMapper.insertBook(book);
    }

    @Override
    public int updateBook(Book book) {
        // 修改图书
        return bookMapper.updateBook(book);
    }

    @Override
    public int deleteBook(Integer id) {
        // 删除图书
        return bookMapper.deleteBook(id);
    }

    @Override
    public List<Book> findRecommendBooks() {
        return bookMapper.findRecommendBooks();
    }

    @Override
    public List<Book> findLatestBooks() {
        return bookMapper.findLatestBooks();
    }

    @Override
    public List<Book> findAllBook() {
        return bookMapper.selectAllBook();
    }


}
