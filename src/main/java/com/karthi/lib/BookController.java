package com.karthi.lib;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import java.util.ArrayList;
import java.util.List;

@Controller
public class BookController {

    public static String libraryName = "K Library";

    @Autowired
    public BookService bookService;

    @RequestMapping({"/", "/home"})
    public String home(Model model) {

        // Library Info
        model.addAttribute("libraryName",    libraryName);
        model.addAttribute("libraryTagline", "Discover. Read. Inspire.");
        model.addAttribute("heroMessage",    "Your gateway to thousands of books — explore, borrow, and return with ease.");

        // Stats
        model.addAttribute("totalBooks",   "4,820");
        model.addAttribute("totalMembers", "1,350");
        model.addAttribute("booksIssued",  "298");
        model.addAttribute("newArrivals",  "42");

        // Featured Books  { title, author, genre }
        List<String[]> featuredBooks = new ArrayList<>();
        featuredBooks.add(new String[]{"Atomic Habits",         "James Clear",       "Self-Help"});
        featuredBooks.add(new String[]{"The Alchemist",         "Paulo Coelho",      "Fiction"});
        featuredBooks.add(new String[]{"Sapiens",               "Yuval Noah Harari", "History"});
        featuredBooks.add(new String[]{"Deep Work",             "Cal Newport",       "Productivity"});
        featuredBooks.add(new String[]{"To Kill a Mockingbird", "Harper Lee",        "Classic"});
        featuredBooks.add(new String[]{"1984",                  "George Orwell",     "Dystopian"});
        model.addAttribute("featuredBooks", featuredBooks);

        // Announcements  { icon, message }
        List<String[]> announcements = new ArrayList<>();
        announcements.add(new String[]{"📢", "Library closed on 1st May for Labour Day."});
        announcements.add(new String[]{"📚", "New arrivals added in Fiction & Science sections."});
        announcements.add(new String[]{"🕐", "Hours: Mon–Fri 8 AM–9 PM | Sat–Sun 10 AM–6 PM."});
        model.addAttribute("announcements", announcements);

        return "/views/home.jsp";
    }

    @RequestMapping("/addBook")
    public String addBook(Model model) {
        model.addAttribute("libraryName", libraryName);
        return "/views/addBook.jsp";
    }


    @RequestMapping("/viewBooks")
    public String viewBooks(Model model) {
        model.addAttribute("libraryName", libraryName);
        model.addAttribute("books",bookService.findAllBooks());
        return "/views/viewBooks.jsp";
    }

    @RequestMapping("/contact")
    public String contact(Model model) {
        model.addAttribute("libraryName", libraryName);
        return "/views/contact.jsp";
    }

    @GetMapping("/saveBook")
    public String save(@ModelAttribute BookModel bookModel, RedirectAttributes ra) {
        System.out.println(bookModel);
        BookModel book = bookService.findBookById(bookModel.getBookId());
        if(book != null) {
            ra.addFlashAttribute("error", "Book Already Exists");
            return  "redirect:/addBook";
        }
        bookService.saveBook(bookModel);
        return  "redirect:/viewBooks";
    }
}