<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sửa khóa học - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        *{box-sizing:border-box;}
        body{font-family:'Inter',sans-serif;background:#f7f8fc;min-height:100vh;}
        .en-navbar{background:#fff;border-bottom:1px solid #e2e8f0;padding:0 2rem;height:64px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:1000;box-shadow:0 1px 4px rgba(0,0,0,.06);}
        .en-logo{font-size:1.3rem;font-weight:800;color:#4255ff;text-decoration:none;}
        .en-logo span{color:#1a202c;}
        .form-wrap{max-width:680px;margin:40px auto;padding:0 16px 60px;}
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
        .form-text{font-size:.8rem;color:#9ca3af;margin-top:4px;}
        .required-star{color:#ef4444;}
        .btn-submit{background:#f59e0b;color:#fff;font-weight:700;font-size:.95rem;padding:12px 28px;border-radius:10px;border:none;cursor:pointer;transition:background .2s,transform .2s;}
        .btn-submit:hover{background:#d97706;transform:translateY(-1px);}
        .btn-cancel{background:#f1f5f9;color:#64748b;font-weight:600;font-size:.95rem;padding:12px 24px;border-radius:10px;border:none;text-decoration:none;transition:background .2s;}
        .btn-cancel:hover{background:#e2e8f0;color:#374151;}
        .divider{height:1px;background:#f0f2f5;margin:20px 0;}
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/courses" class="en-logo">Edu<span>Nexus</span></a>
    <a href="${pageContext.request.contextPath}/course_detail?id=${course.id}" style="font-size:.875rem;color:#718096;text-decoration:none;font-weight:500;">
        <i class="fas fa-arrow-left me-1"></i>Quay lại khóa học
    </a>
</header>

<div class="form-wrap">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/courses">Khóa học</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/course_detail?id=${course.id}"><c:out value="${course.title}"/></a></li>
            <li class="breadcrumb-item active text-muted">Sửa</li>
        </ol>
    </nav>

    <div class="form-card">
        <div class="form-card-header">
            <h4><i class="fas fa-pen"></i>Sửa khóa học</h4>
            <p><c:out value="${course.title}"/></p>
        </div>
        <div class="form-card-body">
            <c:if test="${not empty error}">
                <div class="alert alert-danger rounded-3 py-2 mb-4" style="font-size:.875rem;">
                    <i class="fas fa-exclamation-circle me-2"></i><c:out value="${error}"/>
                </div>
            </c:if>

            <form action="${pageContext.request.contextPath}/edit_course" method="post">
                <input type="hidden" name="id" value="${course.id}">

                <div class="mb-3">
                    <label for="title" class="form-label">Tiêu đề <span class="required-star">*</span></label>
                    <input type="text" id="title" name="title" class="form-control"
                           value="<c:out value='${course.title}'/>" required autofocus>
                </div>
                <div class="mb-3">
                    <label for="description" class="form-label">Mô tả</label>
                    <textarea id="description" name="description" class="form-control" rows="4"><c:out value="${course.description}"/></textarea>
                </div>
                <div class="mb-3">
                    <label for="category" class="form-label">Danh mục</label>
                    <input type="text" id="category" name="category" class="form-control"
                           value="<c:out value='${course.category}'/>">
                </div>
                <div class="mb-4">
                    <label for="status" class="form-label">Trạng thái</label>
                    <select id="status" name="status" class="form-select">
                        <option value="DRAFT" ${course.status == 'DRAFT' ? 'selected' : ''}>📝 Bản nháp (Draft)</option>
                        <option value="PUBLISHED" ${course.status == 'PUBLISHED' ? 'selected' : ''}>🚀 Xuất bản (Published)</option>
                    </select>
                </div>
                <div class="divider"></div>
                <div class="d-flex gap-3">
                    <button type="submit" class="btn-submit"><i class="fas fa-save me-2"></i>Lưu thay đổi</button>
                    <c:choose>
                        <c:when test="${user.role == 'ADMIN'}">
                            <a href="${pageContext.request.contextPath}/admin/admin_dashboard" class="btn-cancel">Hủy</a>
                        </c:when>
                        <c:otherwise>
                            <a href="${pageContext.request.contextPath}/course_detail?id=${course.id}" class="btn-cancel">Hủy</a>
                        </c:otherwise>
                    </c:choose>
                </div>
            </form>
        </div>
    </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
