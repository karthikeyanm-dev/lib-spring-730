<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isELIgnored="false" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>${libraryName} — Home</title>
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

        .navbar { background: var(--primary) !important; padding: 14px 0; }
        .navbar-brand { font-family: 'Playfair Display', serif; font-size: 1.4rem; color: #fff !important; }
        .nav-link { color: rgba(255,255,255,.85) !important; font-weight: 500; font-size: .9rem; transition: .2s; }
        .nav-link:hover, .nav-link.active { color: var(--accent) !important; }

        .hero-section {
            background: linear-gradient(135deg, var(--primary) 60%, #2c5282 100%);
            color: #fff; padding: 90px 0 80px; position: relative; overflow: hidden;
        }
        .hero-section::before {
            content: ''; position: absolute; inset: 0;
            background: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='%23ffffff' fill-opacity='0.04'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/svg%3E");
        }
        .hero-badge { background: rgba(200,160,74,.2); color: var(--accent); border: 1px solid rgba(200,160,74,.4); border-radius: 50px; font-size: .8rem; font-weight: 600; padding: 5px 14px; display: inline-block; margin-bottom: 18px; }
        .hero-title { font-size: clamp(2rem, 5vw, 3.2rem); font-weight: 700; line-height: 1.2; margin-bottom: 18px; }
        .hero-title span { color: var(--accent); }
        .hero-subtitle { font-size: 1.05rem; color: rgba(255,255,255,.8); max-width: 520px; margin-bottom: 34px; }
        .hero-decoration { font-size: 11rem; opacity: .06; position: absolute; right: -30px; top: -20px; line-height: 1; }
        .btn-hero-primary { background: var(--accent); color: #fff; border: none; padding: 12px 28px; font-weight: 600; border-radius: 8px; transition: .2s; }
        .btn-hero-primary:hover { background: #b8903a; color: #fff; transform: translateY(-2px); }
        .btn-hero-outline { background: transparent; color: #fff; border: 2px solid rgba(255,255,255,.5); padding: 12px 28px; font-weight: 600; border-radius: 8px; transition: .2s; }
        .btn-hero-outline:hover { border-color: #fff; color: #fff; background: rgba(255,255,255,.1); }

        .stats-section { margin-top: -38px; position: relative; z-index: 10; }
        .stat-card { background: var(--card-bg); border-radius: 12px; padding: 24px 20px; text-align: center; box-shadow: 0 4px 20px rgba(0,0,0,.08); border-bottom: 3px solid var(--accent); transition: transform .2s; }
        .stat-card:hover { transform: translateY(-4px); }
        .stat-icon { font-size: 1.8rem; margin-bottom: 8px; }
        .stat-value { font-family: 'Playfair Display', serif; font-size: 2rem; font-weight: 700; color: var(--primary); line-height: 1; }
        .stat-label { font-size: .78rem; color: var(--text-muted); font-weight: 600; margin-top: 4px; text-transform: uppercase; letter-spacing: .06em; }

        .section-label { font-size: .75rem; font-weight: 700; color: var(--accent); text-transform: uppercase; letter-spacing: .12em; margin-bottom: 6px; }
        .section-title { font-size: 1.8rem; color: var(--primary); margin-bottom: 6px; }
        .section-divider { width: 48px; height: 3px; background: var(--accent); border-radius: 4px; margin-bottom: 32px; }

        .quick-link-card { background: var(--card-bg); border-radius: 12px; padding: 28px 20px; text-align: center; text-decoration: none; color: var(--text-main); box-shadow: 0 2px 12px rgba(0,0,0,.07); transition: all .2s; display: block; border: 2px solid transparent; }
        .quick-link-card:hover { border-color: var(--accent); color: var(--primary); transform: translateY(-3px); }
        .quick-link-card .ql-icon { font-size: 2.2rem; margin-bottom: 12px; color: var(--primary); }
        .quick-link-card h6 { font-weight: 600; margin-bottom: 4px; font-size: .92rem; }
        .quick-link-card small { color: var(--text-muted); font-size: .78rem; }

        .book-card { background: var(--card-bg); border-radius: 12px; overflow: hidden; box-shadow: 0 2px 12px rgba(0,0,0,.07); transition: transform .25s, box-shadow .25s; height: 100%; }
        .book-card:hover { transform: translateY(-6px); box-shadow: 0 10px 30px rgba(0,0,0,.13); }
        .book-cover { height: 130px; display: flex; align-items: center; justify-content: center; font-size: 3.5rem; background: #eef2ff; }
        .book-body { padding: 14px; }
        .book-title { font-size: .9rem; font-weight: 600; color: var(--text-main); margin-bottom: 3px; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
        .book-author { font-size: .78rem; color: var(--text-muted); margin-bottom: 8px; }
        .badge-genre { font-size: .68rem; background: #eef2ff; color: #4338ca; border-radius: 50px; padding: 3px 10px; font-weight: 600; }

        .announcement-card { background: var(--card-bg); border-radius: 10px; padding: 14px 18px; margin-bottom: 12px; border-left: 4px solid var(--accent); box-shadow: 0 2px 8px rgba(0,0,0,.05); display: flex; align-items: flex-start; gap: 12px; }
        .ann-icon { font-size: 1.3rem; flex-shrink: 0; }
        .ann-text  { font-size: .88rem; color: var(--text-main); line-height: 1.5; }

        .cta-banner { background: linear-gradient(135deg, var(--primary), #2c5282); color: #fff; border-radius: 16px; padding: 48px 40px; text-align: center; }
        .cta-banner h2 { font-size: 1.8rem; margin-bottom: 10px; }
        .cta-banner p  { color: rgba(255,255,255,.8); margin-bottom: 26px; font-size: .95rem; }

        footer { background: var(--primary); color: rgba(255,255,255,.7); font-size: .85rem; padding: 24px 0; }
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
                    <a class="nav-link active" href="${pageContext.request.contextPath}/home">
                        <i class="bi bi-house me-1"></i>Home
                    </a>
                </li>
                <li class="nav-item">
                    <a class="nav-link" href="${pageContext.request.contextPath}/addBook">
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

<%-- HERO --%>
<section class="hero-section">
    <div class="hero-decoration">📚</div>
    <div class="container">
        <div class="row">
            <div class="col-lg-7">
                <div class="hero-badge">
                    <i class="bi bi-stars me-1"></i>Welcome to ${libraryName}
                </div>
                <h1 class="hero-title">
                    ${libraryTagline}<br>
                    <span>Manage Books</span> Effortlessly.
                </h1>
                <p class="hero-subtitle">${heroMessage}</p>
                <div class="d-flex flex-wrap gap-3">
                    <a href="${pageContext.request.contextPath}/viewBooks" class="btn btn-hero-primary">
                        <i class="bi bi-search me-2"></i>Browse Books
                    </a>
                    <a href="${pageContext.request.contextPath}/addBook" class="btn btn-hero-outline">
                        <i class="bi bi-plus-lg me-2"></i>Add a Book
                    </a>
                </div>
            </div>
        </div>
    </div>
</section>

<%-- STATS --%>
<section class="stats-section">
    <div class="container">
        <div class="row g-3">
            <div class="col-6 col-md-3">
                <div class="stat-card">
                    <div class="stat-icon">📖</div>
                    <div class="stat-value">${totalBooks}</div>
                    <div class="stat-label">Total Books</div>
                </div>
            </div>
            <div class="col-6 col-md-3">
                <div class="stat-card">
                    <div class="stat-icon">👥</div>
                    <div class="stat-value">${totalMembers}</div>
                    <div class="stat-label">Members</div>
                </div>
            </div>
            <div class="col-6 col-md-3">
                <div class="stat-card">
                    <div class="stat-icon">📤</div>
                    <div class="stat-value">${booksIssued}</div>
                    <div class="stat-label">Books Issued</div>
                </div>
            </div>
            <div class="col-6 col-md-3">
                <div class="stat-card">
                    <div class="stat-icon">🆕</div>
                    <div class="stat-value">${newArrivals}</div>
                    <div class="stat-label">New Arrivals</div>
                </div>
            </div>
        </div>
    </div>
</section>

<%-- QUICK LINKS --%>
<section class="py-5 mt-2">
    <div class="container">
        <div class="row g-3 justify-content-center">
            <div class="col-6 col-md-3">
                <a href="${pageContext.request.contextPath}/addBook" class="quick-link-card">
                    <div class="ql-icon"><i class="bi bi-plus-circle-fill"></i></div>
                    <h6>Add Book</h6>
                    <small>Register a new title</small>
                </a>
            </div>
            <div class="col-6 col-md-3">
                <a href="${pageContext.request.contextPath}/viewBooks" class="quick-link-card">
                    <div class="ql-icon"><i class="bi bi-journals"></i></div>
                    <h6>View All Books</h6>
                    <small>Browse the full catalog</small>
                </a>
            </div>
            <div class="col-6 col-md-3">
                <a href="${pageContext.request.contextPath}/contact" class="quick-link-card">
                    <div class="ql-icon"><i class="bi bi-envelope-fill"></i></div>
                    <h6>Contact Us</h6>
                    <small>Get in touch with us</small>
                </a>
            </div>
        </div>
    </div>
</section>

<%-- FEATURED BOOKS --%>
<section class="pb-5">
    <div class="container">
        <div class="section-label">Curated Picks</div>
        <h2 class="section-title">Featured Books</h2>
        <div class="section-divider"></div>
        <div class="row g-3">
            <c:forEach var="book" items="${featuredBooks}">
                <div class="col-6 col-md-4 col-lg-2">
                    <div class="book-card">
                        <div class="book-cover">📕</div>
                        <div class="book-body">
                            <div class="book-title" title="${book[0]}">${book[0]}</div>
                            <div class="book-author">${book[1]}</div>
                            <span class="badge-genre">${book[2]}</span>
                        </div>
                    </div>
                </div>
            </c:forEach>
        </div>
        <div class="text-center mt-4">
            <a href="${pageContext.request.contextPath}/viewBooks" class="btn btn-outline-primary px-4">
                View All Books <i class="bi bi-arrow-right ms-1"></i>
            </a>
        </div>
    </div>
</section>

<%-- ANNOUNCEMENTS + CTA --%>
<section class="pb-5">
    <div class="container">
        <div class="row g-4">
            <div class="col-lg-5">
                <div class="section-label">Notice Board</div>
                <h2 class="section-title">Announcements</h2>
                <div class="section-divider"></div>
                <c:forEach var="ann" items="${announcements}">
                    <div class="announcement-card">
                        <div class="ann-icon">${ann[0]}</div>
                        <div class="ann-text">${ann[1]}</div>
                    </div>
                </c:forEach>
            </div>
            <div class="col-lg-7 d-flex align-items-center">
                <div class="cta-banner w-100">
                    <div style="font-size:3rem; margin-bottom:16px;">📚</div>
                    <h2>Have a Book to Contribute?</h2>
                    <p>Add new titles to the library catalog and help grow the community's knowledge.</p>
                    <a href="${pageContext.request.contextPath}/addBook" class="btn btn-hero-primary me-2">
                        <i class="bi bi-plus-lg me-1"></i>Add a Book
                    </a>
                    <a href="${pageContext.request.contextPath}/contact" class="btn btn-hero-outline">
                        <i class="bi bi-chat-dots me-1"></i>Contact Us
                    </a>
                </div>
            </div>
        </div>
    </div>
</section>

<%-- FOOTER --%>
<footer>
    <div class="container">
        <div class="row align-items-center">
            <div class="col-md-6 mb-2 mb-md-0">
                <strong style="color:#fff; font-family:'Playfair Display',serif;">${libraryName}</strong>
                &nbsp;·&nbsp; ${libraryTagline}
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
</body>
</html>
