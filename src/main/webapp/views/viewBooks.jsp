<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core"      prefix="c"  %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${libraryName} — All Books</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.3/font/bootstrap-icons.min.css" rel="stylesheet">
    <link href="https://fonts.googleapis.com/css2?family=Playfair+Display:wght@600;700&family=Inter:wght@400;500;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary:    #1e3a5f;
            --accent:     #c8a04a;
            --light-bg:   #f8f6f1;
            --card-bg:    #ffffff;
            --text-main:  #1a1a2e;
            --text-muted: #6b7280;
        }
        body { font-family: 'Inter', sans-serif; background: var(--light-bg); color: var(--text-main); }
        h1,h2,h3,h4,h5 { font-family: 'Playfair Display', serif; }

        /* ── Navbar ───────────────────────── */
        .navbar { background: var(--primary) !important; padding: 14px 0; }
        .navbar-brand { font-family: 'Playfair Display', serif; font-size: 1.4rem; color: #fff !important; }
        .nav-link { color: rgba(255,255,255,.85) !important; font-weight: 500; font-size: .9rem; transition: .2s; }
        .nav-link:hover, .nav-link.active { color: var(--accent) !important; }

        /* ── Page Header ──────────────────── */
        .page-header {
            background: linear-gradient(135deg, var(--primary) 60%, #2c5282 100%);
            color: #fff;
            padding: 48px 0 42px;
        }
        .page-header h1 { font-size: 2rem; margin-bottom: 6px; }
        .page-header p  { color: rgba(255,255,255,.75); font-size: .95rem; margin: 0; }
        .breadcrumb-item a { color: var(--accent); text-decoration: none; }
        .breadcrumb-item.active { color: rgba(255,255,255,.6); }

        /* ── Table Card ───────────────────── */
        .table-card {
            background: var(--card-bg);
            border-radius: 16px;
            box-shadow: 0 4px 24px rgba(0,0,0,.07);
            overflow: hidden;
        }
        .table-toolbar {
            padding: 20px 24px;
            border-bottom: 1px solid #f0ece4;
            display: flex;
            align-items: center;
            gap: 12px;
            flex-wrap: wrap;
        }
        .total-badge {
            background: #eef2ff;
            color: #4338ca;
            font-size: .78rem;
            font-weight: 700;
            padding: 4px 12px;
            border-radius: 50px;
        }

        /* Search box */
        .search-box {
            position: relative;
            margin-left: auto;
        }
        .search-box input {
            border: 1.5px solid #e5e7eb;
            border-radius: 8px;
            padding: 8px 14px 8px 36px;
            font-size: .88rem;
            width: 240px;
            transition: border-color .2s;
            background: #fafafa;
        }
        .search-box input:focus {
            outline: none;
            border-color: var(--primary);
            background: #fff;
        }
        .search-box i {
            position: absolute;
            left: 11px; top: 50%;
            transform: translateY(-50%);
            color: var(--text-muted);
            font-size: .9rem;
        }

        /* ── Table ────────────────────────── */
        .books-table { margin: 0; }
        .books-table thead tr {
            background: var(--primary);
            color: #fff;
        }
        .books-table thead th {
            font-size: .78rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: .07em;
            padding: 14px 20px;
            border: none;
            white-space: nowrap;
        }
        .books-table tbody tr {
            transition: background .15s;
            border-bottom: 1px solid #f3f0ea;
        }
        .books-table tbody tr:last-child { border-bottom: none; }
        .books-table tbody tr:hover { background: #faf8f4; }
        .books-table tbody td {
            padding: 14px 20px;
            font-size: .9rem;
            vertical-align: middle;
            border: none;
        }

        /* ID badge */
        .id-badge {
            display: inline-block;
            background: var(--primary);
            color: #fff;
            font-size: .75rem;
            font-weight: 700;
            padding: 3px 10px;
            border-radius: 50px;
            min-width: 36px;
            text-align: center;
        }

        /* Category badge */
        .cat-badge {
            font-size: .72rem;
            font-weight: 600;
            padding: 4px 12px;
            border-radius: 50px;
            white-space: nowrap;
        }
        .cat-Self-Help   { background: #fef9c3; color: #854d0e; }
        .cat-Fiction     { background: #dcfce7; color: #166534; }
        .cat-Finance     { background: #d1fae5; color: #065f46; }
        .cat-Programming { background: #ede9fe; color: #4c1d95; }
        .cat-Biography   { background: #fce7f3; color: #831843; }
        .cat-Lifestyle   { background: #ffedd5; color: #9a3412; }
        .cat-Productivity{ background: #e0f2fe; color: #0c4a6e; }
        .cat-Spiritual   { background: #f0fdf4; color: #14532d; }
        .cat-default     { background: #f3f4f6; color: #374151; }

        /* Book name + author stacked */
        .book-name   { font-weight: 600; color: var(--text-main); }
        .book-author { font-size: .78rem; color: var(--text-muted); margin-top: 2px; }

        /* Empty state */
        .empty-state { text-align: center; padding: 60px 20px; }
        .empty-state .empty-icon { font-size: 3.5rem; margin-bottom: 12px; opacity: .4; }
        .empty-state h5 { color: var(--text-muted); font-family: 'Inter', sans-serif; font-weight: 600; }
        .empty-state p  { font-size: .88rem; color: #9ca3af; }

        /* no-result row */
        #noResult { display: none; }
        #noResult td { text-align: center; padding: 40px; color: var(--text-muted); font-size: .9rem; }

        /* ── Footer ───────────────────────── */
        footer { background: var(--primary); color: rgba(255,255,255,.7); font-size: .85rem; padding: 24px 0; margin-top: 60px; }
        footer a { color: var(--accent); text-decoration: none; }
    </style>
</head>
<body>

<%-- NAVBAR --%>
<nav class="navbar navbar-expand-lg">
    <div class="container">
        <a class="navbar-brand" href="${pageContext.request.contextPath}/home">
            <i class="bi bi-book-half me-2"></i>${libraryName}
        </a>
        <button class="navbar-toggler border-0" type="button"
                data-bs-toggle="collapse" data-bs-target="#navMenu">
            <span class="navbar-toggler-icon" style="filter:invert(1)"></span>
        </button>
        <div class="collapse navbar-collapse" id="navMenu">
            <ul class="navbar-nav ms-auto gap-1">
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/home">
                        <i class="bi bi-house me-1"></i>Home
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/addBook">
                        <i class="bi bi-plus-circle me-1"></i>Add Book
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link active" href="${pageContext.request.contextPath}/viewBooks">
                        <i class="bi bi-collection me-1"></i>View Books
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/contact">
                        <i class="bi bi-envelope me-1"></i>Contact
                    </a>
                </li>
            </ul>
        </div>
    </div>
</nav>

<%-- PAGE HEADER --%>
<section class="page-header">
    <div class="container">
        <nav aria-label="breadcrumb">
            <ol class="breadcrumb mb-3" style="background:transparent; padding:0;">
                <li class="breadcrumb-item">
                    <a href="${pageContext.request.contextPath}/home">Home</a>
                </li>
                <li class="breadcrumb-item active">View All Books</li>
            </ol>
        </nav>
        <h1><i class="bi bi-collection me-2"></i>All Books</h1>
        <p>Complete catalog of books available in <strong>${libraryName}</strong>.</p>
    </div>
</section>

<%-- SUCCESS ALERT (flash from addBook redirect) --%>
<c:if test="${not empty successMessage}">
    <div class="container mt-3">
        <div class="alert alert-success alert-dismissible fade show d-flex align-items-center gap-2">
            <i class="bi bi-check-circle-fill"></i>
            <span>${successMessage}</span>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </div>
</c:if>

<%-- MAIN CONTENT --%>
<div class="container py-5">

    <c:choose>

        <%-- ── Books exist → show table ──────────────────────────────── --%>
        <c:when test="${not empty books}">

            <div class="table-card">

                <%-- Toolbar --%>
                <div class="table-toolbar">
                    <span style="font-weight:700; color:var(--primary); font-size:.95rem;">
                        <i class="bi bi-journals me-1"></i>Book Catalog
                    </span>
                    <span class="total-badge">
                        ${fn:length(books)} books
                    </span>
                    <div class="search-box">
                        <i class="bi bi-search"></i>
                        <input type="text" id="searchInput" placeholder="Search books...">
                    </div>
                    <a href="${pageContext.request.contextPath}/addBook"
                       class="btn btn-sm"
                       style="background:var(--primary);color:#fff;border-radius:7px;font-weight:600;padding:7px 16px;">
                        <i class="bi bi-plus-lg me-1"></i>Add Book
                    </a>
                </div>

                <%-- Table --%>
                <div class="table-responsive">
                    <table class="table books-table" id="booksTable">
                        <thead>
                            <tr>
                                <th>#ID</th>
                                <th>Book Name</th>
                                <th>Author</th>
                                <th>Category</th>
                            </tr>
                        </thead>
                        <tbody id="tableBody">

                            <c:forEach var="book" items="${books}">
                                <tr>
                                    <%-- Book ID --%>
                                    <td>
                                        <span class="id-badge">${book.bookId}</span>
                                    </td>

                                    <%-- Book Name --%>
                                    <td>
                                        <div class="book-name">${book.bookName}</div>
                                    </td>

                                    <%-- Author --%>
                                    <td>
                                        <div style="display:flex; align-items:center; gap:8px;">
                                            <i class="bi bi-person-circle" style="color:var(--text-muted);"></i>
                                            ${book.bookAuthor}
                                        </div>
                                    </td>

                                    <%-- Category badge --%>
                                    <td>
                                        <span class="cat-badge cat-${book.category}">
                                            ${book.category}
                                        </span>
                                    </td>
                                </tr>
                            </c:forEach>

                            <%-- shown by JS when search has no match --%>
                            <tr id="noResult">
                                <td colspan="4">
                                    <i class="bi bi-search me-2"></i>No books match your search.
                                </td>
                            </tr>

                        </tbody>
                    </table>
                </div>

            </div><%-- /table-card --%>

        </c:when>

        <%-- ── No books yet ────────────────────────────────────────── --%>
        <c:otherwise>
            <div class="table-card">
                <div class="empty-state">
                    <div class="empty-icon">📚</div>
                    <h5>No books in the catalog yet</h5>
                    <p>Start by adding your first book to the library.</p>
                    <a href="${pageContext.request.contextPath}/addBook"
                       class="btn mt-2"
                       style="background:var(--primary);color:#fff;border-radius:8px;font-weight:600;padding:10px 28px;">
                        <i class="bi bi-plus-lg me-2"></i>Add First Book
                    </a>
                </div>
            </div>
        </c:otherwise>

    </c:choose>

</div>

<%-- FOOTER --%>
<footer>
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-6 mb-2 mb-md-0">
                <strong style="color:#fff; font-family:'Playfair Display',serif;">${libraryName}</strong>
            </div>
            <div class="col-md-6 text-md-end">
                <a href="${pageContext.request.contextPath}/home">Home</a> &nbsp;|&nbsp;
                <a href="${pageContext.request.contextPath}/addBook">Add Book</a> &nbsp;|&nbsp;
                <a href="${pageContext.request.contextPath}/viewBooks">View Books</a> &nbsp;|&nbsp;
                <a href="${pageContext.request.contextPath}/contact">Contact</a>
            </div>
        </div>
        <hr style="border-color:rgba(255,255,255,.1); margin:14px 0 10px;">
        <div class="text-center" style="font-size:.78rem;">
            &copy; 2025 ${libraryName}. Built with Spring MVC &amp; Bootstrap 5.
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    // Live search — filters rows by any column text
    document.getElementById('searchInput').addEventListener('input', function () {
        const query = this.value.toLowerCase().trim();
        const rows  = document.querySelectorAll('#tableBody tr:not(#noResult)');
        let   found = 0;

        rows.forEach(function (row) {
            const text = row.innerText.toLowerCase();
            if (text.includes(query)) {
                row.style.display = '';
                found++;
            } else {
                row.style.display = 'none';
            }
        });

        document.getElementById('noResult').style.display = found === 0 ? '' : 'none';
    });
</script>
</body>
</html>
