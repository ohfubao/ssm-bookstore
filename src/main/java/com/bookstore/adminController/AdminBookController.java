package com.bookstore.adminController;

import com.bookstore.pojo.Book;
import com.bookstore.pojo.SecondType;
import com.bookstore.pojo.Publish;
import com.bookstore.service.BookService;
import com.bookstore.service.SecondTypeService;
import com.bookstore.service.PublishService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import com.bookstore.pojo.Author;
import com.bookstore.service.AuthorService;

import java.util.List;

@Controller
@RequestMapping("/admin/book")
public class AdminBookController {
    @Autowired
    private BookService bookService;
    @Autowired
    private AuthorService authorService;
    @Autowired
    private SecondTypeService secondTypeService;
    @Autowired
    private PublishService publishService;

    @RequestMapping("/list")
    public String bookList(Model model){
        List<Book> bookList = bookService.findAllBook();
        model.addAttribute("bookList", bookList);
        return "admin/book_list";
    }

    @RequestMapping("/toAdd")
    public String toAdd(Model model){
        List<SecondType> secondTypeList = secondTypeService.getAllType();
        List<Publish> publishList = publishService.findAllPublish();
        // 改成新的下拉专用方法
        List<Author> authorList = authorService.findAllAuthorForBook();
        model.addAttribute("secondTypeList", secondTypeList);
        model.addAttribute("publishList", publishList);
        model.addAttribute("authorList", authorList);
        return "admin/book_add";
    }

    @RequestMapping("/toEdit")
    public String toEdit(@RequestParam(required = false) Integer id, Model model){
        List<SecondType> secondTypeList = secondTypeService.getAllType();
        List<Publish> publishList = publishService.findAllPublish();
        // 改成新的下拉专用方法
        List<Author> authorList = authorService.findAllAuthorForBook();

        // 重点打印！
        System.out.println("===== 出版社数量：" + publishList.size());
        System.out.println("出版社列表：" + publishList);
        System.out.println("===== authorList：" + authorList);

        model.addAttribute("secondTypeList", secondTypeList);
        model.addAttribute("publishList", publishList);
        model.addAttribute("authorList", authorList);

        if(id != null){
            Book book = bookService.findById(id);
            model.addAttribute("book",book);
        }
        return "admin/book_edit";
    }

    @RequestMapping("/save")
    public String saveBook(Book book,@RequestParam(required = false) String newAuthorName) {

        // 处理新作者逻辑（这里你实体是 name，setName 保留不变）
        if (newAuthorName != null && !newAuthorName.trim().isEmpty()) {
            String name = newAuthorName.trim();
            Author exist = authorService.findAuthorByName(name);
            if (exist == null) {
                Author newAuthor = new Author();
                newAuthor.setName(name);
                authorService.addAuthor(newAuthor);
                exist = newAuthor;
            }
            book.setAuthorId(exist.getId());
        }

        // 下面原来的逻辑完全保留，不改动
        if(book.getId() == null){
            bookService.addBook(book);
        }else{
            bookService.updateBook(book);
        }
        return "redirect:/admin/book/list";
    }

    @RequestMapping("/delete")
    public String deleteBook(@RequestParam Integer id){
        bookService.deleteBook(id);
        return "redirect:/admin/book/list";
    }
}
