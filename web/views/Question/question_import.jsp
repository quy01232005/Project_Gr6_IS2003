<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nhập câu hỏi từ tệp - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: #f7f8fc; min-height: 100vh; }
        .en-navbar { background: #fff; border-bottom: 1px solid #e2e8f0; padding: 0 2rem; height: 64px; display: flex; align-items: center; justify-content: space-between; position: sticky; top: 0; z-index: 1000; box-shadow: 0 1px 4px rgba(0,0,0,0.06); }
        .en-logo { font-size: 1.3rem; font-weight: 800; color: #4255ff; text-decoration: none; }
        .en-logo span { color: #1a202c; }
        .main-container { max-width: 1000px; margin: 40px auto; padding: 0 16px 60px; }
        .import-card { background: #fff; border-radius: 16px; border: 1px solid #e2e8f0; padding: 24px; box-shadow: 0 4px 12px rgba(0,0,0,0.04); }
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/courses" class="en-logo">Edu<span>Nexus</span></a>
    <c:choose>
        <c:when test="${not empty param.courseId}">
            <a href="${pageContext.request.contextPath}/sme/question_bank?courseId=${param.courseId}" style="font-size: .875rem; color:#718096; text-decoration:none; font-weight:500;">
                <i class="fas fa-arrow-left me-1"></i>Quay lại
            </a>
        </c:when>
        <c:otherwise>
            <a href="${pageContext.request.contextPath}/courses" style="font-size: .875rem; color:#718096; text-decoration:none; font-weight:500;">
                <i class="fas fa-arrow-left me-1"></i>Quay lại
            </a>
        </c:otherwise>
    </c:choose>
</header>

<div class="main-container">
    <div class="page-header mb-4">
        <h1 class="fw-extrabold text-dark" style="font-size: 1.75rem; font-weight: 800;">
            <i class="fas fa-file-import text-primary me-2"></i>Question Import
        </h1>
        <p class="text-muted mb-0">Tải lên tệp Excel (.xlsx) hoặc tệp Text định dạng GIFT để nhập hàng loạt câu hỏi vào ngân hàng.</p>
    </div>

    <div class="import-card">
        <h5 class="fw-bold mb-3">Tải tệp mẫu và nhập dữ liệu</h5>
        <div class="mb-4">
            <a href="#" class="btn btn-sm btn-outline-secondary mb-3"><i class="fas fa-download me-1"></i>Tải tệp Excel mẫu (.xlsx)</a>
        </div>
        <div class="mb-4">
            <label class="form-label fw-semibold">Chọn tệp dữ liệu</label>
            <input type="file" class="form-control">
        </div>
        <button class="btn btn-primary" onclick="alert('Đang tải và xử lý tệp tin nhập liệu. Dữ liệu sẽ xuất hiện trong ngân hàng câu hỏi!')">
            <i class="fas fa-file-import me-2"></i>Tiến hành Nhập câu hỏi
        </button>
    </div>
</div>
</body>
</html>
