<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Danh sách Flashcard - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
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
        .en-logo { font-size: 1.3rem; font-weight: 800; color: #4255ff; text-decoration: none; }
        .en-logo span { color: #1a202c; }
        .page-hero {
            background: linear-gradient(135deg, #4255ff 0%, #6875f5 60%, #a78bfa 100%);
            color: #fff; padding: 36px 0;
        }
        .page-hero h2 { font-size: 1.6rem; font-weight: 800; margin: 0 0 4px; }
        .page-hero p { margin: 0; opacity: 0.8; font-size: 0.9rem; }
        .set-card {
            background: #fff; border-radius: 14px; border: 1px solid #e2e8f0;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05); height: 100%;
            display: flex; flex-direction: column; overflow: hidden;
            transition: transform 0.25s, box-shadow 0.25s;
        }
        .set-card:hover { transform: translateY(-5px); box-shadow: 0 16px 40px rgba(66,85,255,0.12); }
        .set-card-body { padding: 22px; flex-grow: 1; }
        .set-tag { font-size: 0.72rem; font-weight: 600; color: #4255ff; background: #eff2ff; padding: 3px 10px; border-radius: 20px; display: inline-block; margin-bottom: 10px; }
        .set-title { font-size: 1rem; font-weight: 700; color: #1a202c; margin-bottom: 8px; }
        .set-desc { font-size: 0.875rem; color: #718096; line-height: 1.5; }
        .set-footer { padding: 14px 22px; border-top: 1px solid #f0f2f5; display: flex; justify-content: space-between; align-items: center; }
        .btn-study { background: #4255ff; color: #fff; font-size: 0.875rem; font-weight: 600; padding: 8px 20px; border-radius: 8px; border: none; text-decoration: none; }
        .btn-study:hover { background: #3344ee; color: #fff; }
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/courses" class="en-logo">Edu<span>Nexus</span></a>
    <a href="${pageContext.request.contextPath}/course_detail?id=${module.courseId}" style="font-size:0.875rem; color:#4a5568; text-decoration:none; font-weight:500;">
        <i class="fas fa-arrow-left me-1"></i>Quay lại khóa học
    </a>
</header>
<div class="page-hero">
    <div class="container">
        <h2>🧠 Bộ Flashcard — <c:out value="${module.title}"/></h2>
        <p>Chọn bộ thẻ bạn muốn ôn tập</p>
    </div>
</div>
<div class="container" style="padding: 36px 15px 60px;">
    
    <c:if test="${user.role == 'SME' || user.role == 'ADMIN'}">
        <div class="d-flex justify-content-end mb-4">
            <button class="btn btn-primary btn-study" data-bs-toggle="modal" data-bs-target="#addSetModal">
                <i class="fas fa-plus-circle me-1"></i> Tạo bộ thẻ ghi nhớ mới
            </button>
        </div>
    </c:if>

    <c:choose>
        <c:when test="${empty sets}">
            <div class="text-center py-5" style="color:#a0aec0;">
                <i class="fas fa-layer-group fa-3x mb-3 d-block opacity-50"></i>
                <h5>Chưa có bộ thẻ nào</h5>
                <p style="font-size:0.9rem;">Giảng viên chưa tạo Flashcard cho chương học này.</p>
            </div>
        </c:when>
        <c:otherwise>
            <div class="row row-cols-1 row-cols-md-2 row-cols-lg-3 g-4">
                <c:forEach var="set" items="${sets}">
                    <div class="col">
                        <div class="set-card">
                            <div class="set-card-body">
                                <span class="set-tag">📦 Bộ thẻ</span>
                                <div class="set-title"><c:out value="${set.title}"/></div>
                                <div class="set-desc"><c:out value="${set.description}" default="Không có mô tả."/></div>
                            </div>
                            <div class="set-footer flex-wrap gap-2">
                                <div class="d-flex align-items-center justify-content-between w-100">
                                    <c:choose>
                                        <c:when test="${set.isPublished}">
                                            <span style="font-size:0.78rem; color:#16a34a; font-weight:600;"><i class="fas fa-check-circle me-1"></i>Sẵn sàng</span>
                                        </c:when>
                                        <c:otherwise>
                                            <span style="font-size:0.78rem; color:#a0aec0; font-weight:600;"><i class="fas fa-lock me-1"></i>Chưa mở</span>
                                        </c:otherwise>
                                    </c:choose>
                                    <div class="d-flex gap-2 align-items-center">
                                        <c:choose>
                                            <c:when test="${set.isPublished || user.role == 'SME' || user.role == 'ADMIN'}">
                                                <a href="${pageContext.request.contextPath}/flashcard_study?setId=${set.id}&amp;courseId=${module.courseId}&amp;moduleId=${module.id}" class="btn-study py-1 px-3">🚀 Học</a>
                                            </c:when>
                                            <c:otherwise>
                                                <button disabled style="background:#e2e8f0; color:#a0aec0; padding:4px 12px; border-radius:8px; border:none; font-size:0.875rem;">Chưa mở</button>
                                            </c:otherwise>
                                        </c:choose>
                                        
                                        <c:if test="${user.role == 'SME' || user.role == 'ADMIN'}">
                                            <a href="${pageContext.request.contextPath}/sme/flashcard_editor?setId=${set.id}&amp;from=list" class="btn btn-sm btn-outline-secondary" title="Sửa nội dung bộ thẻ" style="padding: 4px 8px; border-radius: 8px;">
                                                <i class="fas fa-pen"></i>
                                            </a>
                                            <a href="${pageContext.request.contextPath}/sme/flashcard_ai_staging?setId=${set.id}&amp;from=list" class="btn btn-sm btn-outline-info" title="Tạo thẻ tự động bằng AI" style="padding: 4px 8px; border-radius: 8px;">
                                                <i class="fas fa-robot"></i>
                                            </a>
                                            <form action="${pageContext.request.contextPath}/sme/flashcard_set_manage" method="post" onsubmit="return confirm('Bạn có chắc chắn muốn xóa toàn bộ bộ thẻ này không? Hành động này không thể hoàn tác!');" style="display:inline;">
                                                <input type="hidden" name="action" value="delete">
                                                <input type="hidden" name="setId" value="${set.id}">
                                                <input type="hidden" name="moduleId" value="${module.id}">
                                                <button type="submit" class="btn btn-sm btn-outline-danger" title="Xóa bộ thẻ" style="padding: 4px 8px; border-radius: 8px;">
                                                    <i class="fas fa-trash"></i>
                                                </button>
                                            </form>
                                        </c:if>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </c:forEach>
            </div>
        </c:otherwise>
    </c:choose>
</div>

<!-- Modal Thêm Bộ Thẻ Mới (Dành cho SME/ADMIN) -->
<c:if test="${user.role == 'SME' || user.role == 'ADMIN'}">
    <div class="modal fade" id="addSetModal" tabindex="-1" aria-labelledby="addSetModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content" style="border-radius: 16px;">
                <form action="${pageContext.request.contextPath}/sme/flashcard_set_manage" method="post">
                    <input type="hidden" name="action" value="create">
                    <input type="hidden" name="moduleId" value="${module.id}">
                    <div class="modal-header">
                        <h5 class="modal-title fw-bold" id="addSetModalLabel"><i class="fas fa-plus-circle text-primary me-2"></i>Tạo bộ Flashcard mới</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label for="setTitle" class="form-label fw-semibold">Tiêu đề bộ thẻ <span class="text-danger">*</span></label>
                            <input type="text" class="form-control" id="setTitle" name="title" required placeholder="Ví dụ: Thuật ngữ OOP, Lệnh SELECT cơ bản...">
                        </div>
                        <div class="mb-3">
                            <label for="setDescription" class="form-label fw-semibold">Mô tả ngắn</label>
                            <textarea class="form-control" id="setDescription" name="description" rows="3" placeholder="Mô tả tóm tắt nội dung bộ thẻ này..."></textarea>
                        </div>
                        <div class="form-check form-switch mb-3">
                            <input class="form-check-input" type="checkbox" id="isPublished" name="isPublished" value="true" checked>
                            <label class="form-check-input-label fw-semibold" for="isPublished">Xuất bản ngay cho học viên học</label>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal" style="border-radius: 8px;">Hủy</button>
                        <button type="submit" class="btn btn-primary" style="background:#4255ff; border:none; border-radius: 8px; font-weight:600;">Tạo bộ thẻ</button>
                    </div>
                </form>
            </div>
        </div>
    </div>
</c:if>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
