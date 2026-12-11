package com.bookstore.mapper;

import com.bookstore.pojo.Book;
import org.apache.ibatis.annotations.Param;
import java.util.List;

public interface BookMapper {
    // 1. 查询新书（推荐图书）List<Book> findNewBooks();-->废弃代码
    // 2. 根据二级分类id查询图书
    List<Book> findBySecondType(@Param("secondTypeId") Integer secondTypeId);
    // 3. 多条件模糊查询（书名）
    List<Book> findByCondition(@Param("bookName") String bookName);
    // 4. 扣减库存（防止超卖：stock >= count）
    int reduceStock(@Param("id") Integer id, @Param("count") Integer count);
    // 5. 根据id查询图书
    Book findById(@Param("id") Integer id);
    // 推荐图书
    List<Book> findRecommendBooks();
    // 最新上架
    List<Book> findLatestBooks();

    List<Book> selectAllBook();


    int insertBook(Book book);
    int updateBook(Book book);
    int deleteBook(Integer id);
}
