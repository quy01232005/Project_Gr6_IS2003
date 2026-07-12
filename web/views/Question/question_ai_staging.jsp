<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AI Question Staging - EduNexus</title>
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
            <a href="${pageContext.request.contextPath}/sme/question_bank?courseId=${courseId}" style="font-size: .875rem; color:#718096; text-decoration:none; font-weight:500;">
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
            <i class="fas fa-robot text-primary me-2"></i>AI Question Staging
        </h1>
        <p class="text-muted mb-0">Hệ thống AI tự động sinh câu hỏi trắc nghiệm dựa trên tài liệu bài giảng. Duyệt câu hỏi trước khi đưa vào ngân hàng.</p>
    </div>

    <div class="staging-card">
        <h5 class="fw-bold mb-3">Tự động sinh câu hỏi bằng AI</h5>
        <form action="${pageContext.request.contextPath}/sme/question_ai_staging?courseId=${courseId}" method="POST" id="generateForm" class="mb-4">
            <input type="hidden" name="action" value="generate">
            <div class="row g-3">
                <div class="col-md-4">
                    <select name="courseIdSelect" class="form-select" required>
                        <option value="">-- Chọn khóa học --</option>
                        <c:forEach var="course" items="${courses}">
                            <option value="${course.id}">${course.title}</option>
                        </c:forEach>
                    </select>
                </div>
                <div class="col-md-6">
                    <input type="text" name="topic" class="form-control" placeholder="Nhập chủ đề cần sinh câu hỏi (Ví dụ: 'Kế thừa và Đa hình trong Java')" required>
                </div>
                <div class="col-md-2">
                    <button type="submit" class="btn btn-warning w-100 fw-bold" id="generateBtn">
                        <i class="fas fa-bolt me-1"></i>Tạo bằng AI
                    </button>
                </div>
            </div>
        </form>

        <h5 class="fw-bold mb-3">Danh sách câu hỏi đang chờ duyệt (Staging)</h5>
        <div class="table-responsive">
            <table class="table align-middle">
                <thead>
                    <tr>
                        <th style="width: 150px;">Khóa học</th>
                        <th>Nội dung câu hỏi dự kiến</th>
                        <th>Các đáp án lựa chọn</th>
                        <th>Độ khó</th>
                        <th class="text-center" style="width: 200px;">Hành động</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="item" items="${stagingQuestions}">
                        <tr>
                            <td>
                                <span class="badge bg-secondary-subtle text-secondary">${item.courseTitle}</span>
                            </td>
                            <td><strong>${item.questionText}</strong></td>
                            <td>
                                <ul class="list-unstyled mb-0" style="font-size: 0.85rem;">
                                    <c:forEach var="opt" items="${item.options}">
                                        <li>
                                            <i class="fas ${opt.correct ? 'fa-check-circle text-success' : 'fa-circle text-muted'} me-1"></i>
                                            <span class="${opt.correct ? 'fw-bold text-success' : ''}">${opt.optionText}</span>
                                        </li>
                                    </c:forEach>
                                </ul>
                            </td>
                            <td>
                                <span class="badge bg-info text-dark">${item.difficulty}</span>
                            </td>
                            <td class="text-center">
                                <form action="${pageContext.request.contextPath}/sme/question_ai_staging?courseId=${courseId}" method="POST" style="display:inline;">
                                    <input type="hidden" name="action" value="approve">
                                    <input type="hidden" name="id" value="${item.id}">
                                    <button type="submit" class="btn btn-sm btn-success me-1"><i class="fas fa-check me-1"></i>Duyệt</button>
                                </form>
                                <form action="${pageContext.request.contextPath}/sme/question_ai_staging?courseId=${courseId}" method="POST" style="display:inline;">
                                    <input type="hidden" name="action" value="delete">
                                    <input type="hidden" name="id" value="${item.id}">
                                    <button type="submit" class="btn btn-sm btn-outline-danger"><i class="fas fa-trash"></i></button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if var="isEmpty" test="${empty stagingQuestions}">
                        <tr>
                            <td colspan="5" class="text-center text-muted py-4">Không có câu hỏi dự thảo nào đang chờ duyệt.</td>
                        </tr>
                    </c:if>
                </tbody>
            </table>
        </div>
    </div>
</div>

<!-- Loading spinner -->
<div id="loadingOverlay" style="display:none; position: fixed; top: 0; left: 0; width: 100vw; height: 100vh; background: rgba(255,255,255,0.8); z-index: 9999; justify-content: center; align-items: center; flex-direction: column;">
    <div class="spinner-border text-warning" role="status" style="width: 3rem; height: 3rem;"></div>
    <h5 class="mt-3 fw-bold text-dark">AI đang biên soạn câu hỏi trắc nghiệm...</h5>
    <p class="text-muted">Quá trình sinh câu hỏi sẽ mất khoảng 10 - 15 giây.</p>
</div>

<script>
    document.getElementById('generateForm').addEventListener('submit', function() {
        document.getElementById('loadingOverlay').style.display = 'flex';
        document.getElementById('generateBtn').disabled = true;
    });
</script>
</body>
</html>
