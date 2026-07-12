<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tiến độ học tập - EduNexus</title>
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
        .progress-card { background: #fff; border-radius: 16px; border: 1px solid #e2e8f0; padding: 24px; margin-bottom: 24px; box-shadow: 0 4px 12px rgba(0,0,0,0.04); }
        .progress-circle-wrapper { width: 120px; height: 120px; position: relative; display: flex; align-items: center; justify-content: center; }
        .progress-svg { transform: rotate(-90deg); width: 120px; height: 120px; }
        .progress-circle-bg { fill: none; stroke: #e2e8f0; stroke-width: 10; }
        .progress-circle-val { fill: none; stroke: #4255ff; stroke-width: 10; stroke-dasharray: 314; stroke-dashoffset: 78; stroke-linecap: round; transition: stroke-dashoffset 0.5s ease; }
        .progress-percentage { position: absolute; font-size: 1.5rem; font-weight: 800; color: #1e293b; }
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/student/student_dashboard" class="en-logo">Edu<span>Nexus</span></a>
    <a href="${pageContext.request.contextPath}/student/student_dashboard" style="font-size: .875rem; color:#718096; text-decoration:none; font-weight:500;">
        <i class="fas fa-arrow-left me-1"></i>Về Dashboard
    </a>
</header>

<div class="main-container">
    <div class="d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="fw-extrabold text-dark" style="font-size: 1.75rem; font-weight: 800;"><i class="fas fa-chart-line text-primary me-2"></i>Tiến độ học tập cá nhân</h1>
            <p class="text-muted mb-0">Theo dõi tiến trình bài học, ôn luyện flashcard và bài tập tự luận của bạn.</p>
        </div>
    </div>

    <div class="row">
        <!-- Cột Trái: Thông số tổng quát -->
        <div class="col-md-4">
            <div class="progress-card text-center d-flex flex-column align-items-center">
                <h5 class="fw-bold mb-3">Tổng quan khóa học</h5>
                <div class="progress-circle-wrapper">
                    <svg class="progress-svg">
                        <circle class="progress-circle-bg" cx="60" cy="60" r="50"></circle>
                        <circle class="progress-circle-val" cx="60" cy="60" r="50" style="stroke-dashoffset: 94;"></circle>
                    </svg>
                    <span class="progress-percentage">70%</span>
                </div>
                <div class="mt-3">
                    <span class="badge bg-primary-subtle text-primary px-3 py-2 rounded-pill fw-semibold">Đang tiến triển tốt</span>
                </div>
            </div>
        </div>

        <!-- Cột Phải: Chi tiết tiến trình -->
        <div class="col-md-8">
            <div class="progress-card">
                <h5 class="fw-bold mb-4">Chi tiết tiến trình</h5>
                
                <div class="mb-4">
                    <div class="d-flex justify-content-between mb-2">
                        <span class="fw-semibold text-secondary"><i class="fas fa-play-circle text-primary me-1"></i>Bài học đã học</span>
                        <span class="fw-bold">14 / 20 bài</span>
                    </div>
                    <div class="progress" style="height: 10px; border-radius: 5px;">
                        <div class="progress-bar bg-primary" role="progressbar" style="width: 70%; border-radius: 5px;"></div>
                    </div>
                </div>

                <div class="mb-4">
                    <div class="d-flex justify-content-between mb-2">
                        <span class="fw-semibold text-secondary"><i class="fas fa-clone text-info me-1"></i>Thực hành Flashcard</span>
                        <span class="fw-bold">85 / 100 từ</span>
                    </div>
                    <div class="progress" style="height: 10px; border-radius: 5px;">
                        <div class="progress-bar bg-info" role="progressbar" style="width: 85%; border-radius: 5px;"></div>
                    </div>
                </div>

                <div class="mb-2">
                    <div class="d-flex justify-content-between mb-2">
                        <span class="fw-semibold text-secondary"><i class="fas fa-file-signature text-warning me-1"></i>Bài tập tự luận đã nộp</span>
                        <span class="fw-bold">3 / 4 bài</span>
                    </div>
                    <div class="progress" style="height: 10px; border-radius: 5px;">
                        <div class="progress-bar bg-warning" role="progressbar" style="width: 75%; border-radius: 5px;"></div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
</body>
</html>
