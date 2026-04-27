package com.karthi.lib;

import org.springframework.stereotype.Component;
import org.springframework.stereotype.Repository;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

@Repository
public class BookRepository {
    public static List<BookModel> allBooks = new ArrayList<>(Arrays.asList(
            new BookModel(1, "Atomic Habits", "James Clear", "Self Help"),
            new BookModel(2, "The Alchemist", "Paulo Coelho", "Fiction"),
            new BookModel(3, "Rich Dad Poor Dad", "Robert Kiyosaki", "Finance"),
            new BookModel(4, "Clean Code", "Robert C. Martin", "Programming"),
            new BookModel(5, "Think and Grow Rich", "Napoleon Hill", "Self Help"),
            new BookModel(6, "Wings of Fire", "A.P.J. Abdul Kalam", "Biography"),
            new BookModel(7, "Ikigai", "Hector Garcia", "Lifestyle"),
            new BookModel(8, "Deep Work", "Cal Newport", "Productivity"),
            new BookModel(9, "Java: The Complete Reference", "Herbert Schildt", "Programming"),
            new BookModel(10, "The Power of Now", "Eckhart Tolle", "Spiritual")

    ));

    public List<BookModel> findAll(){
        return  allBooks;
    }


    public void save(BookModel book) {
        allBooks.add(book);
    }

    public BookModel findById(int id) {
        return allBooks.stream()
                .filter(b -> b.getBookId() == id)
                .findFirst().orElse(null);
    }

}
