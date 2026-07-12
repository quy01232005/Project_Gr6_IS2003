<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ngân hàng câu hỏi - EduNexus</title>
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
        .bank-card { background: #fff; border-radius: 16px; border: 1px solid #e2e8f0; padding: 24px; box-shadow: 0 4px 12px rgba(0,0,0,0.04); }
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
                <i class="fas fa-database text-primary me-2"></i>Question Bank
            </h1>
            <p class="text-muted mb-0">Quản lý kho câu hỏi trắc nghiệm của khóa học và cấu hình đề thi.</p>
        </div>
        <div class="d-flex gap-2">
            <a href="${pageContext.request.contextPath}/sme/question_ai_staging?courseId=${courseId}" class="btn btn-warning fw-bold">
                <i class="fas fa-robot me-1"></i>AI Question
            </a>
            <a href="${pageContext.request.contextPath}/sme/question_import?courseId=${courseId}" class="btn btn-outline-primary fw-bold">
                <i class="fas fa-file-import me-1"></i>Import câu hỏi
            </a>
            <a href="${pageContext.request.contextPath}/sme/question_detail?courseId=${courseId}" class="btn btn-primary fw-bold">
                <i class="fas fa-plus me-1"></i>Thêm câu hỏi
            </a>
        </div>
    </div>

    <div class="bank-card">
        <h5 class="fw-bold mb-3">Tất cả câu hỏi hiện có</h5>
        <div class="table-responsive">
            <table class="table align-middle">
                <thead>
                    <tr>
                        <th style="width: 80px;">Mã</th>
                        <th>Nội dung câu hỏi</th>
                        <th style="width: 150px;">Độ khó</th>
                        <th class="text-center" style="width: 220px;">Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${questions}">
                        <tr>
                            <td>#Q${item.id}</td>
                            <td>
                                <span class="badge bg-secondary-subtle text-secondary mb-1">${item.courseTitle}</span><br>
                                <strong>${item.questionText}</strong>
                                <ul class="list-unstyled mt-2 mb-0" style="font-size: 0.85rem; padding-left: 10px;">
                                    <c:forEach var="opt" items="${item.options}">
                                        <li>
                                            <i class="fas ${opt.correct ? 'fa-check-circle text-success' : 'fa-circle text-muted'} me-1"></i>
                                            <span class="${opt.correct ? 'fw-bold text-success' : ''}">${opt.optionText}</span>
                                        </li>
                                    </c:forEach>
                                </ul>
                            </td>
                            <td><span class="badge bg-success">${item.difficulty}</span></td>
                            <td class="text-center">
                                <form action="${pageContext.request.contextPath}/sme/question_bank?courseId=${courseId}" method="POST" onsubmit="return confirm('Bạn có chắc chắn muốn xóa câu hỏi này khỏi Ngân hàng?');" style="display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="${item.id}">
                                    <button type="submit" class="btn btn-sm btn-outline-danger"><i class="fas fa-trash me-1"></i>Xóa</button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if var="isEmpty" test="${empty questions}">
                        <tr>
                            <td colspan="4" class="text-center text-muted py-4">Chưa có câu hỏi nào trong Ngân hàng chính thức.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
