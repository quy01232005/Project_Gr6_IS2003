<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ôn tập Flashcards - EduNexus</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<nav class="navbar navbar-dark bg-info px-4 mb-4">
    <span class="navbar-brand fw-bold text-dark">EduNexus &mdash; Flashcards</span>
    <div class="d-flex gap-2">
        <a href="${pageContext.request.contextPath}/student/student_dashboard" class="btn btn-outline-dark btn-sm">Quay lại Dashboard</a>
        <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-dark btn-sm">Đăng xuất</a>
    </div>
</nav>

<div class="container py-4">
    <div class="card shadow-sm border-info">
        <div class="card-body text-center py-5">
            <h3 class="fw-bold mb-3 text-info">Hệ thống Flashcard</h3>
            <p class="text-muted">Tính năng thẻ ghi nhớ ôn tập từ vựng/kiến thức đang được phát triển.</p>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
