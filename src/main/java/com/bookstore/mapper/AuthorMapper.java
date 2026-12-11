package com.bookstore.mapper;
import com.bookstore.pojo.Author;
import java.util.List;
public interface AuthorMapper {
    List<Author> selectAllAuthor();
    List<Author> selectAllAuthorForBook(); // 新增这一行

    Author selectByName(String name);
    int insertAuthor(Author author);
}
