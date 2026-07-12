<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: #f7f8fc; }
        .en-navbar {
            background: #1a202c;
            padding: 0 2rem; height: 64px;
            display: flex; align-items: center; justify-content: space-between;
            position: sticky; top: 0; z-index: 1000;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }
        .en-logo { font-size: 1.3rem; font-weight: 800; color: #4255ff; text-decoration: none; letter-spacing: -0.5px; }
        .en-logo span { color: #fff; }
        .nav-link-pill {
            font-size: 0.85rem; font-weight: 500; padding: 7px 16px;
            border-radius: 8px; text-decoration: none; transition: all 0.2s;
            color: rgba(255,255,255,0.75);
        }
        .nav-link-pill:hover { background: rgba(255,255,255,0.1); color: #fff; }
        .nav-link-pill.active { background: #4255ff; color: #fff; }
        .nav-link-danger { background: rgba(239,68,68,0.15); color: #fca5a5; }
        .nav-link-danger:hover { background: rgba(239,68,68,0.3); color: #fff; }

        .page-header {
            background: linear-gradient(135deg, #1a202c 0%, #2d3748 100%);
            color: #fff; padding: 36px 0;
        }
        .page-header h2 { font-size: 1.6rem; font-weight: 800; margin: 0 0 4px; }
        .page-header p { opacity: 0.6; margin: 0; font-size: 0.9rem; }

        /* Stat cards */
        .stat-card {
            background: #fff; border-radius: 14px; border: 1px solid #e2e8f0;
            padding: 24px; display: flex; align-items: center; gap: 16px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.04);
        }
        .stat-icon { width: 52px; height: 52px; border-radius: 14px; display: flex; align-items: center; justify-content: center; font-size: 1.4rem; flex-shrink: 0; }
        .stat-num { font-size: 1.8rem; font-weight: 800; color: #1a202c; line-height: 1; }
        .stat-label { font-size: 0.8rem; color: #718096; margin-top: 4px; font-weight: 500; }

        /* Table card */
        .data-card { background: #fff; border-radius: 14px; border: 1px solid #e2e8f0; box-shadow: 0 2px 8px rgba(0,0,0,0.04); overflow: hidden; }
        .data-card-header {
            padding: 18px 24px; border-bottom: 1px solid #f0f2f5;
            display: flex; justify-content: space-between; align-items: center;
        }
        .data-card-header h5 { font-size: 1rem; font-weight: 700; color: #1a202c; margin: 0; }
        table { font-size: 0.875rem; }
        thead th { background: #f8fafc !important; color: #4a5568 !important; font-weight: 600; font-size: 0.78rem; text-transform: uppercase; letter-spacing: 0.05em; border-bottom: 2px solid #e2e8f0 !important; }
        tbody tr:hover { background: #f8fafc; }
        td { vertical-align: middle !important; color: #2d3748; border-color: #f0f2f5 !important; }
        .badge-status { font-size: 0.75rem; font-weight: 600; padding: 4px 12px; border-radius: 20px; }
        .btn-tbl { font-size: 0.8rem; font-weight: 600; padding: 5px 14px; border-radius: 7px; text-decoration: none; border: 1.5px solid; }
        .btn-tbl-info { color: #4255ff; border-color: #c7d2fe; }
        .btn-tbl-info:hover { background: #eff2ff; color: #4255ff; }
        .btn-tbl-warn { color: #d97706; border-color: #fde68a; }
        .btn-tbl-warn:hover { background: #fffbeb; color: #d97706; }
        .btn-tbl-del { color: #dc2626; border-color: #fecaca; }
        .btn-tbl-del:hover { background: #fff1f2; color: #dc2626; }
        .btn-add {
            background: #4255ff; color: #fff; font-weight: 600; font-size: 0.875rem;
            padding: 9px 20px; border-radius: 9px; text-decoration: none; border: none;
        }
        .btn-add:hover { background: #3344ee; color: #fff; }
    </style>
</head>
<body>

<!-- NAVBAR -->
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/admin/admin_dashboard" class="en-logo">Edu<span>Nexus</span></a>
    <nav style="display:flex; align-items:center; gap:6px;">
        <a href="${pageContext.request.contextPath}/admin/admin_dashboard" class="nav-link-pill active">
            <i class="fas fa-tachometer-alt me-1"></i>Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/courses" class="nav-link-pill">
            <i class="fas fa-book me-1"></i>Khóa học
        </a>
        <a href="${pageContext.request.contextPath}/admin/user_management" class="nav-link-pill">
            <i class="fas fa-users me-1"></i>Người dùng
        </a>
        <a href="${pageContext.request.contextPath}/logout" class="nav-link-pill nav-link-danger">
            <i class="fas fa-sign-out-alt me-1"></i>Đăng xuất
        </a>
    </nav>
</header>

<!-- PAGE HEADER -->
<div class="page-header">
    <div class="container">
        <h2><i class="fas fa-shield-alt me-2"></i>Admin Dashboard</h2>
        <p>Quản lý toàn bộ hệ thống EduNexus</p>
    </div>
</div>

<div class="container" style="padding: 32px 15px 60px;">

    <!-- STAT CARDS -->
    <div class="row g-3 mb-4">
        <div class="col-6 col-md-3">
            <div class="stat-card">
                <div class="stat-icon" style="background:#eff2ff;">📚</div>
                <div>
                    <div class="stat-num">${courseList.size()}</div>
                    <div class="stat-label">Khóa học</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-3">
            <div class="stat-card">
                <div class="stat-icon" style="background:#f0fdf4;">✅</div>
                <div>
                    <div class="stat-num">
                        <c:set var="pub" value="0"/>
                        <c:forEach var="c" items="${courseList}">
                            <c:if test="${c.status == 'PUBLISHED'}"><c:set var="pub" value="${pub + 1}"/></c:if>
                        </c:forEach>
                        ${pub}
                    </div>
                    <div class="stat-label">Đã xuất bản</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-3">
            <div class="stat-card">
                <div class="stat-icon" style="background:#faf5ff;">✏️</div>
                <div>
                    <div class="stat-num">${courseList.size() - pub}</div>
                    <div class="stat-label">Bản nháp</div>
                </div>
            </div>
        </div>
        <div class="col-6 col-md-3">
            <div class="stat-card">
                <div class="stat-icon" style="background:#fff7ed;">👥</div>
                <div>
                    <div class="stat-num">—</div>
                    <div class="stat-label">Tổng người dùng</div>
                </div>
            </div>
        </div>
    </div>

    <!-- COURSE TABLE -->
    <div class="data-card">
        <div class="data-card-header">
            <h5><i class="fas fa-layer-group me-2 text-primary"></i>Tất cả khóa học</h5>
            <a href="${pageContext.request.contextPath}/course_new" class="btn-add">
                <i class="fas fa-plus me-1"></i>Thêm khóa học
            </a>
        </div>
        <c:choose>
            <c:when test="${empty courseList}">
                <div class="text-center py-5" style="color:#a0aec0;">
                    <i class="fas fa-box-open fa-2x mb-3 d-block opacity-50"></i>
                    Chưa có khóa học nào.
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="table table-hover mb-0">
                        <thead>
                            <tr>
                                <th style="width:55px; padding-left:24px;">ID</th>
                                <th>Tiêu đề</th>
                                <th style="width:150px;">Danh mục</th>
                                <th style="width:130px;">Trạng thái</th>
                                <th class="text-center" style="width:220px;">Hành động</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="course" items="${courseList}">
                                <tr>
                                    <td style="padding-left:24px; color:#a0aec0; font-weight:600;">#${course.id}</td>
                                    <td style="font-weight:600; color:#1a202c;"><c:out value="${course.title}"/></td>
                                    <td>
                                        <span style="font-size:0.78rem; background:#f1f5f9; padding:3px 10px; border-radius:6px; color:#64748b; font-weight:500;">
                                            <c:out value="${course.category}"/>
                                        </span>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${course.status == 'PUBLISHED'}">
                                                <span class="badge-status" style="background:#dcfce7; color:#16a34a;">Đã xuất bản</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="badge-status" style="background:#f1f5f9; color:#64748b;">Bản nháp</span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td class="text-center">
                                        <div style="display:flex; gap:6px; justify-content:center;">
                                            <a href="${pageContext.request.contextPath}/course_detail?id=${course.id}" class="btn-tbl btn-tbl-info">Chi tiết</a>
                                            <a href="${pageContext.request.contextPath}/edit_course?id=${course.id}" class="btn-tbl btn-tbl-warn">Sửa</a>
                                            <a href="${pageContext.request.contextPath}/course_delete?id=${course.id}"
                                               class="btn-tbl btn-tbl-del"
                                               onclick="return confirm('Xóa khóa học này?');">Xóa</a>
                                        </div>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
