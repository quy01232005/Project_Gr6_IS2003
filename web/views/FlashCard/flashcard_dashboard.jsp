<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Thư viện Flashcard - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        .card-hover:hover {
            transform: translateY(-5px);
            box-shadow: 0 10px 20px rgba(0,0,0,0.1) !important;
            transition: all 0.3s ease;
        }
    </style>
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-info px-4 mb-4">
    <a class="navbar-brand fw-bold text-dark" href="${pageContext.request.contextPath}/student/student_dashboard">
        EduNexus — Thư viện Flashcard 🃏
    </a>
    <div class="d-flex gap-2">
        <a href="${pageContext.request.contextPath}/student/student_dashboard" class="btn btn-outline-dark btn-sm">← Quay lại Dashboard</a>
    </div>
</nav>

<div class="container pb-5">
    
    <div class="mb-4">
        <h3 class="fw-bold text-dark mb-1">Tất cả bộ thẻ (Flashcard Sets)</h3>
        <p class="text-muted">Lựa chọn bộ thẻ bạn muốn ôn tập để bắt đầu ngay.</p>
    </div>

    <c:choose>
        <c:when test="${empty sets}">
            <div class="alert alert-info text-center py-5">
                <h4>Chưa có bộ thẻ nào được công bố!</h4>
                <p class="mb-0">Các giảng viên (SME) đang cập nhật thêm thẻ, bạn vui lòng quay lại sau nhé.</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                <c:forEach var="set" items="${sets}">
                    <div class="col">
                        <div class="card h-100 shadow-sm border-0 rounded-4 card-hover">
                            <div class="card-body d-flex flex-column">
                                <span class="badge bg-primary mb-2 align-self-start"><i class="fas fa-book"></i> <c:out value="${set.courseTitle}"/></span>
                                
                                <h5 class="card-title fw-bold text-dark mb-1">
                                    <c:out value="${set.setTitle}" />
                                </h5>
                                <p class="text-secondary small mb-3">
                                    <i class="fas fa-layer-group"></i> Chương: <c:out value="${set.moduleTitle}"/>
                                </p>
                                
                                <p class="card-text text-muted flex-grow-1" style="font-size: 0.95rem;">
                                    <c:out value="${set.setDescription}" default="Không có mô tả" />
                                </p>
                                
                                <a href="${pageContext.request.contextPath}/flashcard_study?setId=${set.setId}&amp;from=dashboard" 
                                   class="btn btn-outline-info w-100 fw-semibold rounded-3 mt-3">
                                   🚀 Bắt đầu ôn tập
                                </a>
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
