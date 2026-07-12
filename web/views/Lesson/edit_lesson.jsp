<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sửa bài học - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <!-- EasyMDE CSS -->
    <link rel="stylesheet" href="https://unpkg.com/easymde/dist/easymde.min.css">
    <style>
        *{box-sizing:border-box;}
        body{font-family:'Inter',sans-serif;background:#f7f8fc;min-height:100vh;}
        .en-navbar{background:#fff;border-bottom:1px solid #e2e8f0;padding:0 2rem;height:64px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:1000;box-shadow:0 1px 4px rgba(0,0,0,.06);}
        .en-logo{font-size:1.3rem;font-weight:800;color:#4255ff;text-decoration:none;}
        .en-logo span{color:#1a202c;}
        .form-wrap{max-width:760px;margin:40px auto;padding:0 16px 60px;}
        .breadcrumb{font-size:.85rem;margin-bottom:24px;}
        .breadcrumb-item a{color:#4255ff;text-decoration:none;}
        .form-card{background:#fff;border-radius:16px;border:1px solid #e2e8f0;box-shadow:0 4px 20px rgba(0,0,0,.06);overflow:hidden;}
        .form-card-header{background:linear-gradient(135deg,#f59e0b,#d97706);padding:24px 28px;color:#fff;}
        .form-card-header h4{font-size:1.2rem;font-weight:800;margin:0;display:flex;align-items:center;gap:10px;}
        .form-card-header p{margin:6px 0 0;opacity:.85;font-size:.875rem;}
        .form-card-body{padding:28px;}
        .form-label{font-weight:600;font-size:.875rem;color:#374151;margin-bottom:5px;}
        .form-control,.form-select{border:1.5px solid #e2e8f0;border-radius:9px;padding:10px 14px;font-size:.95rem;font-family:'Inter',sans-serif;transition:border-color .2s,box-shadow .2s;}
        .form-control:focus,.form-select:focus{border-color:#4255ff;box-shadow:0 0 0 3px rgba(66,85,255,.12);outline:none;}
        .required-star{color:#ef4444;}
        .btn-submit{background:#f59e0b;color:#fff;font-weight:700;font-size:.95rem;padding:12px 28px;border-radius:10px;border:none;cursor:pointer;transition:background .2s,transform .2s;}
        .btn-submit:hover{background:#d97706;transform:translateY(-1px);}
        .btn-cancel{background:#f1f5f9;color:#64748b;font-weight:600;font-size:.95rem;padding:12px 24px;border-radius:10px;border:none;text-decoration:none;transition:background .2s;}
        .btn-cancel:hover{background:#e2e8f0;color:#374151;}
        .divider{height:1px;background:#f0f2f5;margin:20px 0;}

        /* EasyMDE custom styles */
        .CodeMirror {
            font-family: 'Inter', sans-serif !important;
            font-size: 15px !important;
            line-height: 1.7 !important;
            background-color: #fafafa !important;
            border-bottom-left-radius: 9px;
            border-bottom-right-radius: 9px;
        }
        .editor-toolbar {
            border-top-left-radius: 9px;
            border-top-right-radius: 9px;
            background-color: #f8fafc;
            border-color: #e2e8f0;
        }
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/courses" class="en-logo">Edu<span>Nexus</span></a>
    <a href="${pageContext.request.contextPath}/course_detail?id=${courseId}" style="font-size:.875rem;color:#718096;text-decoration:none;font-weight:500;">
        <i class="fas fa-arrow-left me-1"></i>Quay lại khóa học
    </a>
</header>

<div class="form-wrap">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/courses">Khóa học</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/course_detail?id=${courseId}">Chi tiết</a></li>
            <li class="breadcrumb-item active text-muted">Sửa bài học</li>
        </ol>
    </nav>

    <div class="form-card">
        <div class="form-card-header">
            <h4><i class="fas fa-pen"></i>Sửa bài học</h4>
            <p><c:out value="${lesson.title}"/></p>
        </div>
        <div class="form-card-body">
            <form action="${pageContext.request.contextPath}/edit_lesson" method="post">
                <input type="hidden" name="courseId" value="${courseId}">
                <input type="hidden" name="id" value="${lesson.id}">

                <div class="mb-3">
                    <label for="title" class="form-label">Tên bài học <span class="required-star">*</span></label>
                    <input type="text" id="title" name="title" class="form-control" value="<c:out value='${lesson.title}'/>" required autofocus>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="lessonType" class="form-label">Loại bài học <span class="required-star">*</span></label>
                        <select id="lessonType" name="lessonType" class="form-select">
                            <option value="VIDEO" ${lesson.lessonType=='VIDEO' ? 'selected' : ''}>Video</option>
                            <option value="TEXT" ${lesson.lessonType=='TEXT' ? 'selected' : ''}>Văn bản (Markdown)</option>
                            <option value="QUIZ" ${lesson.lessonType=='QUIZ' ? 'selected' : ''}>Bài trắc nghiệm</option>
                        </select>
                    </div>
                    <div class="col-md-6">
                        <label for="orderIndex" class="form-label">Thứ tự <span class="required-star">*</span></label>
                        <input type="number" id="orderIndex" name="orderIndex" class="form-control" value="${lesson.orderIndex}" required>
                    </div>
                </div>

                <div class="mb-3">
                    <label for="videoUrl" class="form-label">Đường dẫn Video</label>
                    <input type="url" id="videoUrl" name="videoUrl" class="form-control" value="<c:out value='${lesson.videoUrl}'/>">
                </div>

                <div class="mb-4">
                    <div class="d-flex justify-content-between align-items-center mb-2">
                        <label for="contentMd" class="form-label mb-0">Nội dung (Hỗ trợ Markdown)</label>
                        <button type="button" id="ai-button" class="btn btn-sm btn-info text-white fw-bold" style="background:#06b6d4; border:none; border-radius:6px; padding: 4px 12px; font-size:0.8rem;">
                            ✨ Gợi ý bởi AI
                        </button>
                    </div>
                    <textarea id="contentMd" name="contentMd" class="form-control" rows="8"><c:out value="${lesson.contentMd}" /></textarea>
                </div>

                <div class="divider"></div>
                <div class="d-flex gap-3">
                    <button type="submit" class="btn-submit"><i class="fas fa-save me-2"></i>Lưu thay đổi</button>
                    <a href="${pageContext.request.contextPath}/course_detail?id=${courseId}" class="btn-cancel">Hủy</a>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<!-- EasyMDE JS -->
<script src="https://unpkg.com/easymde/dist/easymde.min.js"></script>
<script>
    const easyMDE = new EasyMDE({
        element: document.getElementById('contentMd'),
        spellChecker: false,
        placeholder: "Nội dung bài học..."
    });

    document.getElementById('ai-button').addEventListener('click', function () {
        const topic = document.getElementById('title').value.trim();
        if (!topic) {
            alert("Vui lòng nhập Tên bài học trước để AI biết chủ đề cần viết!");
            document.getElementById('title').focus();
            return;
        }

        const aiBtn = this;
        const originalText = aiBtn.innerHTML;
        aiBtn.innerHTML = "⏳ Đang tạo...";
        aiBtn.disabled = true;

        fetch('${pageContext.request.contextPath}/ai_generate', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'topic=' + encodeURIComponent(topic)
        })
        .then(response => {
            if (!response.ok) {
                return response.json().then(errData => { throw new Error(errData.error || "Lỗi"); });
            }
            return response.json();
        })
        .then(data => {
            if (data.content) {
                easyMDE.value(data.content);
            } else {
                alert("Lỗi khi tải gợi ý từ AI.");
            }
        })
        .catch(err => {
            alert(err.message || "Không thể tải gợi ý AI.");
        })
        .finally(() => {
            aiBtn.innerHTML = originalText;
            aiBtn.disabled = false;
        });
    });
</script>
</body>
</html>