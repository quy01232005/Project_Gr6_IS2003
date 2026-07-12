<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chọn bộ Flashcards - EduNexus</title>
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
        <c:when test="${not empty courseId}">
            <a href="${pageContext.request.contextPath}/course_detail?id=${courseId}" style="font-size: .875rem; color:#718096; text-decoration:none; font-weight:500;">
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
    <div class="page-header d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="fw-extrabold text-dark" style="font-size: 1.75rem; font-weight: 800;">
                <i class="fas fa-layer-group text-primary me-2"></i>Chọn bộ thẻ ghi nhớ
            </h1>
            <p class="text-muted mb-0">Vui lòng chọn bộ thẻ ghi nhớ bạn muốn cập nhật hoặc chỉnh sửa nội dung.</p>
        </div>
        <a href="${pageContext.request.contextPath}/sme/flashcard_ai_staging?from=editor&amp;courseId=${courseId}" class="btn btn-warning fw-bold">
            <i class="fas fa-robot me-1"></i>Duyệt & sinh thẻ AI
        </a>
    </div>

    <div class="editor-card">
        <h5 class="fw-bold mb-4">Danh sách các bộ Flashcards hiện có</h5>
        <div class="table-responsive">
            <table class="table align-middle table-hover">
                <thead>
                    <tr>
                        <th>Khóa học</th>
                        <th>Chương học</th>
                        <th>Tên bộ thẻ</th>
                        <th>Mô tả bộ thẻ</th>
                        <th class="text-center" style="width: 150px;">Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="set" items="${sets}">
                        <tr>
                            <td><span class="badge bg-secondary-subtle text-secondary">${set.courseTitle}</span></td>
                            <td>${set.moduleTitle}</td>
                            <td><strong>${set.setTitle}</strong></td>
                            <td><span class="text-muted" style="font-size: 0.9rem;">${set.setDescription}</span></td>
                            <td class="text-center">
                                <a href="${pageContext.request.contextPath}/sme/flashcard_editor?setId=${set.setId}" class="btn btn-sm btn-primary">
                                    <i class="fas fa-edit me-1"></i>Chỉnh sửa
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if var="isEmpty" test="${empty sets}">
                        <tr>
                            <td colspan="5" class="text-center text-muted py-4">Chưa có bộ thẻ ghi nhớ nào trong hệ thống.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
