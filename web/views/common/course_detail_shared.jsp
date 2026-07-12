<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><c:out value="${course.title}" /> - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Global style — phải đặt sau Bootstrap để override -->
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/style.css">
</head>
<body>

<%-- Navbar thích nghi theo role --%>
<nav class="navbar navbar-expand-lg navbar-dark shadow-sm
    <c:choose>
        <c:when test="${user.role == 'ADMIN'}">bg-dark</c:when>
        <c:when test="${user.role == 'SME'}">bg-secondary</c:when>
        <c:otherwise>bg-primary</c:otherwise>
    </c:choose>">
    <div class="container">
        <a class="navbar-brand fw-bold" href="${pageContext.request.contextPath}/courses">
            <i class="fas fa-graduation-cap me-2"></i>EduNexus
        </a>
        <div class="d-flex gap-2 ms-auto align-items-center">
            <c:choose>
                <c:when test="${user.role == 'ADMIN'}">
                    <a href="${pageContext.request.contextPath}/admin/admin_dashboard"
                       class="btn btn-outline-light btn-sm"><i class="fas fa-arrow-left me-1"></i>Admin Dashboard</a>
                </c:when>
                <c:when test="${user.role == 'SME'}">
                    <a href="${pageContext.request.contextPath}/courses"
                       class="btn btn-outline-light btn-sm"><i class="fas fa-arrow-left me-1"></i>Danh sách của tôi</a>
                </c:when>
                <c:when test="${user.role == 'STUDENT'}">
                    <a href="${pageContext.request.contextPath}/student/student_dashboard"
                       class="btn btn-outline-light btn-sm"><i class="fas fa-home me-1"></i>Dashboard học viên</a>
                </c:when>
                <c:otherwise>
                    <a href="${pageContext.request.contextPath}/courses"
                       class="btn btn-outline-light btn-sm"><i class="fas fa-arrow-left me-1"></i>Danh sách khóa học</a>
                </c:otherwise>
            </c:choose>
            <a href="${pageContext.request.contextPath}/logout" class="btn btn-outline-warning btn-sm">
                <i class="fas fa-sign-out-alt me-1"></i>Đăng xuất
            </a>
        </div>
    </div>
</nav>

