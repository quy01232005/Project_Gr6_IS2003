<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết câu hỏi - EduNexus</title>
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
        .editor-card { background: #fff; border-radius: 16px; border: 1px solid #e2e8f0; padding: 24px; box-shadow: 0 4px 12px rgba(0,0,0,0.04); }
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
            <i class="fas fa-tasks text-primary me-2"></i>Question Detail
        </h1>
        <p class="text-muted mb-0">Tạo mới hoặc chỉnh sửa câu hỏi trắc nghiệm cùng các phương án lựa chọn.</p>
    </div>

    <div class="editor-card">
        <h5 class="fw-bold mb-3">Nội dung câu hỏi</h5>
        
        <div class="mb-4">
            <label class="form-label fw-semibold">Câu hỏi</label>
            <textarea class="form-control" rows="3">Từ khóa nào trong Java dùng để kế thừa một Class khác?</textarea>
        </div>

        <h5 class="fw-bold mb-3">Các phương án đáp án (Đánh dấu phương án đúng)</h5>
        
        <div class="mb-3 d-flex align-items-center gap-3">
            <input type="radio" name="correctAnswer" checked style="width: 20px; height: 20px;">
            <input type="text" class="form-control" value="extends">
        </div>

        <div class="mb-3 d-flex align-items-center gap-3">
            <input type="radio" name="correctAnswer" style="width: 20px; height: 20px;">
            <input type="text" class="form-control" value="implements">
        </div>

        <div class="mb-3 d-flex align-items-center gap-3">
            <input type="radio" name="correctAnswer" style="width: 20px; height: 20px;">
            <input type="text" class="form-control" value="inherits">
        </div>

        <div class="mb-4 d-flex align-items-center gap-3">
            <input type="radio" name="correctAnswer" style="width: 20px; height: 20px;">
            <input type="text" class="form-control" value="exports">
        </div>

        <button class="btn btn-primary" onclick="alert('Đã lưu cấu trúc câu hỏi thành công!')">
            <i class="fas fa-save me-1"></i>Lưu câu hỏi
        </button>
    </div>
</div>
</body>
</html>
