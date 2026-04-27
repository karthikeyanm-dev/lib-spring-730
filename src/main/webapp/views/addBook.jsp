<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${libraryName} — Add Book</title>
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

        /* Navbar */
        .navbar { background: var(--primary) !important; padding: 14px 0; }
        .navbar-brand { font-family: 'Playfair Display', serif; font-size: 1.4rem; color: #fff !important; }
        .nav-link { color: rgba(255,255,255,.85) !important; font-weight: 500; font-size: .9rem; transition: .2s; }
        .nav-link:hover, .nav-link.active { color: var(--accent) !important; }

        /* Page Header */
        .page-header {
            background: linear-gradient(135deg, var(--primary) 60%, #2c5282 100%);
            color: #fff;
            padding: 48px 0 42px;
        }
        .page-header h1 { font-size: 2rem; margin-bottom: 6px; }
        .page-header p  { color: rgba(255,255,255,.75); font-size: .95rem; margin: 0; }
        .breadcrumb-item a { color: var(--accent); text-decoration: none; }
        .breadcrumb-item.active { color: rgba(255,255,255,.6); }

        /* Form Card */
        .form-card {
            background: var(--card-bg);
            border-radius: 16px;
            box-shadow: 0 4px 24px rgba(0,0,0,.08);
            padding: 40px;
        }
        .form-label { font-weight: 600; font-size: .88rem; color: var(--text-main); margin-bottom: 6px; }
        .form-control, .form-select {
            border: 1.5px solid #e5e7eb;
            border-radius: 8px;
            padding: 11px 14px;
            font-size: .92rem;
            transition: border-color .2s, box-shadow .2s;
            background-color: #fafafa;
        }
        .form-control:focus, .form-select:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(30,58,95,.1);
            background-color: #fff;
        }
        .form-control.is-invalid, .form-select.is-invalid { border-color: #dc3545; }
        .invalid-feedback { font-size: .78rem; }
        .required-star { color: #dc3545; margin-left: 2px; }

        /* Input with icon */
        .input-group-text {
            background: var(--primary);
            color: #fff;
            border: none;
            border-radius: 8px 0 0 8px;
            padding: 11px 14px;
        }
        .input-group .form-control  { border-radius: 0 8px 8px 0; }
        .input-group .form-select   { border-radius: 0 8px 8px 0; }

        /* Buttons */
        .btn-submit {
            background: var(--primary);
            color: #fff; border: none;
            padding: 12px 36px;
            font-weight: 600; border-radius: 8px;
            font-size: .95rem; transition: .2s;
        }
        .btn-submit:hover { background: #16305a; color: #fff; transform: translateY(-1px); }
        .btn-reset {
            background: transparent;
            color: var(--text-muted);
            border: 1.5px solid #e5e7eb;
            padding: 12px 28px;
            font-weight: 600; border-radius: 8px;
            font-size: .95rem; transition: .2s;
        }
        .btn-reset:hover { border-color: #aaa; color: var(--text-main); }

        /* Footer */
        footer { background: var(--primary); color: rgba(255,255,255,.7); font-size: .85rem; padding: 24px 0; margin-top: 60px; }
        footer a { color: var(--accent); text-decoration: none; }
    </style>
</head>
<body>

<%-- NAVBAR --%>
<c:if test="${not empty error}">
    <script>
        alert("${error}");
    </script>
</c:if>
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
                    <a class="nav-link active" href="${pageContext.request.contextPath}/addBook">
                        <i class="bi bi-plus-circle me-1"></i>Add Book
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/viewBooks">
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
                <li class="breadcrumb-item active">Add Book</li>
            </ol>
        </nav>
        <h1><i class="bi bi-plus-circle me-2"></i>Add New Book</h1>
        <p>Register a new book into the <strong>${libraryName}</strong> catalog.</p>
    </div>
</section>

<%-- SUCCESS ALERT --%>
<c:if test="${not empty successMessage}">
    <div class="container mt-3">
        <div class="alert alert-success alert-dismissible fade show d-flex align-items-center gap-2">
            <i class="bi bi-check-circle-fill"></i>
            <span>${successMessage}</span>
            <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
        </div>
    </div>
</c:if>

<%-- FORM --%>
<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-6 col-md-8">
            <div class="form-card">

                <h5 class="mb-1" style="color:var(--primary);">Book Information</h5>
                <p class="mb-4" style="font-size:.85rem; color:var(--text-muted);">
                    All fields marked <span style="color:#dc3545;">*</span> are required.
                </p>

                <%--
                    action  → GET /saveBook
                    reads   → bookId, bookName, bookAuthor, category
                    saves   → redirects to /viewBooks
                --%>
                <form action="${pageContext.request.contextPath}/saveBook"
                      method="get"
                      id="addBookForm"
                      novalidate>

                    <%-- Book ID --%>
                    <div class="mb-3">
                        <label class="form-label">
                            Book ID <span class="required-star">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-hash"></i></span>
                            <input type="number"
                                   class="form-control"
                                   name="bookId"
                                   id="bookId"
                                   placeholder="e.g. 101"
                                   min="1"
                                   required>
                            <div class="invalid-feedback">Please enter a Book ID.</div>
                        </div>
                    </div>

                    <%-- Book Name --%>
                    <div class="mb-3">
                        <label class="form-label">
                            Book Name <span class="required-star">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-book"></i></span>
                            <input type="text"
                                   class="form-control"
                                   name="bookName"
                                   id="bookName"
                                   placeholder="e.g. Atomic Habits"
                                   required>
                            <div class="invalid-feedback">Please enter the book name.</div>
                        </div>
                    </div>

                    <%-- Book Author --%>
                    <div class="mb-3">
                        <label class="form-label">
                            Book Author <span class="required-star">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-person"></i></span>
                            <input type="text"
                                   class="form-control"
                                   name="bookAuthor"
                                   id="bookAuthor"
                                   placeholder="e.g. James Clear"
                                   required>
                            <div class="invalid-feedback">Please enter the author name.</div>
                        </div>
                    </div>

                    <%-- Category --%>
                    <div class="mb-4">
                        <label class="form-label">
                            Category <span class="required-star">*</span>
                        </label>
                        <div class="input-group">
                            <span class="input-group-text"><i class="bi bi-tag"></i></span>
                            <select class="form-select" name="category" id="category" required>
                                <option value="" disabled selected>Select a category</option>
                                <option value="Fiction">Fiction</option>
                                <option value="Non-Fiction">Non-Fiction</option>
                                <option value="Self-Help">Self-Help</option>
                                <option value="History">History</option>
                                <option value="Science">Science</option>
                                <option value="Technology">Technology</option>
                                <option value="Biography">Biography</option>
                                <option value="Classic">Classic</option>
                                <option value="Other">Other</option>
                            </select>
                            <div class="invalid-feedback">Please select a category.</div>
                        </div>
                    </div>

                    <%-- Buttons --%>
                    <div class="d-flex gap-3">
                        <button type="submit" class="btn btn-submit flex-grow-1">
                            <i class="bi bi-floppy me-2"></i>Save Book
                        </button>
                        <button type="reset" class="btn btn-reset" onclick="clearValidation()">
                            <i class="bi bi-arrow-counterclockwise"></i>
                        </button>
                    </div>

                </form>
            </div>

            <%-- View All link below card --%>
            <div class="text-center mt-3">
                <a href="${pageContext.request.contextPath}/viewBooks"
                   style="font-size:.88rem; color:var(--primary); text-decoration:none; font-weight:600;">
                    <i class="bi bi-collection me-1"></i>View All Books
                </a>
            </div>
        </div>
    </div>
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
            &copy; 2025 ${libraryName}. Built with 💙 By Karthi.
        </div>
    </div>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script>
    (function () {
        const form = document.getElementById('addBookForm');
        form.addEventListener('submit', function (e) {
            if (!form.checkValidity()) {
                e.preventDefault();
                e.stopPropagation();
            }
            form.classList.add('was-validated');
        });
    })();

    function clearValidation() {
        document.getElementById('addBookForm').classList.remove('was-validated');
    }
</script>

</body>
</html>
