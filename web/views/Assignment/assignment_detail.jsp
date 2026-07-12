<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Chi tiết bài tập - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://unpkg.com/easymde/dist/easymde.min.css">
    <style>
        *{box-sizing:border-box;}
        body{font-family:'Inter',sans-serif;background:#f7f8fc;min-height:100vh;}
        .en-navbar{background:#fff;border-bottom:1px solid #e2e8f0;padding:0 2rem;height:64px;display:flex;align-items:center;justify-content:space-between;position:sticky;top:0;z-index:1000;box-shadow:0 1px 4px rgba(0,0,0,.06);}
        .en-logo{font-size:1.3rem;font-weight:800;color:#4255ff;text-decoration:none;}
        .en-logo span{color:#1a202c;}
        .main-wrap{max-width:1100px;margin:40px auto;padding:0 16px 60px;}
        .breadcrumb{font-size:.85rem;margin-bottom:24px;}
        .breadcrumb-item a{color:#4255ff;text-decoration:none;}
        
        .nav-tabs{border-bottom:2px solid #e2e8f0;}
        .nav-link{border:none !important;color:#64748b;font-weight:600;padding:12px 20px;position:relative;}
        .nav-link.active{color:#4255ff !important;background:none !important;}
        .nav-link.active::after{content:'';position:absolute;bottom:-2px;left:0;right:0;height:3px;background:#4255ff;border-radius:3px;}
        
        .form-card{background:#fff;border-radius:16px;border:1px solid #e2e8f0;box-shadow:0 4px 20px rgba(0,0,0,.06);overflow:hidden;}
        .form-card-header{background:linear-gradient(135deg,#f59e0b,#d97706);padding:24px 28px;color:#fff;}
        .form-card-header h4{font-size:1.2rem;font-weight:800;margin:0;display:flex;align-items:center;gap:10px;}
        .form-card-body{padding:28px;}
        .form-label{font-weight:600;font-size:.875rem;color:#374151;margin-bottom:5px;}
        .form-control,.form-select{border:1.5px solid #e2e8f0;border-radius:9px;padding:10px 14px;font-size:.95rem;font-family:'Inter',sans-serif;}
        
        .btn-submit{background:#f59e0b;color:#fff;font-weight:700;font-size:.95rem;padding:12px 28px;border-radius:10px;border:none;cursor:pointer;transition:background .2s;}
        .btn-submit:hover{background:#d97706;}
        .btn-cancel{background:#f1f5f9;color:#64748b;font-weight:600;font-size:.95rem;padding:12px 24px;border-radius:10px;border:none;text-decoration:none;transition:background .2s;}
        .btn-cancel:hover{background:#e2e8f0;color:#374151;}
        .divider{height:1px;background:#f0f2f5;margin:24px 0;}

        /* Rubric builder style */
        .rubric-table th{font-weight:600;font-size:.85rem;color:#475569;}
        .btn-add-criterion{border:1.5px dashed #4255ff;color:#4255ff;background:none;width:100%;padding:10px;border-radius:8px;font-weight:600;font-size:.875rem;transition:all .2s;}
        .btn-add-criterion:hover{background:rgba(66,85,255,.05);}

        /* Submissions list */
        .sub-table th{background:#f8fafc;font-weight:700;color:#334155;border-bottom:2px solid #e2e8f0;}
        .status-badge{font-size:.75rem;font-weight:700;padding:4px 10px;border-radius:6px;}
        .status-pending{background:#fef3c7;color:#d97706;}
        .status-graded{background:#dcfce7;color:#15803d;}
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/courses" class="en-logo">Edu<span>Nexus</span></a>
    <a href="${pageContext.request.contextPath}/sme/assignment_list?moduleId=${assignment.moduleId}" style="font-size:.875rem;color:#718096;text-decoration:none;font-weight:500;">
        <i class="fas fa-arrow-left me-1"></i>Quay lại danh sách
    </a>
</header>

<div class="main-wrap">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/courses">Khóa học</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/course_detail?id=${module.courseId}">Chi tiết</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/sme/assignment_list?moduleId=${assignment.moduleId}">Bài tập</a></li>
            <li class="breadcrumb-item active text-muted">Xem & Sửa</li>
        </ol>
    </nav>

    <div class="mb-4">
        <ul class="nav nav-tabs" id="myTab" role="tablist">
            <li class="nav-item" role="presentation">
                <button class="nav-link active" id="details-tab" data-bs-toggle="tab" data-bs-target="#details" type="button" role="tab">
                    <i class="fas fa-pen-to-square me-2"></i>Chỉnh sửa bài tập
                </button>
            </li>
            <li class="nav-item" role="presentation">
                <button class="nav-link" id="submissions-tab" data-bs-toggle="tab" data-bs-target="#submissions" type="button" role="tab">
                    <i class="fas fa-users-viewfinder me-2"></i>Bài nộp học sinh (${submissions.size()})
                </button>
            </li>
        </ul>
    </div>

    <div class="tab-content" id="myTabContent">
        <!-- Tab 1: Chi tiết bài tập (Form sửa) -->
        <div class="tab-pane fade show active" id="details" role="tabpanel">
            <div class="form-card">
                <div class="form-card-header">
                    <h4><i class="fas fa-pen"></i>Chỉnh sửa bài tập</h4>
                </div>
                <div class="form-card-body">
                    <c:if test="${not empty error}">
                        <div class="alert alert-danger"><c:out value="${error}"/></div>
                    </c:if>
                    <form action="${pageContext.request.contextPath}/sme/assignment_detail" method="post" id="assignmentForm">
                        <input type="hidden" name="id" value="${assignment.id}">
                        <input type="hidden" name="rubric" id="rubricHiddenInput">

                        <div class="mb-3">
                            <label for="title" class="form-label">Tiêu đề bài tập <span class="text-danger">*</span></label>
                            <input type="text" id="title" name="title" class="form-control" value="<c:out value='${assignment.title}' />" required>
                        </div>

                        <div class="mb-3">
                            <label for="description" class="form-label">Yêu cầu & Đề bài (Markdown)</label>
                            <textarea id="description" name="description" class="form-control" rows="6"><c:out value="${assignment.description}" /></textarea>
                        </div>

                        <div class="row mb-3">
                            <div class="col-md-6">
                                <label for="maxScore" class="form-label">Thang điểm tối đa</label>
                                <input type="number" step="0.5" id="maxScore" name="maxScore" class="form-control" value="${assignment.maxScore}">
                            </div>
                            <div class="col-md-6">
                                <label for="dueDate" class="form-label">Hạn nộp bài</label>
                                <input type="datetime-local" id="dueDate" name="dueDate" class="form-control" value="${assignment.dueDate.toString().substring(0, 16).replace(' ', 'T')}">
                            </div>
                        </div>

                        <div class="mb-3">
                            <div class="form-check form-switch">
                                <input class="form-check-input" type="checkbox" role="switch" id="isPublished" name="isPublished" ${assignment.published ? 'checked' : ''}>
                                <label class="form-check-label fw-semibold text-muted" for="isPublished">Phát hành bài tập</label>
                            </div>
                        </div>

                        <div class="divider"></div>

                        <div class="mb-4">
                            <h5 class="fw-bold mb-3" style="font-size:1rem;color:#1e293b;"><i class="fas fa-list-check me-2 text-primary"></i>Thiết lập tiêu chí đánh giá (Rubric)</h5>
                            
                            <div class="table-responsive">
                                <table class="table align-middle rubric-table">
                                    <thead>
                                        <tr>
                                            <th style="width:30%;">Tên tiêu chí</th>
                                            <th style="width:15%;">Điểm tối đa</th>
                                            <th style="width:45%;">Mô tả tiêu chí</th>
                                            <th style="width:10%; text-align:center;">Xóa</th>
                                        </tr>
                                    </thead>
                                    <tbody id="rubricContainer">
                                        <!-- Javascript sẽ tự động thêm các dòng criteria vào đây -->
                                    </tbody>
                                </table>
                            </div>
                            <button type="button" class="btn-add-criterion" onclick="addCriterionRow()"><i class="fas fa-plus me-1"></i>Thêm tiêu chí</button>
                        </div>

                        <div class="divider"></div>
                        <div class="d-flex gap-3">
                            <button type="submit" class="btn-submit"><i class="fas fa-save me-1"></i>Lưu thay đổi</button>
                            <a href="${pageContext.request.contextPath}/sme/assignment_list?moduleId=${assignment.moduleId}" class="btn-cancel">Hủy</a>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <!-- Tab 2: Danh sách bài nộp của học sinh -->
        <div class="tab-pane fade" id="submissions" role="tabpanel">
            <div class="form-card">
                <div class="form-card-body p-0">
                    <div class="table-responsive">
                        <table class="table table-hover align-middle sub-table mb-0">
                            <thead>
                                <tr>
                                    <th class="ps-4">Học viên</th>
                                    <th>Nội dung bài làm</th>
                                    <th>Thời gian nộp</th>
                                    <th>Trạng thái</th>
                                    <th>Điểm AI</th>
                                    <th class="pe-4 text-end">Hành động</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:if test="${empty submissions}">
                                    <tr>
                                        <td colspan="6" class="text-center py-5 text-muted">
                                            <i class="fas fa-folder-open mb-3" style="font-size:2rem;"></i>
                                            <p class="mb-0">Chưa có học sinh nào nộp bài tập này.</p>
                                        </td>
                                    </tr>
                                </c:if>
                                <c:forEach var="s" items="${submissions}">
                                    <tr>
                                        <td class="ps-4">
                                            <div class="fw-bold text-dark"><c:out value="${s.studentName}"/></div>
                                            <div class="text-muted" style="font-size:.8rem;"><c:out value="${s.studentEmail}"/></div>
                                        </td>
                                        <td>
                                            <span class="text-truncate d-inline-block" style="max-width: 250px;"><c:out value="${s.content}"/></span>
                                            <c:if test="${not empty s.fileUrl}">
                                                <div class="mt-1"><a href="<c:out value='${s.fileUrl}'/>" target="_blank" style="font-size:0.8rem; text-decoration:none;"><i class="fas fa-paperclip"></i> Tệp đính kèm</a></div>
                                            </c:if>
                                        </td>
                                        <td style="font-size:.85rem; color:#475569;"><c:out value="${s.submittedAt}"/></td>
                                        <td>
                                            <c:choose>
                                                <c:when test="${s.status == 'PENDING'}">
                                                    <span class="status-badge status-pending"><i class="fas fa-spinner fa-spin"></i> Đang chấm</span>
                                                </c:when>
                                                <c:otherwise>
                                                    <span class="status-badge status-graded"><i class="fas fa-circle-check"></i> Đã chấm</span>
                                                </c:otherwise>
                                            </c:choose>
                                        </td>
                                        <td class="fw-bold text-dark">${s.score} / ${assignment.maxScore}</td>
                                        <td class="pe-4 text-end">
                                            <!-- Button kích hoạt Modal chi tiết feedback -->
                                            <button type="button" class="btn btn-sm btn-outline-primary" style="border-radius:6px;" onclick="viewFeedback('${s.studentName}', `${s.content}`, `${s.feedback}`, `${s.rubricDetail}`)">
                                                <i class="fas fa-magnifying-glass"></i> Chi tiết
                                            </button>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>

<!-- Modal Chi tiết bài làm và nhận xét AI -->
<div class="modal fade" id="feedbackModal" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered">
        <div class="modal-content" style="border-radius: 16px; overflow: hidden; border:none; box-shadow: 0 10px 30px rgba(0,0,0,0.15);">
            <div class="modal-header" style="background:#4255ff; color:#fff; border:none;">
                <h5 class="modal-title fw-bold" id="modalStudentName">Chi tiết đánh giá của học sinh</h5>
                <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
            </div>
            <div class="modal-body p-4" style="max-height: 70vh; overflow-y: auto;">
                <div class="mb-4">
                    <h6 class="fw-bold text-dark"><i class="fas fa-file-invoice me-2 text-primary"></i>Bài làm của học viên:</h6>
                    <div class="p-3 bg-light rounded-3 text-secondary" style="white-space: pre-wrap; font-size:.9rem;" id="modalStudentContent"></div>
                </div>
                <div class="mb-4">
                    <h6 class="fw-bold text-dark"><i class="fas fa-brain me-2 text-success"></i>Đánh giá tổng quát từ AI:</h6>
                    <div class="p-3 rounded-3 text-success fw-medium" style="background:#f0fdf4;" id="modalAiFeedback"></div>
                </div>
                <div>
                    <h6 class="fw-bold text-dark"><i class="fas fa-table-list me-2 text-warning"></i>Chi tiết điểm theo tiêu chí:</h6>
                    <div class="table-responsive">
                        <table class="table table-bordered align-middle">
                            <thead class="table-light">
                                <tr>
                                    <th>Tiêu chí</th>
                                    <th style="width: 15%;">Điểm</th>
                                    <th>Nhận xét của AI</th>
                                </tr>
                            </thead>
                            <tbody id="modalCriteriaTable">
                                <!-- Điền động -->
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
            <div class="modal-footer" style="border:none; background:#f8fafc;">
                <button type="button" class="btn btn-secondary" style="border-radius:8px;" data-bs-dismiss="modal">Đóng</button>
            </div>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/easymde/dist/easymde.min.js"></script>
<script>
    const easyMDE = new EasyMDE({
        element: document.getElementById('description'),
        spellChecker: false,
        placeholder: "Mô tả đề bài..."
    });

    // Tự động nạp dữ liệu Rubric cũ lên bảng
    const rubricJsonStr = `${assignment.rubric}`;
    const rubricContainer = document.getElementById('rubricContainer');

    function renderInitialRubric() {
        try {
            if (rubricJsonStr && rubricJsonStr.trim() !== "") {
                const data = JSON.parse(rubricJsonStr);
                data.forEach(item => {
                    createRow(item.criterion, item.max_score, item.description);
                });
            } else {
                // Tạo sẵn 2 dòng mặc định nếu trống
                createRow("Độ chính xác", 5.0, "Giải đúng kết quả yêu cầu");
                createRow("Bố cục & Trình bày", 5.0, "Trình bày rõ ràng mạch lạc");
            }
        } catch (e) {
            console.error("Lỗi parse Rubric JSON:", e);
            createRow("Độ chính xác", 5.0, "Giải đúng kết quả yêu cầu");
        }
    }

    function createRow(name, score, desc) {
        const tr = document.createElement('tr');
        tr.className = 'rubric-row';
        tr.innerHTML = `
            <td><input type="text" class="form-control r-name" value="${name}" required></td>
            <td><input type="number" step="0.5" class="form-control r-score" value="${score}" required></td>
            <td><input type="text" class="form-control r-desc" value="${desc}" required></td>
            <td class="text-center"><button type="button" class="btn btn-sm btn-link text-danger" onclick="deleteRow(this)"><i class="fas fa-trash-alt"></i></button></td>
        `;
        rubricContainer.appendChild(tr);
    }

    function addCriterionRow() {
        createRow("", 0.0, "");
    }

    function deleteRow(btn) {
        btn.closest('tr').remove();
    }

    document.getElementById('assignmentForm').addEventListener('submit', function (e) {
        const rows = document.querySelectorAll('.rubric-row');
        const rubricList = [];
        rows.forEach(row => {
            const name = row.querySelector('.r-name').value.trim();
            const score = parseFloat(row.querySelector('.r-score').value) || 0;
            const desc = row.querySelector('.r-desc').value.trim();
            if (name) {
                rubricList.push({
                    criterion: name,
                    max_score: score,
                    description: desc
                });
            }
        });
        document.getElementById('rubricHiddenInput').value = JSON.stringify(rubricList);
    });

    renderInitialRubric();

    // Hàm hiển thị Modal Feedback chi tiết của học sinh
    function viewFeedback(studentName, content, feedback, rubricDetail) {
        document.getElementById('modalStudentName').innerText = "Đánh giá bài nộp của: " + studentName;
        document.getElementById('modalStudentContent').innerText = content;
        document.getElementById('modalAiFeedback').innerText = feedback;

        const tableBody = document.getElementById('modalCriteriaTable');
        tableBody.innerHTML = "";

        try {
            if (rubricDetail && rubricDetail.trim() !== "") {
                const parsed = JSON.parse(rubricDetail);
                if (parsed.criteria_breakdown && parsed.criteria_breakdown.length > 0) {
                    parsed.criteria_breakdown.forEach(item => {
                        const tr = document.createElement('tr');
                        tr.innerHTML = `
                            <td class="fw-bold">${item.criterion}</td>
                            <td class="fw-bold text-success">${item.score}</td>
                            <td>${item.comments || "Không có nhận xét thêm"}</td>
                        `;
                        tableBody.appendChild(tr);
                    });
                } else {
                    tableBody.innerHTML = `<tr><td colspan="3" class="text-center text-muted">Không có chi tiết từng tiêu chí.</td></tr>`;
                }
            } else {
                tableBody.innerHTML = `<tr><td colspan="3" class="text-center text-muted">Chưa có thông tin rubric chi tiết từ AI.</td></tr>`;
            }
        } catch (e) {
            console.error("Lỗi parse rubricDetail:", e);
            tableBody.innerHTML = `<tr><td colspan="3" class="text-center text-danger">Lỗi phân tích cú pháp kết quả AI.</td></tr>`;
        }

        const myModal = new bootstrap.Modal(document.getElementById('feedbackModal'));
        myModal.show();
    }
</script>
</body>
</html>
