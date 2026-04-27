package com.karthi.lib;

import lombok.*;

@AllArgsConstructor
@NoArgsConstructor
@Data
@Getter
@Setter
@ToString
public class BookModel {
    int bookId;
    String bookName;
    String bookAuthor;
    String category;

}
