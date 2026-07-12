<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${lesson.title}"/> - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <script src="https://cdn.jsdelivr.net/npm/marked/marked.min.js"></script>
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: #f7f8fc; }
        .en-navbar {
            background: #fff; border-bottom: 1px solid #e2e8f0;
            padding: 0 2rem; height: 64px;
            display: flex; align-items: center; justify-content: space-between;
            position: sticky; top: 0; z-index: 1000;
            box-shadow: 0 1px 4px rgba(0,0,0,0.06);
        }
        .en-logo { font-size: 1.3rem; font-weight: 800; color: #4255ff; text-decoration: none; letter-spacing: -0.5px; }
        .en-logo span { color: #1a202c; }

        .lesson-wrap {
            max-width: 860px; margin: 36px auto 60px;
            padding: 0 16px;
        }
        .lesson-card {
            background: #fff; border-radius: 16px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 20px rgba(0,0,0,0.06);
            overflow: hidden;
        }
        .lesson-card-top {
            background: linear-gradient(135deg, #4255ff, #6875f5);
            padding: 28px 32px; color: #fff;
        }
        .lesson-card-top h1 { font-size: 1.5rem; font-weight: 800; margin: 0 0 10px; line-height: 1.3; }
        .lesson-meta { display: flex; gap: 10px; flex-wrap: wrap; }
        .lesson-badge {
            font-size: 0.78rem; font-weight: 600; padding: 4px 12px; border-radius: 20px;
            background: rgba(255,255,255,0.2); color: #fff;
        }
        .lesson-body { padding: 32px; }

        .video-wrap {
            border-radius: 12px; overflow: hidden;
            box-shadow: 0 8px 24px rgba(0,0,0,0.12);
            margin-bottom: 32px;
        }
        .video-wrap iframe { display: block; width: 100%; height: 450px; border: none; }

        /* Markdown Renderer */
        .md-body { font-size: 16px; line-height: 1.8; color: #2d3748; }
        .md-body h1, .md-body h2, .md-body h3 { font-weight: 700; color: #1a202c; margin-top: 28px; margin-bottom: 14px; }
        .md-body h1 { font-size: 1.6rem; }
        .md-body h2 { font-size: 1.3rem; padding-bottom: 8px; border-bottom: 2px solid #eff2ff; }
        .md-body h3 { font-size: 1.1rem; color: #4255ff; }
        .md-body p { margin-bottom: 1rem; }
        .md-body ul, .md-body ol { padding-left: 1.5rem; margin-bottom: 1rem; }
        .md-body li { margin-bottom: 6px; }
        .md-body code {
            background: #eff2ff; color: #4255ff;
            border-radius: 5px; padding: 2px 7px; font-size: 0.9em;
        }
        .md-body pre {
            background: #1a202c; border-radius: 10px;
            padding: 20px; overflow-x: auto; margin-bottom: 1rem;
        }
        .md-body pre code { background: transparent; color: #e2e8f0; padding: 0; }
        .md-body blockquote {
            border-left: 4px solid #4255ff; background: #eff2ff;
            border-radius: 0 8px 8px 0; padding: 12px 20px; margin: 0 0 1rem;
            color: #3730a3;
        }
        .md-body strong { color: #1a202c; }

        .nav-btn {
            display: inline-flex; align-items: center; gap: 6px;
            font-size: 0.875rem; font-weight: 600; padding: 8px 18px;
            border-radius: 8px; text-decoration: none; transition: all 0.2s;
        }
        .nav-btn-outline { border: 1.5px solid #e2e8f0; color: #4a5568; }
        .nav-btn-outline:hover { border-color: #4255ff; color: #4255ff; }
        .nav-btn-primary { background: #4255ff; color: #fff; border: none; }
        .nav-btn-primary:hover { background: #3344ee; color: #fff; }
    </style>
</head>
<body>

<!-- NAVBAR -->
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/course_detail?id=${module.courseId}" class="en-logo">Edu<span>Nexus</span></a>
    <div style="display:flex; gap:10px; align-items:center;">
        <a href="${pageContext.request.contextPath}/course_detail?id=${module.courseId}" class="nav-btn nav-btn-outline">
            <i class="fas fa-arrow-left"></i> Quay lại khóa học
        </a>
    </div>
</header>

<div class="lesson-wrap">

    <div class="lesson-card">
        <!-- Top header -->
        <div class="lesson-card-top">
            <h1><c:out value="${lesson.title}"/></h1>
            <div class="lesson-meta">
                <span class="lesson-badge"><i class="fas fa-layer-group me-1"></i><c:out value="${module.title}"/></span>
                <span class="lesson-badge"><i class="fas fa-tag me-1"></i><c:out value="${lesson.lessonType}"/></span>
            </div>
        </div>

        <!-- Body -->
        <div class="lesson-body">
            <!-- Video Player -->
            <div id="video-container" class="video-wrap" style="display:none;"></div>

            <!-- Nội dung Markdown (ẩn, cho JS đọc an toàn) -->
            <div id="raw-markdown" style="display:none;"><c:out value="${lesson.contentMd}" escapeXml="true"/></div>

            <!-- Vùng render Markdown -->
            <div id="content-renderer" class="md-body"></div>

            <!-- Nút điều hướng dưới cùng -->
            <div class="d-flex justify-content-between align-items-center mt-5 pt-4"
                 style="border-top: 1px solid #f0f2f5;">
                <a href="${pageContext.request.contextPath}/course_detail?id=${module.courseId}" class="nav-btn nav-btn-outline">
                    <i class="fas fa-th-list"></i> Danh sách bài học
                </a>
                <a href="${pageContext.request.contextPath}/flashcard_list?moduleId=${module.id}" class="nav-btn nav-btn-primary">
                    🧠 Ôn tập Flashcard
                </a>
            </div>
        </div>
    </div>
</div>

<script>
    // Parse Markdown an toàn từ HTML ẩn
    const rawDiv = document.getElementById('raw-markdown');
    let md = rawDiv.innerHTML
        .replace(/&lt;/g,'<').replace(/&gt;/g,'>')
        .replace(/&quot;/g,'"').replace(/&amp;/g,'&').replace(/&#039;/g,"'");
    document.getElementById('content-renderer').innerHTML = marked.parse(md);

    // Embed YouTube
    const videoUrl = "${lesson.videoUrl}";
    if (videoUrl && videoUrl.trim()) {
        let vid = '';
        if (videoUrl.includes('v=')) vid = videoUrl.split('v=')[1];
        else if (videoUrl.includes('youtu.be/')) vid = videoUrl.split('youtu.be/')[1];
        if (vid) {
            vid = vid.split('&')[0].split('?')[0];
            const container = document.getElementById('video-container');
            container.innerHTML = '<iframe src="https://www.youtube.com/embed/' + vid + '" allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>';
            container.style.display = 'block';
        }
    }
</script>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
