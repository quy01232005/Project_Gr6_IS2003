<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>EduNexus — Nền tảng học tập trực tuyến</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: #f7f8fc; color: #1a202c; margin: 0; }

        /* NAVBAR */
        .en-navbar {
            background: #ffffff;
            border-bottom: 1px solid #e2e8f0;
            padding: 0 2rem;
            height: 64px;
            display: flex;
            align-items: center;
            justify-content: space-between;
            position: sticky;
            top: 0;
            z-index: 1000;
            box-shadow: 0 1px 4px rgba(0,0,0,0.06);
        }
        .en-logo { font-size: 1.4rem; font-weight: 800; color: #4255ff; text-decoration: none; letter-spacing: -0.5px; }
        .en-logo span { color: #1a202c; }

        /* HERO */
        .hero {
            background: linear-gradient(135deg, #4255ff 0%, #6875f5 50%, #a78bfa 100%);
            color: white;
            padding: 90px 0 80px;
            text-align: center;
        }
        .hero h1 { font-size: 3rem; font-weight: 800; margin-bottom: 1rem; letter-spacing: -1px; line-height: 1.15; }
        .hero p { font-size: 1.2rem; opacity: 0.9; max-width: 580px; margin: 0 auto 2.5rem; line-height: 1.6; }
        .hero-btns { display: flex; gap: 12px; justify-content: center; flex-wrap: wrap; }
        .btn-hero-primary {
            background: #ffffff; color: #4255ff; font-weight: 700;
            padding: 14px 32px; border-radius: 10px; border: none;
            font-size: 1rem; text-decoration: none;
            transition: transform 0.2s, box-shadow 0.2s;
        }
        .btn-hero-primary:hover { transform: translateY(-2px); box-shadow: 0 8px 20px rgba(0,0,0,0.2); color: #3344ee; }
        .btn-hero-outline {
            background: transparent; color: #ffffff; font-weight: 600;
            padding: 14px 28px; border-radius: 10px; border: 2px solid rgba(255,255,255,0.6);
            font-size: 1rem; text-decoration: none; transition: all 0.2s;
        }
        .btn-hero-outline:hover { background: rgba(255,255,255,0.15); border-color: #fff; color: #fff; }

        /* STATS BAR */
        .stats-bar { background: #fff; border-bottom: 1px solid #e2e8f0; padding: 20px 0; }
        .stat-item { text-align: center; }
        .stat-num { font-size: 1.6rem; font-weight: 800; color: #4255ff; }
        .stat-label { font-size: 0.8rem; color: #718096; margin-top: 2px; }

        /* COURSES SECTION */
        .section-title { font-size: 1.75rem; font-weight: 700; text-align: center; margin-bottom: 8px; }
        .section-sub { text-align: center; color: #718096; margin-bottom: 2.5rem; font-size: 1rem; }

        /* COURSE CARD */
        .course-card {
            background: #fff;
            border-radius: 14px;
            border: 1px solid #e2e8f0;
            overflow: hidden;
            transition: transform 0.25s ease, box-shadow 0.25s ease;
            height: 100%;
            display: flex;
            flex-direction: column;
        }
        .course-card:hover { transform: translateY(-6px); box-shadow: 0 16px 40px rgba(66,85,255,0.12); }
        .course-card-top {
            height: 140px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 3.5rem;
        }
        .course-card-body { padding: 20px; flex-grow: 1; display: flex; flex-direction: column; }
        .course-tag { font-size: 0.72rem; font-weight: 600; color: #4255ff; background: #eff2ff;
                      padding: 3px 10px; border-radius: 20px; display: inline-block; margin-bottom: 10px; }
        .course-title { font-size: 1rem; font-weight: 700; color: #1a202c; margin-bottom: 8px; line-height: 1.4; }
        .course-desc { font-size: 0.875rem; color: #718096; flex-grow: 1; line-height: 1.55;
                       overflow: hidden; display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; }
        .course-footer { padding: 16px 20px; border-top: 1px solid #f0f2f5; display: flex; justify-content: space-between; align-items: center; }
        .btn-enroll {
            background: #4255ff; color: #fff; font-weight: 600; font-size: 0.85rem;
            padding: 8px 20px; border-radius: 8px; border: none; text-decoration: none;
            transition: background 0.2s, transform 0.2s;
        }
        .btn-enroll:hover { background: #3344ee; transform: translateY(-1px); color: #fff; }

        /* CTA SECTION */
        .cta-section { background: linear-gradient(135deg, #1a202c 0%, #2d3748 100%); color: white; padding: 80px 0; text-align: center; }
        .cta-section h2 { font-size: 2.2rem; font-weight: 800; margin-bottom: 1rem; }
        .cta-section p { opacity: 0.8; max-width: 500px; margin: 0 auto 2rem; }

        /* FOOTER */
        footer { background: #1a202c; color: #a0aec0; text-align: center; padding: 24px; font-size: 0.85rem; }

        /* GRADIENT BACKGROUNDS PER CATEGORY */
        .bg-cat-1 { background: linear-gradient(135deg, #4255ff22, #6875f522); }
        .bg-cat-2 { background: linear-gradient(135deg, #f59e0b22, #fbbf2422); }
        .bg-cat-3 { background: linear-gradient(135deg, #10b98122, #34d39922); }
        .bg-cat-4 { background: linear-gradient(135deg, #ef444422, #f8717122); }
    </style>
</head>
<body>

<!-- NAVBAR -->
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/home" class="en-logo">Edu<span>Nexus</span></a>
    <div style="display:flex; gap: 10px; align-items: center;">
        <a href="${pageContext.request.contextPath}/login" 
           style="color:#4255ff; font-weight:600; text-decoration:none; padding: 8px 16px; border-radius:8px; border: 1px solid #4255ff; font-size:0.9rem;">
            Đăng nhập
        </a>
        <a href="${pageContext.request.contextPath}/register"
           style="background:#4255ff; color:#fff; font-weight:600; text-decoration:none; padding: 8px 18px; border-radius:8px; font-size:0.9rem;">
            Đăng ký miễn phí
        </a>
    </div>
</header>

<!-- HERO SECTION -->
<section class="hero">
    <div class="container">
        <h1>Học mọi thứ,<br>Bất cứ lúc nào.</h1>
        <p>Nền tảng học tập trực tuyến hàng đầu với hàng trăm khóa học chất lượng cao từ các chuyên gia đầu ngành.</p>
        <div class="hero-btns">
            <a href="#courses" class="btn-hero-primary">
                <i class="fas fa-search me-2"></i>Khám phá khóa học
            </a>
            <a href="${pageContext.request.contextPath}/register" class="btn-hero-outline">
                <i class="fas fa-user-plus me-2"></i>Đăng ký miễn phí
            </a>
        </div>
    </div>
</section>

<!-- STATS BAR -->
<div class="stats-bar">
    <div class="container">
        <div class="row g-3">
            <div class="col-6 col-md-3 stat-item">
                <div class="stat-num">${courses.size()}+</div>
                <div class="stat-label">Khóa học</div>
            </div>
            <div class="col-6 col-md-3 stat-item">
                <div class="stat-num">1,200+</div>
                <div class="stat-label">Học viên</div>
            </div>
            <div class="col-6 col-md-3 stat-item">
                <div class="stat-num">50+</div>
                <div class="stat-label">Giảng viên</div>
            </div>
            <div class="col-6 col-md-3 stat-item">
                <div class="stat-num">4.8⭐</div>
                <div class="stat-label">Đánh giá TB</div>
            </div>
        </div>
    </div>
</div>

<!-- COURSES SECTION -->
<section id="courses" style="padding: 64px 0;">
    <div class="container">
        <h2 class="section-title">Khóa học nổi bật</h2>
        <p class="section-sub">Lựa chọn từ hàng trăm khóa học được kiểm duyệt bởi chuyên gia</p>

        <c:choose>
            <c:when test="${empty courses}">
                <div class="alert alert-info text-center py-5 rounded-4">
                    <i class="fas fa-info-circle fa-2x mb-3 d-block"></i>
                    Chưa có khóa học nào được xuất bản. Vui lòng quay lại sau!
                </div>
            </c:when>
            <c:otherwise>
                <div class="row row-cols-1 row-cols-sm-2 row-cols-lg-3 g-4">
                    <c:forEach var="c" items="${courses}" varStatus="st">
                        <div class="col">
                            <div class="course-card">
                                <div class="course-card-top bg-cat-${(st.index % 4) + 1}">
                                    <c:choose>
                                        <c:when test="${st.index % 4 == 0}">📘</c:when>
                                        <c:when test="${st.index % 4 == 1}">🎓</c:when>
                                        <c:when test="${st.index % 4 == 2}">💻</c:when>
                                        <c:otherwise>🚀</c:otherwise>
                                    </c:choose>
                                </div>
                                <div class="course-card-body">
                                    <span class="course-tag"><c:out value="${c.category}"/></span>
                                    <div class="course-title"><c:out value="${c.title}"/></div>
                                    <div class="course-desc"><c:out value="${c.description}"/></div>
                                </div>
                                <div class="course-footer">
                                    <span style="font-size:0.8rem; color:#718096;">
                                        <i class="fas fa-check-circle text-success me-1"></i>Đã xác nhận
                                    </span>
                                    <a href="${pageContext.request.contextPath}/login?redirect=course&courseId=${c.id}"
                                       class="btn-enroll">
                                        Đăng ký học →
                                    </a>
                                </div>
                            </div>
                        </div>
                    </c:forEach>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</section>

<!-- CTA SECTION -->
<section class="cta-section">
    <div class="container">
        <h2>Sẵn sàng bắt đầu<br>hành trình học tập?</h2>
        <p>Tham gia cộng đồng học viên EduNexus ngay hôm nay, hoàn toàn miễn phí!</p>
        <a href="${pageContext.request.contextPath}/register"
           style="background:#4255ff; color:#fff; font-weight:700; padding: 16px 40px; border-radius: 12px; text-decoration:none; font-size:1.05rem; display:inline-block; transition: transform 0.2s;"
           onmouseover="this.style.transform='translateY(-2px)'" onmouseout="this.style.transform='none'">
            <i class="fas fa-rocket me-2"></i>Tạo tài khoản ngay — Miễn phí
        </a>
        <div style="margin-top: 1.5rem;">
            <a href="${pageContext.request.contextPath}/login" style="color: #a0aec0; text-decoration: none; font-size: 0.9rem;">
                Đã có tài khoản? <span style="color: #6875f5; font-weight: 600;">Đăng nhập tại đây →</span>
            </a>
        </div>
    </div>
</section>

<footer>
    <p class="mb-0">© 2025 EduNexus — Nền tảng học tập trực tuyến | ITA301 Group 6</p>
</footer>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
