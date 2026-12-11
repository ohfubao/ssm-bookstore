package com.bookstore.mapper;

import com.bookstore.pojo.Book;
import org.junit.Test;
import org.junit.runner.RunWith;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.test.annotation.Rollback;
import org.springframework.test.context.ContextConfiguration;
import org.springframework.test.context.junit4.SpringJUnit4ClassRunner;
import org.springframework.transaction.annotation.Transactional;
import java.util.List;

// 固定注解：使用Spring的JUnit运行器，加载Spring容器
@RunWith(SpringJUnit4ClassRunner.class)
// 加载Spring根配置文件，就是我们之前写的applicationContext.xml
@ContextConfiguration("classpath:applicationContext.xml")
@Transactional
@Rollback
public class BookMapperTest {

    // 自动注入Mapper，Spring容器帮我们创建代理对象
    @Autowired
    private BookMapper bookMapper;

    // 测试：查询推荐新书
    @Test
    public void testFindNewBooks(){
        List<Book> bookList = bookMapper.findLatestBooks();
        System.out.println("====推荐图书列表====");
        for (Book book : bookList) {
            System.out.println(book);
        }
    }

    // 测试：扣减库存（防超卖）
    @Test
    public void testReduceStock(){
        // 参数：图书id=1，购买数量2
        int rows = bookMapper.reduceStock(1,2);
        System.out.println("SQL影响行数："+rows);
        if(rows == 1){
            System.out.println("✅库存扣减成功");
        }else{
            System.out.println("❌库存不足，扣减失败（防超卖生效）");
        }
    }
    // 测试新增图书
    @Test
    public void testInsertBook(){
        Book book = new Book();
        book.setName("SSM实战教程");
        book.setPrice(49.9);
        book.setStock(100);
        book.setSecondTypeId(1);
        book.setAuthorId(1);
        book.setPublishId(1);
        book.setIsRecommend(0);
        int rows = bookMapper.insertBook(book);
        System.out.println("新增影响行数："+rows);
    }

    // 测试修改图书
    @Test
    public void testUpdateBook(){
        Book book = new Book();
        book.setId(1); // 这里id改成你数据库真实存在的图书id！
        book.setPrice(45.0);
        int rows = bookMapper.updateBook(book);
        System.out.println("修改影响行数："+rows);
    }

    // 测试删除图书
    @Test
    public void testDeleteBook(){
        int rows = bookMapper.deleteBook(13); // 改成你数据库里存在的图书id
        System.out.println("删除影响行数："+rows);
    }

}
