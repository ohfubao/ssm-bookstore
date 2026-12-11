package com.bookstore.service.impl;

import com.bookstore.mapper.AuthorMapper;
import com.bookstore.pojo.Author;
import com.bookstore.service.AuthorService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class AuthorServiceImpl implements AuthorService {

    @Autowired
    private AuthorMapper authorMapper;

    @Override
    public List<Author> findAllAuthor() {
        return authorMapper.selectAllAuthor();
    }

    @Override
    public List<Author> findAllAuthorForBook() {
        return authorMapper.selectAllAuthorForBook();
    }

    // 新增：根据作者名字查询
    @Override
    public Author findAuthorByName(String authorName) {
        return authorMapper.selectByName(authorName);
    }

    // 新增：添加作者
    @Override
    public int addAuthor(Author author) {
        return authorMapper.insertAuthor(author);
    }
}

