<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AI Lesson Staging - EduNexus</title>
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
        .staging-card { background: #fff; border-radius: 16px; border: 1px solid #e2e8f0; padding: 24px; box-shadow: 0 4px 12px rgba(0,0,0,0.04); }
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
    <div class="page-header mb-4">
        <h1 class="fw-extrabold text-dark" style="font-size: 1.75rem; font-weight: 800;">
            <i class="fas fa-robot text-primary me-2"></i>AI Lesson Staging
        </h1>
        <p class="text-muted mb-0">Xem và phê duyệt nội dung bài học do Trí tuệ nhân tạo (GenAI) phác thảo.</p>
    </div>

    <div class="staging-card">
        <h5 class="fw-bold mb-3">Danh sách nội dung đang chờ duyệt</h5>
        <div class="table-responsive">
            <table class="table align-middle">
                <thead>
                    <tr>
                        <th style="width: 180px;">Khóa học & Chương</th>
                        <th>Tiêu đề bài học dự thảo</th>
                        <th style="width: 120px;">Trạng thái</th>
                        <th class="text-center" style="width: 260px;">Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${stagingList}">
                        <tr>
                            <td>
                                <span class="badge bg-secondary-subtle text-secondary">${item.courseTitle}</span><br>
                                <span class="text-muted" style="font-size: 0.8rem;">${item.moduleTitle}</span>
                            </td>
                            <td>
                                <strong>${item.lessonTitle} (Dự thảo)</strong>
                                <div class="mt-2 text-muted" style="font-size: 0.85rem; max-height: 100px; overflow-y: auto; white-space: pre-wrap; background: #f8f9fa; padding: 10px; border-radius: 6px;">${item.aiSummary}</div>
                            </td>
                            <td>
                                <span class="badge bg-warning text-dark">${item.status}</span>
                            </td>
                            <td class="text-center">
                                <form action="${pageContext.request.contextPath}/sme/lesson_ai_staging?courseId=${courseId}" method="POST" style="display:inline;">
                                    <input type="hidden" name="action" value="approve">
                                    <input type="hidden" name="id" value="${item.id}">
                                    <button type="submit" class="btn btn-sm btn-success me-2"><i class="fas fa-check me-1"></i>Duyệt & Đăng</button>
                                </form>
                                <form action="${pageContext.request.contextPath}/sme/lesson_ai_staging?courseId=${courseId}" method="POST" style="display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="${item.id}">
                                    <button type="submit" class="btn btn-sm btn-outline-danger"><i class="fas fa-trash"></i></button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if var="isEmpty" test="${empty stagingList}">
                        <tr>
                            <td colspan="4" class="text-center text-muted py-4">Không có bài học dự thảo nào đang chờ duyệt.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>
</body>
</html>