<div class="container page-container">

    <c:if test="${empty course}">
        <div class="alert alert-warning mt-4">Không tìm thấy khóa học.</div>
    </c:if>

    <c:if test="${not empty course}">

        <%-- Breadcrumb --%>
        <nav aria-label="breadcrumb" class="mb-4 mt-2">
            <ol class="breadcrumb" style="font-size: 0.875rem;">
                <li class="breadcrumb-item">
                    <a href="${pageContext.request.contextPath}/courses" class="text-decoration-none">Khóa học</a>
                </li>
                <li class="breadcrumb-item active text-muted"><c:out value="${course.title}" /></li>
            </ol>
        </nav>

        <%-- Layout: col-8 (nội dung) + col-4 (sidebar) --%>
        <div class="row g-4 d-flex flex-wrap">

            <%-- CỘT TRÁI: Nội dung khóa học (col-main) --%>
            <div class="col-lg-8 col-main">

                <%-- Card: Tổng quan khóa học --%>
                <div class="card mb-4">
                    <div class="card-body p-4">

                        <div class="d-flex align-items-start gap-3 mb-3 flex-wrap">
                            <div class="flex-grow-1">
                                <h2 class="fw-bold mb-2" style="font-size: 24px;">
                                    <c:out value="${course.title}" />
                                </h2>
                                <div class="d-flex gap-2 flex-wrap align-items-center">
                                    <span class="badge bg-primary">
                                        <i class="fas fa-tag me-1"></i><c:out value="${course.category}" />
                                    </span>
                                    <c:choose>
                                        <c:when test="${course.status == 'PUBLISHED'}">
                                            <span class="badge bg-success">
                                                <i class="fas fa-check-circle me-1"></i>Đã xuất bản
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="badge bg-secondary">
                                                <i class="fas fa-edit me-1"></i>Bản nháp
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                </div>
                            </div>
                        </div>

                        <hr class="my-3">

                        <h6 class="text-muted text-uppercase fw-semibold mb-2" style="font-size: 0.75rem; letter-spacing: 0.08em;">
                            <i class="fas fa-align-left me-1"></i>Mô tả khóa học
                        </h6>
                        <p style="white-space: pre-wrap; font-size: 16px; line-height: 1.7;">
                            <c:out value="${course.description}" />
                        </p>
                    </div>
                </div>

                <%-- Card: Nội dung chương học --%>
                <div class="card">
                    <div class="card-header">
                        <i class="fas fa-list me-2 text-primary"></i>Nội dung khóa học
                        <c:if test="${not empty mList}">
                            <span class="badge bg-light text-dark ms-2">${mList.size()} chương</span>
                        </c:if>
                    </div>
                    <div class="card-body p-3">
                        <c:choose>
                            <c:when test="${empty mList}">
                                <div class="text-center py-4 text-muted">
                                    <i class="fas fa-box-open fa-2x mb-2 d-block opacity-50"></i>
                                    Chưa có chương học nào.
                                </div>
                            </c:when>
                            <c:otherwise>
                                <div class="accordion" id="acc">
                                    <c:forEach var="m" items="${mList}" varStatus="st">
                                        <div class="accordion-item mb-2">
                                            <h2 class="accordion-header d-flex justify-content-between align-items-center">
                                                <button class="accordion-button flex-grow-1 ${st.first ? '' : 'collapsed'}"
                                                        type="button" data-bs-toggle="collapse"
                                                        data-bs-target="#mod${m.id}">
                                                    <i class="fas fa-book-open me-2 opacity-50"></i>
                                                    <c:out value="${m.title}" />
                                                </button>

                                                <div class="d-flex ms-2 me-2 align-items-center gap-2 flex-shrink-0">
                                                     <%-- Nút Flashcard (hiện cho tất cả) --%>
                                                     <a href="${pageContext.request.contextPath}/flashcard_list?moduleId=${m.id}"
                                                        class="btn btn-sm btn-outline-primary text-nowrap"
                                                        title="Học Flashcard chương này"
                                                        style="border-radius: 8px;">
                                                         🧠 Flashcard
                                                     </a>
                                                     
                                                     <%-- Nút Luyện tập Trắc nghiệm (chỉ hiện cho STUDENT hoặc SME) --%>
                                                     <c:if test="${user.role == 'STUDENT' || user.role == 'SME'}">
                                                         <a href="${pageContext.request.contextPath}/student/practice_questions?courseId=${course.id}"
                                                            class="btn btn-sm btn-outline-success text-nowrap"
                                                            title="Luyện tập trắc nghiệm khóa học"
                                                            style="border-radius: 8px;">
                                                             📝 Trắc nghiệm
                                                         </a>
                                                     </c:if>

                                                    <%-- Nút quản lý (chỉ SME/ADMIN) --%>
                                                    <c:if test="${user.role == 'SME' || user.role == 'ADMIN'}">
                                                        <div class="btn-group btn-group-sm">
                                                            <a href="${pageContext.request.contextPath}/sme/assignment_list?moduleId=${m.id}"
                                                               class="btn btn-outline-warning" title="Quản lý bài tập">
                                                                <i class="fas fa-tasks"></i>
                                                            </a>
                                                            <a href="${pageContext.request.contextPath}/add_lesson?moduleId=${m.id}"
                                                               class="btn btn-outline-success" title="Thêm bài học">
                                                                <i class="fas fa-plus"></i>
                                                            </a>
                                                            <a href="${pageContext.request.contextPath}/edit_module?id=${m.id}"
                                                               class="btn btn-outline-secondary" title="Sửa chương">
                                                                <i class="fas fa-pen"></i>
                                                            </a>
                                                            <a href="${pageContext.request.contextPath}/delete_module?id=${m.id}"
                                                               class="btn btn-outline-danger" title="Xóa chương"
                                                               onclick="return confirm('Xóa chương này sẽ xóa tất cả bài học bên trong. Tiếp tục?');">
                                                                <i class="fas fa-trash"></i>
                                                            </a>
                                                        </div>
                                                    </c:if>
                                                </div>
                                            </h2>

                                            <div id="mod${m.id}"
                                                 class="accordion-collapse collapse ${st.first ? 'show' : ''}">
                                                <div class="accordion-body p-0">
                                                    <c:choose>
                                                        <c:when test="${empty lessonMap[m.id] && empty assignmentMap[m.id]}">
                                                            <p class="text-muted p-3 mb-0" style="font-size: 0.9rem;">
                                                                <i class="fas fa-info-circle me-1"></i>Chưa có bài học hoặc bài tập.
                                                            </p>
                                                        </c:when>
                                                        <c:otherwise>
                                                            <ul class="list-group list-group-flush">
                                                                <c:forEach var="l" items="${lessonMap[m.id]}">
                                                                    <li class="list-group-item d-flex justify-content-between align-items-center">
                                                                        <a href="${pageContext.request.contextPath}/lesson_detail?id=${l.id}"
                                                                           class="lesson-link text-decoration-none d-flex align-items-center gap-2">
                                                                            <c:choose>
                                                                                <c:when test="${l.lessonType == 'VIDEO'}">
                                                                                    <i class="fas fa-play-circle text-primary"></i>
                                                                                </c:when>
                                                                                <c:otherwise>
                                                                                    <i class="fas fa-file-alt text-info"></i>
                                                                                </c:otherwise>
                                                                            </c:choose>
                                                                            <span style="font-size: 0.95rem; font-weight: 500; color: #2d3748;">
                                                                                <c:out value="${l.title}" />
                                                                            </span>
                                                                        </a>
                                                                        <div class="d-flex align-items-center gap-2 flex-shrink-0">
                                                                            <span class="badge bg-light text-dark border" style="font-size: 0.72rem;">
                                                                                <c:out value="${l.lessonType}" />
                                                                            </span>
                                                                            <c:if test="${user.role == 'SME' || user.role == 'ADMIN'}">
                                                                                <a href="${pageContext.request.contextPath}/edit_lesson?id=${l.id}"
                                                                                   class="btn btn-sm btn-outline-secondary py-0 px-2"
                                                                                   title="Sửa bài học">
                                                                                    <i class="fas fa-pen" style="font-size:0.7rem;"></i>
                                                                                </a>
                                                                                <a href="${pageContext.request.contextPath}/delete_lesson?id=${l.id}"
                                                                                   class="btn btn-sm btn-outline-danger py-0 px-2"
                                                                                   title="Xóa bài học"
                                                                                   onclick="return confirm('Xóa bài học này?');">
                                                                                    <i class="fas fa-trash" style="font-size:0.7rem;"></i>
                                                                                </a>
                                                                            </c:if>
                                                                        </div>
                                                                    </li>
                                                                </c:forEach>

                                                                <c:forEach var="a" items="${assignmentMap[m.id]}">
                                                                    <li class="list-group-item d-flex justify-content-between align-items-center" style="background-color: #fafbfe;">
                                                                        <c:choose>
                                                                            <c:when test="${user.role == 'SME' || user.role == 'ADMIN'}">
                                                                                <a href="${pageContext.request.contextPath}/sme/assignment_detail?id=${a.id}"
                                                                                   class="lesson-link text-decoration-none d-flex align-items-center gap-2">
                                                                                    <i class="fas fa-file-signature text-warning"></i>
                                                                                    <span style="font-size: 0.95rem; font-weight: 600; color: #2d3748;">
                                                                                        📝 Bài tập: <c:out value="${a.title}" />
                                                                                    </span>
                                                                                </a>
                                                                            </c:when>
                                                                            <c:otherwise>
                                                                                <a href="${pageContext.request.contextPath}/student/assignment_submit?assignmentId=${a.id}"
                                                                                   class="lesson-link text-decoration-none d-flex align-items-center gap-2">
                                                                                    <i class="fas fa-file-signature text-warning"></i>
                                                                                    <span style="font-size: 0.95rem; font-weight: 600; color: #2d3748;">
                                                                                        📝 Bài tập: <c:out value="${a.title}" />
                                                                                    </span>
                                                                                </a>
                                                                            </c:otherwise>
                                                                        </c:choose>
                                                                        <div class="d-flex align-items-center gap-2 flex-shrink-0">
                                                                            <span class="badge bg-warning-subtle text-warning border border-warning" style="font-size: 0.72rem; color: #d97706 !important;">
                                                                                BÀI TẬP
                                                                            </span>
                                                                            <c:if test="${user.role == 'SME' || user.role == 'ADMIN'}">
                                                                                <a href="${pageContext.request.contextPath}/sme/assignment_detail?id=${a.id}"
                                                                                   class="btn btn-sm btn-outline-secondary py-0 px-2"
                                                                                   title="Sửa bài tập">
                                                                                    <i class="fas fa-pen" style="font-size:0.7rem;"></i>
                                                                                </a>
                                                                                <a href="${pageContext.request.contextPath}/sme/assignment_delete?id=${a.id}"
                                                                                   class="btn btn-sm btn-outline-danger py-0 px-2"
                                                                                   title="Xóa bài tập"
                                                                                   onclick="return confirm('Xóa bài tập này?');">
                                                                                    <i class="fas fa-trash" style="font-size:0.7rem;"></i>
                                                                                </a>
                                                                            </c:if>
                                                                        </div>
                                                                    </li>
                                                                </c:forEach>
                                                            </ul>
                                                        </c:otherwise>
                                                    </c:choose>
                                                </div>
                                            </div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </c:otherwise>
                        </c:choose>
                    </div>
                </div>
            </div>

            <%-- CỘT PHẢI: Sidebar (col-sidebar) --%>
            <div class="col-lg-4 col-sidebar">

                <%-- Card: Hành động --%>
                <div class="card mb-3">
                    <div class="card-header">
                        <i class="fas fa-bolt me-2 text-warning"></i>Hành động
                    </div>
                    <div class="card-body d-grid gap-2 p-3">

                        <%-- SME & ADMIN mới thấy các nút quản lý --%>
                        <c:if test="${user.role == 'SME' || user.role == 'ADMIN'}">
                            <a href="${pageContext.request.contextPath}/edit_course?id=${course.id}"
                               class="btn btn-warning">
                                <i class="fas fa-pen me-2"></i>Sửa thông tin
                            </a>
                            <a href="${pageContext.request.contextPath}/add_module?courseId=${course.id}"
                               class="btn btn-outline-primary">
                                <i class="fas fa-plus-circle me-2"></i>Thêm chương học
                            </a>
                            <a href="${pageContext.request.contextPath}/sme/lesson_ai_staging?courseId=${course.id}"
                               class="btn btn-outline-info">
                                <i class="fas fa-robot me-2"></i>AI Lesson Staging
                            </a>
                            <a href="${pageContext.request.contextPath}/sme/lesson_extract?courseId=${course.id}"
                               class="btn btn-outline-info">
                                <i class="fas fa-file-audio me-2"></i>Lesson Text Extract
                            </a>
                            <a href="${pageContext.request.contextPath}/sme/question_bank?courseId=${course.id}"
                               class="btn btn-outline-dark">
                                <i class="fas fa-database me-2"></i>Question Bank
                            </a>
                            <a href="${pageContext.request.contextPath}/sme/flashcard_editor?courseId=${course.id}"
                               class="btn btn-outline-secondary">
                                <i class="fas fa-clone me-2"></i>Flashcard Editor
                            </a>
                            <a href="${pageContext.request.contextPath}/course_delete?id=${course.id}"
                               class="btn btn-outline-danger"
                               onclick="return confirm('Xóa khóa học này? Hành động này không thể hoàn tác.');">
                                <i class="fas fa-trash me-2"></i>Xóa khóa học
                            </a>
                            <hr class="my-1">
                        </c:if>

                        <%-- Chỉ Student và SME thấy nút Luyện tập trắc nghiệm --%>
                        <c:if test="${user.role == 'STUDENT' || user.role == 'SME'}">
                            <a href="${pageContext.request.contextPath}/student/practice_questions?courseId=${course.id}"
                               class="btn btn-primary" style="background:#4255ff; border:none;">
                                <i class="fas fa-clipboard-question me-2"></i>Luyện tập Trắc nghiệm
                            </a>
                        </c:if>
                        <a href="${pageContext.request.contextPath}/courses"
                           class="btn btn-outline-secondary">
                            <i class="fas fa-th-large me-2"></i>Danh sách khóa học
                        </a>
                    </div>
                </div>

                <%-- Card: Thông tin --%>
                <div class="card">
                    <div class="card-header">
                        <i class="fas fa-info-circle me-2 text-info"></i>Thông tin
                    </div>
                    <ul class="list-group list-group-flush">
                        <li class="list-group-item d-flex justify-content-between align-items-center" style="font-size: 0.9rem;">
                            <span class="text-muted">ID Khóa học</span>
                            <strong>#${course.id}</strong>
                        </li>
                        <li class="list-group-item d-flex justify-content-between align-items-center" style="font-size: 0.9rem;">
                            <span class="text-muted">Danh mục</span>
                            <strong><c:out value="${course.category}" /></strong>
                        </li>
                        <li class="list-group-item d-flex justify-content-between align-items-center" style="font-size: 0.9rem;">
                            <span class="text-muted">Trạng thái</span>
                            <c:choose>
                                <c:when test="${course.status == 'PUBLISHED'}">
                                    <span class="badge bg-success">Đã xuất bản</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-secondary">Bản nháp</span>
                                </c:otherwise>
                            </c:choose>
                        </li>
                        <li class="list-group-item d-flex justify-content-between align-items-center" style="font-size: 0.9rem;">
                            <span class="text-muted">Số chương</span>
                            <strong>${mList.size()}</strong>
                        </li>
                    </ul>
                </div>

            </div>
        </div>
    </c:if>

</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
