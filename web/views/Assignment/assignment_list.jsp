<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách bài tập - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        *{box-sizing:border-box;}
        body{font-family:'Inter',sans-serif;background:#f7f8fc;min-height:100vh;}
        .en-navbar{background:#fff;border-bottom:1px solid #e2e8f0;padding:0 2rem;height:64px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:1000;box-shadow:0 1px 4px rgba(0,0,0,.06);}
        .en-logo{font-size:1.3rem;font-weight:800;color:#4255ff;text-decoration:none;}
        .en-logo span{color:#1a202c;}
        .main-container{max-width:1000px;margin:40px auto;padding:0 16px 60px;}
        .breadcrumb{font-size:.85rem;margin-bottom:24px;}
        .breadcrumb-item a{color:#4255ff;text-decoration:none;}
        .page-header{display:flex;justify-content:between;align-items:center;margin-bottom:28px;}
        .page-title{font-size:1.6rem;font-weight:800;color:#1e293b;margin:0;}
        .btn-create{background:#4255ff;color:#fff;font-weight:700;padding:10px 20px;border-radius:10px;border:none;text-decoration:none;transition:background .2s,transform .2s;display:inline-flex;align-items:center;gap:8px;}
        .btn-create:hover{background:#3142e0;color:#fff;transform:translateY(-1px);}
        
        .quizlet-card{background:#fff;border-radius:16px;border:1px solid #e2e8f0;box-shadow:0 4px 12px rgba(0,0,0,.04);padding:24px;margin-bottom:20px;transition:transform .2s,box-shadow .2s;display:flex;justify-content:space-between;align-items:center;}
        .quizlet-card:hover{transform:translateY(-2px);box-shadow:0 6px 20px rgba(0,0,0,.08);border-color:#cbd5e1;}
        .card-info h3{font-size:1.15rem;font-weight:700;color:#1e293b;margin:0 0 8px;}
        .card-info p{font-size:.9rem;color:#64748b;margin:0 0 12px;max-width:600px;}
        .card-meta{display:flex;gap:16px;font-size:.8rem;color:#94a3b8;font-weight:500;}
        .card-meta span{display:flex;align-items:center;gap:4px;}
        .card-meta .badge-status{background:#e2e8f0;color:#475569;padding:2px 8px;border-radius:6px;font-size:.75rem;}
        .card-meta .badge-published{background:#dcfce7;color:#15803d;}
        
        .card-actions{display:flex;gap:10px;}
        .btn-action{padding:8px 14px;border-radius:8px;font-size:.875rem;font-weight:600;text-decoration:none;transition:all .2s;display:inline-flex;align-items:center;gap:6px;}
        .btn-edit{background:#f1f5f9;color:#475569;}
        .btn-edit:hover{background:#e2e8f0;color:#1e293b;}
        .btn-delete{background:#fef2f2;color:#ef4444;}
        .btn-delete:hover{background:#fee2e2;}
        .empty-state{text-align:center;background:#fff;border-radius:16px;border:1px dashed #cbd5e1;padding:48px 24px;}
        .empty-state i{font-size:2.5rem;color:#94a3b8;margin-bottom:16px;}
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/courses" class="en-logo">Edu<span>Nexus</span></a>
    <a href="${pageContext.request.contextPath}/course_detail?id=${module.courseId}" style="font-size:.875rem;color:#718096;text-decoration:none;font-weight:500;">
        <i class="fas fa-arrow-left me-1"></i>Quay lại chương học
    </a>
</header>

<div class="main-container">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/courses">Khóa học</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/course_detail?id=${module.courseId}">Chi tiết</a></li>
            <li class="breadcrumb-item active text-muted">Bài tập (${module.title})</li>
        </ol>
    </nav>

    <div class="page-header">
        <div>
            <h1 class="page-title">Bài tập thuộc chương</h1>
            <p class="text-muted mb-0" style="font-size:.9rem;"><c:out value="${module.title}" /></p>
        </div>
        <a href="${pageContext.request.contextPath}/sme/assignment_new?moduleId=${module.id}" class="btn-create">
            <i class="fas fa-plus"></i>Tạo bài tập mới
        </a>
    </div>

    <c:if test="${empty assignments}">
        <div class="empty-state">
            <i class="fas fa-tasks"></i>
            <h5>Chương này chưa có bài tập tự luận nào</h5>
            <p class="text-muted mb-3">Tạo bài tập tự luận chấm bằng AI để học viên thực hành viết luận hoặc giải bài tập.</p>
            <a href="${pageContext.request.contextPath}/sme/assignment_new?moduleId=${module.id}" class="btn btn-primary" style="background:#4255ff; border:none; border-radius:8px;">Tạo ngay</a>
        </div>
    </c:if>

    <c:forEach var="a" items="${assignments}">
        <div class="quizlet-card">
            <div class="card-info">
                <h3><c:out value="${a.title}" /></h3>
                <p><c:out value="${a.description}" /></p>
                <div class="card-meta">
                    <span><i class="far fa-star"></i> Điểm tối đa: ${a.maxScore}</span>
                    <c:if test="${not empty a.dueDate}">
                        <span><i class="far fa-calendar-alt"></i> Hạn nộp: <c:out value="${a.dueDate}" /></span>
                    </c:if>
                    <c:choose>
                        <c:when var="pub" test="${a.published}">
                            <span class="badge-status badge-published"><i class="fas fa-check"></i> Đã phát hành</span>
                        </c:when>
                        <c:otherwise>
                            <span class="badge-status"><i class="fas fa-eye-slash"></i> Bản nháp</span>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
            <div class="card-actions">
                <a href="${pageContext.request.contextPath}/sme/assignment_detail?id=${a.id}" class="btn-action btn-edit">
                    <i class="fas fa-edit"></i> Xem & Sửa
                </a>
                <a href="${pageContext.request.contextPath}/sme/assignment_delete?id=${a.id}" class="btn-action btn-delete" onclick="return confirm('Bạn có chắc chắn muốn xóa bài tập này không?');">
                    <i class="fas fa-trash-alt"></i> Xóa
                </a>
            </div>
        </div>
    </c:forEach>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
