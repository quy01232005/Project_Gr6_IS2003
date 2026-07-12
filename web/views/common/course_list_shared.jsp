<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách khóa học - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: #f7f8fc; }
        .en-navbar {
            background: #ffffff;
            border-bottom: 1px solid #e2e8f0;
            padding: 0 2rem; height: 64px;
            display: flex; align-items: center; justify-content: space-between;
            position: sticky; top: 0; z-index: 1000;
            box-shadow: 0 1px 4px rgba(0,0,0,0.06);
        }
        .en-logo { font-size: 1.3rem; font-weight: 800; color: #4255ff; text-decoration: none; letter-spacing: -0.5px; }
        .en-logo span { color: #1a202c; }
        .nav-role-badge {
            font-size: 0.75rem; font-weight: 600; padding: 3px 10px; border-radius: 20px;
        }
        .role-admin  { background:#fef3c7; color:#92400e; }
        .role-sme    { background:#e0e7ff; color:#3730a3; }
        .role-student{ background:#dcfce7; color:#166534; }

        .page-header {
            background: linear-gradient(135deg, #1a202c 0%, #2d3748 100%);
            color: #fff; padding: 36px 0;
        }
        .page-header h2 { font-size: 1.6rem; font-weight: 800; margin: 0 0 4px; }
        .page-header p { opacity: 0.7; margin: 0; font-size: 0.9rem; }

        .course-card {
            background: #fff; border-radius: 14px; border: 1px solid #e2e8f0;
            transition: transform 0.25s, box-shadow 0.25s;
            height: 100%; overflow: hidden;
        }
        .course-card:hover { transform: translateY(-5px); box-shadow: 0 16px 40px rgba(66,85,255,0.10); }
        .course-card-band {
            height: 8px;
            background: linear-gradient(90deg, #4255ff, #6875f5);
        }
        .course-card-body { padding: 20px; }
        .course-category {
            font-size: 0.72rem; font-weight: 600; color: #4255ff;
            background: #eff2ff; padding: 3px 10px; border-radius: 20px;
            display: inline-block; margin-bottom: 10px;
        }
        .course-title { font-size: 1rem; font-weight: 700; color: #1a202c; margin-bottom: 8px; }
        .course-desc {
            font-size: 0.875rem; color: #718096; line-height: 1.55;
            overflow: hidden; display: -webkit-box;
            -webkit-line-clamp: 2; -webkit-box-orient: vertical; margin-bottom: 16px;
        }
        .course-footer {
            display: flex; justify-content: space-between; align-items: center;
            padding: 14px 20px; border-top: 1px solid #f0f2f5;
        }
        .btn-detail {
            background: #4255ff; color: #fff; font-size: 0.85rem; font-weight: 600;
            padding: 7px 18px; border-radius: 8px; border: none; text-decoration: none;
            transition: background 0.2s;
        }
        .btn-detail:hover { background: #3344ee; color: #fff; }
        .btn-edit { font-size: 0.82rem; color: #718096; text-decoration: none; }
        .btn-edit:hover { color: #4255ff; }
    </style>
</head>
<body>

<!-- NAVBAR -->
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/courses" class="en-logo">Edu<span>Nexus</span></a>
    <div style="display:flex; align-items:center; gap:12px;">
        <c:choose>
            <c:when test="${user.role == 'ADMIN'}"><span class="nav-role-badge role-admin"><i class="fas fa-shield-alt me-1"></i>ADMIN</span></c:when>
            <c:when test="${user.role == 'SME'}"><span class="nav-role-badge role-sme"><i class="fas fa-chalkboard-teacher me-1"></i>SME</span></c:when>
            <c:otherwise><span class="nav-role-badge role-student"><i class="fas fa-user-graduate me-1"></i>Học viên</span></c:otherwise>
        </c:choose>
        <span style="font-size:0.9rem; font-weight:600; color:#2d3748;"><c:out value="${user.fullName}"/></span>
        <c:choose>
            <c:when test="${user.role == 'ADMIN'}">
                <a href="${pageContext.request.contextPath}/admin/admin_dashboard" style="font-size:0.85rem; color:#4255ff; text-decoration:none;">Dashboard</a>
            </c:when>
            <c:when test="${user.role == 'STUDENT'}">
                <a href="${pageContext.request.contextPath}/student/student_dashboard" style="font-size:0.85rem; color:#4255ff; text-decoration:none; margin-right: 12px;">Dashboard</a>
                <a href="${pageContext.request.contextPath}/student/assignments" style="font-size:0.85rem; color:#4255ff; text-decoration:none; margin-right: 12px;">Bài tập của tôi</a>
                <a href="${pageContext.request.contextPath}/student/progress" style="font-size:0.85rem; color:#4255ff; text-decoration:none;">Tiến độ học tập</a>
            </c:when>
        </c:choose>
        <a href="${pageContext.request.contextPath}/logout" style="font-size:0.85rem; color:#718096; text-decoration:none;"><i class="fas fa-sign-out-alt"></i></a>
    </div>
</header>

<!-- PAGE HEADER -->
<div class="page-header">
    <div class="container">
        <div class="d-flex justify-content-between align-items-center flex-wrap gap-3">
            <div>
                <h2>
                    <c:choose>
                        <c:when test="${user.role == 'ADMIN'}"><i class="fas fa-layer-group me-2"></i>Tất cả khóa học</c:when>
                        <c:when test="${user.role == 'SME'}"><i class="fas fa-chalkboard-teacher me-2"></i>Khóa học của tôi</c:when>
                        <c:otherwise><i class="fas fa-graduation-cap me-2"></i>Khóa học đang mở</c:otherwise>
                    </c:choose>
                </h2>
                <p>${courseList.size()} khóa học hiện có</p>
            </div>
            <c:if test="${user.role == 'SME' || user.role == 'ADMIN'}">
                <a href="${pageContext.request.contextPath}/course_new"
                   style="background:#4255ff; color:#fff; font-weight:700; padding:10px 24px; border-radius:10px; text-decoration:none; font-size:0.9rem;">
                    <i class="fas fa-plus me-2"></i>Thêm khóa học
                </a>
            </c:if>
        </div>
    </div>
</div>

<!-- COURSE GRID -->
<div class="container" style="padding: 36px 15px 60px;">
    <c:choose>
        <c:when test="${empty courseList}">
            <div class="text-center py-5" style="color:#a0aec0;">
                <i class="fas fa-box-open fa-3x mb-3 d-block"></i>
                <h5>Chưa có khóa học nào</h5>
                <p style="font-size:0.9rem;">Hiện tại chưa có khóa học nào được công bố.</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                <c:forEach var="course" items="${courseList}">
                    <div class="col">
                        <div class="course-card">
                            <div class="course-card-band"></div>
                            <div class="course-card-body">
                                <span class="course-category"><c:out value="${course.category}"/></span>
                                <div class="course-title"><c:out value="${course.title}"/></div>
                                <div class="course-desc"><c:out value="${course.description}"/></div>
                            </div>
                            <div class="course-footer">
                                <div>
                                    <c:choose>
                                        <c:when test="${course.status == 'PUBLISHED'}">
                                            <span style="font-size:0.78rem; color:#16a34a; font-weight:600;">
                                                <i class="fas fa-check-circle me-1"></i>Đã xuất bản
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span style="font-size:0.78rem; color:#a0aec0; font-weight:600;">
                                                <i class="fas fa-edit me-1"></i>Bản nháp
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                                <div style="display:flex; gap:8px; align-items:center;">
                                    <c:if test="${user.role == 'ADMIN' || (user.role == 'SME' && course.createdBy == user.id)}">
                                        <a href="${pageContext.request.contextPath}/edit_course?id=${course.id}" class="btn-edit" title="Sửa"><i class="fas fa-pen"></i></a>
                                        <a href="${pageContext.request.contextPath}/course_delete?id=${course.id}"
                                           style="font-size:0.82rem; color:#ef4444; text-decoration:none;"
                                           onclick="return confirm('Xóa khóa học này?');" title="Xóa"><i class="fas fa-trash"></i></a>
                                    </c:if>
                                    <a href="${pageContext.request.contextPath}/course_detail?id=${course.id}" class="btn-detail">Xem chi tiết →</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
