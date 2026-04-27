package com.karthi.lib;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;


import java.util.List;

@Service
public class BookService {
    @Autowired
    BookRepository bookRepository;
    public void saveBook(BookModel book) {
        bookRepository.save(book);
    }

    public List<BookModel> findAllBooks(){
        return bookRepository.findAll();
    }

    public BookModel findBookById(int id){
        return bookRepository.findById(id);
    }
}
