<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Nộp bài tập - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- Marked JS to parse markdown in browser -->
    <script src="https://cdn.jsdelivr.net/npm/marked/marked.min.js"></script>
    <style>
        *{box-sizing:border-box;}
        body{font-family:'Inter',sans-serif;background:#f7f8fc;min-height:100vh;}
        .en-navbar{background:#fff;border-bottom:1px solid #e2e8f0;padding:0 2rem;height:64px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:1000;box-shadow:0 1px 4px rgba(0,0,0,.06);}
        .en-logo{font-size:1.3rem;font-weight:800;color:#4255ff;text-decoration:none;}
        .en-logo span{color:#1a202c;}
        .container-layout{max-width:1140px;margin:40px auto;padding:0 16px 60px;}
        
        .card-split{background:#fff;border-radius:16px;border:1px solid #e2e8f0;box-shadow:0 4px 12px rgba(0,0,0,.04);overflow:hidden;margin-bottom:24px;}
        .card-split-header{padding:20px 24px;border-bottom:1px solid #f1f5f9;display:flex;justify-content:space-between;align-items:center;background:#fff;}
        .card-split-header h4{font-size:1.15rem;font-weight:800;color:#1e293b;margin:0;}
        .card-split-body{padding:24px;}

        .btn-submit{background:#4255ff;color:#fff;font-weight:700;padding:12px 28px;border-radius:10px;border:none;cursor:pointer;transition:background .2s;}
        .btn-submit:hover{background:#3142e0;}
        .btn-view-result{background:#10b981;color:#fff;font-weight:700;padding:12px 28px;border-radius:10px;border:none;text-decoration:none;transition:background .2s;display:inline-block;}
        .btn-view-result:hover{background:#059669;color:#fff;}

        /* Rubric box */
        .rubric-box-title{font-size:.875rem;font-weight:700;color:#475569;margin-bottom:12px;}
        .rubric-item{padding:12px;border:1px solid #e2e8f0;border-radius:8px;margin-bottom:8px;background:#f8fafc;}
        .rubric-item-header{display:flex;justify-content:space-between;font-weight:600;font-size:.85rem;color:#1e293b;margin-bottom:4px;}

        /* Pending status overlay */
        .pending-status{text-align:center;padding:48px 24px;}
        .pending-status .spinner-border{width:3rem;height:3rem;color:#4255ff;margin-bottom:16px;}
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/courses" class="en-logo">Edu<span>Nexus</span></a>
    <a href="${pageContext.request.contextPath}/course_detail?id=${assignment.moduleId}" style="font-size:.875rem;color:#718096;text-decoration:none;font-weight:500;">
        <i class="fas fa-arrow-left me-1"></i>Quay lại học tập
    </a>
</header>

<div class="container-layout">
    <div class="row">
        <!-- Cột trái: Đề bài và Rubric -->
        <div class="col-lg-7">
            <div class="card-split">
                <div class="card-split-header">
                    <h4><i class="fas fa-circle-info text-primary me-2"></i>Đề bài & Tiêu chí chấm điểm</h4>
                    <span class="badge" style="background:#e0e7ff; color:#4338ca; font-weight:700; padding:6px 12px; border-radius:6px; font-size:.8rem;">Điểm tối đa: ${assignment.maxScore}</span>
                </div>
                <div class="card-split-body">
                    <h3 class="fw-bold mb-3" style="font-size:1.4rem; color:#1e293b;"><c:out value="${assignment.title}" /></h3>
                    
                    <div class="mb-4 text-secondary" id="markdown-desc" style="font-size:.95rem; line-height:1.7;">
                        <!-- Đề bài Markdown hiển thị ở đây -->
                    </div>

                    <div class="divider" style="height:1px; background:#f1f5f9; margin:24px 0;"></div>

                    <div class="rubric-box">
                        <div class="rubric-box-title"><i class="fas fa-list-check me-2"></i>Tiêu chí chấm điểm từ AI</div>
                        <div id="rubricListContainer">
                            <!-- Chèn động rubric qua JS -->
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Cột phải: Khu vực nộp bài -->
        <div class="col-lg-5">
            <div class="card-split">
                <div class="card-split-header">
                    <h4><i class="fas fa-paper-plane text-success me-2"></i>Nộp bài làm</h4>
                </div>
                <div class="card-split-body">
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger"><c:out value="${error}" /></div>
                    </c:if>

                    <c:choose>
                        <c:when test="${not empty submission && submission.status == 'PENDING'}">
                            <!-- Trạng thái chờ AI chấm điểm -->
                            <div class="pending-status">
                                <div class="spinner-border" role="status">
                                    <span class="visually-hidden">Loading...</span>
                                </div>
                                <h5 class="fw-bold text-dark mt-2">Hệ thống đang chấm bài bằng AI...</h5>
                                <p class="text-muted" style="font-size:.85rem;">Bài nộp của bạn đang được AI phân tích và chấm điểm chi tiết theo tiêu chí của giảng viên. Trang sẽ tự động tải lại sau vài giây.</p>
                                <script>
                                    // Tự động tải lại trang sau mỗi 5 giây để kiểm tra kết quả chấm điểm
                                    setTimeout(function() {
                                        window.location.reload();
                                    }, 4000);
                                </script>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <!-- Form cho phép nhập bài nộp -->
                            <form action="${pageContext.request.contextPath}/student/assignment_submit" method="post">
                                <input type="hidden" name="assignmentId" value="${assignment.id}">

                                <c:if test="${not empty submission && submission.status == 'GRADED'}">
                                    <div class="alert alert-success d-flex align-items-center justify-content-between mb-3" style="border-radius:10px;">
                                        <div>
                                            <i class="fas fa-check-circle me-2"></i>
                                            <strong>Đã chấm xong!</strong> Điểm đạt được: <span class="fw-bold">${submission.score} / ${assignment.maxScore}</span>
                                        </div>
                                        <a href="${pageContext.request.contextPath}/student/assignment_result?assignmentId=${assignment.id}" class="btn btn-sm btn-success" style="border-radius:6px;">Xem chi tiết</a>
                                    </div>
                                </c:if>

                                <div class="mb-3">
                                    <label for="content" class="form-label">Nội dung bài làm <span class="text-danger">*</span></label>
                                    <textarea id="content" name="content" class="form-control" rows="10" placeholder="Viết câu trả lời hoặc dán đường dẫn bài giải của bạn tại đây..." required><c:out value="${submission.content}" /></textarea>
                                </div>

                                <div class="mb-4">
                                    <label for="fileUrl" class="form-label">Đường dẫn tệp đính kèm (nếu có)</label>
                                    <input type="url" id="fileUrl" name="fileUrl" class="form-control" placeholder="Ví dụ: link GitHub, Google Drive, Figma..." value="<c:out value='${submission.fileUrl}' />">
                                </div>

                                <button type="submit" class="btn-submit w-100">
                                    <i class="fas fa-cloud-arrow-up me-1"></i> Nộp bài & Chấm bằng AI
                                </button>
                            </form>
                        </c:otherwise>
                    </c:choose>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Parse Markdown đề bài
    const rawMarkdown = `${assignment.description}`;
    document.getElementById('markdown-desc').innerHTML = marked.parse(rawMarkdown || "*Không có mô tả chi tiết đề bài.*");

    // Parse Rubric và kết xuất lên màn hình
    const rubricJsonStr = `${assignment.rubric}`;
    const rubricContainer = document.getElementById('rubricListContainer');

    try {
        if (rubricJsonStr && rubricJsonStr.trim() !== "") {
            const data = JSON.parse(rubricJsonStr);
            data.forEach(item => {
                const div = document.createElement('div');
                div.className = 'rubric-item';
                div.innerHTML = `
                    <div class="rubric-item-header">
                        <span>${item.criterion}</span>
                        <span class="text-primary">${item.max_score}đ</span>
                    </div>
                    <div class="text-muted" style="font-size:.8rem;">${item.description}</div>
                `;
                rubricContainer.appendChild(div);
            });
        } else {
            rubricContainer.innerHTML = '<div class="text-muted" style="font-size:.85rem;">Không có tiêu chí cụ thể.</div>';
        }
    } catch (e) {
        console.error("Lỗi parse Rubric:", e);
        rubricContainer.innerHTML = '<div class="text-muted" style="font-size:.85rem;">Không thể tải tiêu chí đánh giá.</div>';
    }
</script>
</body>
</html>
