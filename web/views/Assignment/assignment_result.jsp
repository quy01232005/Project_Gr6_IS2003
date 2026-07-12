<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Kết quả chấm điểm - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        *{box-sizing:border-box;}
        body{font-family:'Inter',sans-serif;background:#f7f8fc;min-height:100vh;}
        .en-navbar{background:#fff;border-bottom:1px solid #e2e8f0;padding:0 2rem;height:64px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:1000;box-shadow:0 1px 4px rgba(0,0,0,.06);}
        .en-logo{font-size:1.3rem;font-weight:800;color:#4255ff;text-decoration:none;}
        .en-logo span{color:#1a202c;}
        
        .main-container{max-width:900px;margin:40px auto;padding:0 16px 60px;}
        .breadcrumb{font-size:.85rem;margin-bottom:24px;}
        .breadcrumb-item a{color:#4255ff;text-decoration:none;}
        
        .result-card{background:#fff;border-radius:18px;border:1px solid #e2e8f0;box-shadow:0 4px 20px rgba(0,0,0,.05);padding:36px;margin-bottom:24px;}
        .score-section{display:flex;flex-direction:column;align-items:center;margin-bottom:32px;}
        
        /* Circular progress score */
        .score-circle {
            width: 140px;
            height: 140px;
            border-radius: 50%;
            background: radial-gradient(circle, #ffffff 60%, transparent 61%), 
                        conic-gradient(#10b981 var(--score-percent), #e2e8f0 0);
            display: flex;
            flex-direction: column;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 15px rgba(0,0,0,.08);
            margin-bottom:16px;
        }
        .score-value {
            font-size: 2.2rem;
            font-weight: 800;
            color: #10b981;
            line-height: 1.1;
        }
        .score-total {
            font-size: .9rem;
            color: #64748b;
            font-weight: 600;
        }

        .feedback-box{background:#f0fdf4;border-left:4px solid #10b981;border-radius:8px;padding:20px;margin-bottom:28px;}
        .feedback-title{font-size:1rem;font-weight:700;color:#14532d;margin-bottom:8px;display:flex;align-items:center;gap:8px;}
        
        .criterion-card{background:#fff;border:1px solid #e2e8f0;border-radius:12px;padding:20px;margin-bottom:12px;transition:border-color .2s;}
        .criterion-card:hover{border-color:#cbd5e1;}
        .criterion-header{display:flex;justify-content:space-between;align-items:center;margin-bottom:8px;}
        .criterion-title{font-weight:700;color:#1e293b;font-size:.95rem;}
        .criterion-score{font-weight:800;color:#10b981;font-size:1.05rem;}
        .criterion-comments{font-size:.875rem;color:#475569;line-height:1.6;}
        
        .btn-redo{background:#f1f5f9;color:#475569;font-weight:700;padding:12px 24px;border-radius:10px;border:none;text-decoration:none;transition:background .2s;display:inline-block;}
        .btn-redo:hover{background:#e2e8f0;color:#1e293b;}
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/courses" class="en-logo">Edu<span>Nexus</span></a>
    <a href="${pageContext.request.contextPath}/student/assignment_submit?assignmentId=${assignment.id}" style="font-size:.875rem;color:#718096;text-decoration:none;font-weight:500;">
        <i class="fas fa-arrow-left me-1"></i>Quay lại bài nộp
    </a>
</header>

<div class="main-container">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/courses">Khóa học</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/course_detail?id=${assignment.moduleId}">Chi tiết</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/student/assignment_submit?assignmentId=${assignment.id}">Bài nộp</a></li>
            <li class="breadcrumb-item active text-muted">Kết quả từ AI</li>
        </ol>
    </nav>

    <div class="result-card">
        <div class="score-section">
            <!-- Tính toán phần trăm hiển thị bằng vòng tròn conic-gradient -->
            <div class="score-circle" id="scoreCircle">
                <span class="score-value">${submission.score}</span>
                <span class="score-total">/ ${assignment.maxScore}</span>
            </div>
            <h4 class="fw-bold text-dark mb-1">Kết quả đánh giá từ AI</h4>
            <p class="text-muted" style="font-size:.85rem;">Được chấm tự động vào lúc: <c:out value="${submission.gradedAt}" /></p>
        </div>

        <div class="feedback-box">
            <div class="feedback-title"><i class="fas fa-brain"></i> Nhận xét tổng quan từ AI</div>
            <p class="text-success-emphasis mb-0" style="font-size:.925rem; line-height:1.6;"><c:out value="${submission.feedback}" /></p>
        </div>

        <div class="mb-4">
            <h5 class="fw-bold text-dark mb-3" style="font-size:1.1rem;"><i class="fas fa-chart-simple text-primary me-2"></i>Chi tiết từng tiêu chí</h5>
            <div id="criteriaContainer">
                <!-- Chèn động chi tiết điểm qua JS -->
            </div>
        </div>

        <div class="divider" style="height:1px; background:#f1f5f9; margin:28px 0;"></div>
        <div class="d-flex justify-content-between align-items-center">
            <a href="${pageContext.request.contextPath}/student/assignment_submit?assignmentId=${assignment.id}" class="btn-redo">
                <i class="fas fa-rotate-left me-1"></i> Nộp lại bài làm
            </a>
            <a href="${pageContext.request.contextPath}/course_detail?id=${assignment.moduleId}" class="btn btn-primary" style="background:#4255ff; border:none; border-radius:10px; padding:12px 24px; font-weight:700;">
                Tiếp tục học tập <i class="fas fa-chevron-right ms-1"></i>
            </a>
        </div>
    </div>
</div>

<script>
    // Thiết lập vòng tròn điểm tương ứng với tỉ lệ điểm số đạt được
    const score = parseFloat('${submission.score}') || 0;
    const maxScore = parseFloat('${assignment.maxScore}') || 10.0;
    const percent = Math.min(100, Math.max(0, (score / maxScore) * 100));
    document.getElementById('scoreCircle').style.setProperty('--score-percent', percent + '%');

    // Nạp chi tiết điểm các tiêu chí
    const rubricDetailStr = `${submission.rubricDetail}`;
    const criteriaContainer = document.getElementById('criteriaContainer');

    try {
        if (rubricDetailStr && rubricDetailStr.trim() !== "") {
            const data = JSON.parse(rubricDetailStr);
            if (data.criteria_breakdown && data.criteria_breakdown.length > 0) {
                data.criteria_breakdown.forEach(item => {
                    const card = document.createElement('div');
                    card.className = 'criterion-card';
                    card.innerHTML = `
                        <div class="criterion-header">
                            <span class="criterion-title">${item.criterion}</span>
                            <span class="criterion-score">${item.score}đ</span>
                        </div>
                        <div class="criterion-comments">${item.comments || "Không có đánh giá chi tiết."}</div>
                    `;
                    criteriaContainer.appendChild(card);
                });
            } else {
                criteriaContainer.innerHTML = '<div class="text-muted" style="font-size:.9rem;">Không có chi tiết tiêu chí chấm từ AI.</div>';
            }
        } else {
            criteriaContainer.innerHTML = '<div class="text-muted" style="font-size:.9rem;">Chưa có thông tin phân tích tiêu chí chi tiết.</div>';
        }
    } catch (e) {
        console.error("Lỗi parse Rubric Detail:", e);
        criteriaContainer.innerHTML = '<div class="text-muted" style="font-size:.9rem;">Không thể tải chi tiết phân tích của AI.</div>';
    }
</script>
</body>
</html>
