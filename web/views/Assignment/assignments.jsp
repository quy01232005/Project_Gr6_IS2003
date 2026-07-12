<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Bài tập của tôi - EduNexus</title>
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

        .page-header{margin-bottom:28px;}
        .page-title{font-size:1.6rem;font-weight:800;color:#1e293b;margin:0 0 6px;}

        /* Card styles */
        .assignment-card{background:#fff;border-radius:16px;border:1px solid #e2e8f0;box-shadow:0 4px 12px rgba(0,0,0,.04);padding:24px;margin-bottom:16px;transition:transform .2s,box-shadow .2s;display:flex;justify-content:space-between;align-items:center;}
        .assignment-card:hover{transform:translateY(-2px);box-shadow:0 6px 20px rgba(0,0,0,.08);border-color:#cbd5e1;}
        
        .card-details h3{font-size:1.1rem;font-weight:700;color:#1e293b;margin:0 0 8px;}
        .context-badge{display:inline-flex;align-items:center;gap:6px;font-size:.78rem;background:#f1f5f9;color:#475569;font-weight:600;padding:4px 10px;border-radius:8px;margin-bottom:10px;}
        
        .meta-list{display:flex;gap:20px;font-size:.8rem;color:#94a3b8;font-weight:500;}
        .meta-list span{display:flex;align-items:center;gap:6px;}

        /* Badges status */
        .status-pill{font-size:.78rem;font-weight:700;padding:4px 12px;border-radius:20px;display:inline-flex;align-items:center;gap:4px;}
        .status-unsubmitted{background:#f1f5f9;color:#64748b;}
        .status-pending{background:#fffbeb;color:#d97706;}
        .status-graded{background:#ecfdf5;color:#10b981;}

        .btn-action{padding:10px 20px;border-radius:10px;font-size:.875rem;font-weight:700;text-decoration:none;transition:all .2s;display:inline-flex;align-items:center;gap:6px;}
        .btn-submit-now{background:#4255ff;color:#fff;}
        .btn-submit-now:hover{background:#3142e0;color:#fff;}
        .btn-pending-view{background:#f59e0b;color:#fff;}
        .btn-pending-view:hover{background:#d97706;color:#fff;}
        .btn-result-view{background:#10b981;color:#fff;}
        .btn-result-view:hover{background:#059669;color:#fff;}

        .empty-state{text-align:center;background:#fff;border-radius:16px;border:1px dashed #cbd5e1;padding:50px 24px;color:#64748b;}
        .empty-state i{font-size:2.5rem;color:#cbd5e1;margin-bottom:16px;}
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/student/student_dashboard" class="en-logo">Edu<span>Nexus</span></a>
    <a href="${pageContext.request.contextPath}/student/student_dashboard" style="font-size:.875rem;color:#718096;text-decoration:none;font-weight:500;">
        <i class="fas fa-arrow-left me-1"></i>Về Dashboard
    </a>
</header>

<div class="main-container">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/student/student_dashboard">Dashboard</a></li>
            <li class="breadcrumb-item active text-muted">Bài tập của tôi</li>
        </ol>
    </nav>

    <div class="page-header">
        <h1 class="page-title"><i class="fas fa-book-open text-primary me-2"></i>Tất cả bài tập tự luận</h1>
        <p class="text-muted mb-0" style="font-size:.9rem;">Tổng hợp bài tập tự luận thuộc các khóa học trên hệ thống và kết quả đánh giá từ AI.</p>
    </div>

    <c:if test="${empty assignments}">
        <div class="empty-state">
            <i class="fas fa-tasks"></i>
            <h5>Chưa có bài tập tự luận nào được phát hành</h5>
            <p class="mb-0" style="font-size:.9rem;">Vui lòng quay lại sau khi giảng viên bổ sung bài tập mới.</p>
        </div>
    </c:if>

    <c:forEach var="a" items="${assignments}">
        <div class="assignment-card">
            <div>
                <div class="context-badge">
                    <i class="fas fa-graduation-cap"></i> <c:out value="${a.courseTitle}" /> &bull; <c:out value="${a.moduleTitle}" />
                </div>
                <h3><c:out value="${a.title}" /></h3>
                <div class="meta-list">
                    <span><i class="far fa-star"></i> Điểm tối đa: ${a.maxScore}đ</span>
                    <c:if test="${not empty a.dueDate}">
                        <span><i class="far fa-calendar-alt"></i> Hạn nộp: <c:out value="${a.dueDate}" /></span>
                    </c:if>
                    
                    <!-- Trạng thái -->
                    <c:choose>
                        <c:when test="${empty a.submissionStatus}">
                            <span class="status-pill status-unsubmitted"><i class="far fa-circle"></i> Chưa nộp</span>
                        </c:when>
                        <c:when test="${a.submissionStatus == 'PENDING'}">
                            <span class="status-pill status-pending"><i class="fas fa-spinner fa-spin"></i> Đang chấm</span>
                        </c:when>
                        <c:when test="${a.submissionStatus == 'GRADED'}">
                            <span class="status-pill status-graded"><i class="fas fa-circle-check"></i> Đạt ${a.submissionScore}đ</span>
                        </c:when>
                    </c:choose>
                </div>
            </div>

            <div>
                <c:choose>
                    <c:when test="${empty a.submissionStatus}">
                        <a href="${pageContext.request.contextPath}/student/assignment_submit?assignmentId=${a.id}" class="btn-action btn-submit-now">
                            Nộp bài <i class="fas fa-chevron-right"></i>
                        </a>
                    </c:when>
                    <c:when test="${a.submissionStatus == 'PENDING'}">
                        <a href="${pageContext.request.contextPath}/student/assignment_submit?assignmentId=${a.id}" class="btn-action btn-pending-view">
                            Xem tiến độ <i class="fas fa-arrow-rotate-right"></i>
                        </a>
                    </c:when>
                    <c:when test="${a.submissionStatus == 'GRADED'}">
                        <a href="${pageContext.request.contextPath}/student/assignment_result?assignmentId=${a.id}" class="btn-action btn-result-view">
                            Xem kết quả <i class="fas fa-circle-info"></i>
                        </a>
                    </c:when>
                </c:choose>
            </div>
        </div>
    </c:forEach>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
