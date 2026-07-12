<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Trích xuất văn bản bài học - EduNexus</title>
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
        .extract-card { background: #fff; border-radius: 16px; border: 1px solid #e2e8f0; padding: 24px; box-shadow: 0 4px 12px rgba(0,0,0,0.04); }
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
            <i class="fas fa-file-audio text-primary me-2"></i>Lesson Text Extract
        </h1>
        <p class="text-muted mb-0">Nhập đường link Youtube hoặc tải tệp âm thanh lên để AI tự động chuyển thành Transcript và tóm tắt bài học.</p>
    </div>

    <div class="extract-card">
        <form action="${pageContext.request.contextPath}/sme/lesson_extract?courseId=${courseId}" method="POST" id="extractForm">
            <h5 class="fw-bold mb-3">Tải lên video hoặc nhập Link Youtube</h5>
            
            <div class="mb-3">
                <label class="form-label fw-semibold">Chọn bài học mục tiêu (để cập nhật nội dung sau khi duyệt)</label>
                <select name="lessonId" class="form-select" required>
                    <option value="">-- Chọn bài học --</option>
                    <c:forEach var="item" items="${lessonsList}">
                        <option value="${item.id}">[${item.course_title}] -> ${item.module_title} -> ${item.title}</option>
                    </c:forEach>
                </select>
            </div>

            <div class="mb-3">
                <label class="form-label fw-semibold">Đường dẫn Youtube (Youtube URL)</label>
                <input type="url" name="ytUrl" class="form-control" placeholder="https://www.youtube.com/watch?v=..." required id="ytUrl">
            </div>
            
            <div class="mb-4">
                <label class="form-label fw-semibold">Hoặc tải lên tệp âm thanh (Không bắt buộc)</label>
                <input type="file" class="form-control" disabled placeholder="Tính năng tải lên tệp đang được phát triển">
                <small class="text-muted">Tính năng tải tệp cục bộ sẽ khả dụng trong phiên bản sau.</small>
            </div>

            <button type="submit" class="btn btn-primary w-100 fw-bold py-2" id="submitBtn">
                <i class="fas fa-magic me-2"></i>Trích xuất & Tóm tắt bằng AI
            </button>
        </form>
    </div>

    <!-- Spinner trạng thái đang gọi AI -->
    <div id="loadingOverlay" style="display:none; position: fixed; top: 0; left: 0; width: 100vw; height: 100vh; background: rgba(255,255,255,0.8); z-index: 9999; justify-content: center; align-items: center; flex-direction: column;">
        <div class="spinner-border text-primary" role="status" style="width: 3rem; height: 3rem;"></div>
        <h5 class="mt-3 fw-bold text-dark">AI đang trích xuất & soạn thảo bài viết...</h5>
        <p class="text-muted">Quá trình này có thể mất từ 10 - 20 giây. Vui lòng không đóng trình duyệt.</p>
    </div>

    <script>
        document.getElementById('extractForm').addEventListener('submit', function() {
            document.getElementById('loadingOverlay').style.display = 'flex';
            document.getElementById('submitBtn').disabled = true;
        });
    </script>
</div>
</body>
</html>
