<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tạo bài tập mới - EduNexus</title>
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
        .form-wrap{max-width:800px;margin:40px auto;padding:0 16px 60px;}
        .breadcrumb{font-size:.85rem;margin-bottom:24px;}
        .breadcrumb-item a{color:#4255ff;text-decoration:none;}
        .form-card{background:#fff;border-radius:16px;border:1px solid #e2e8f0;box-shadow:0 4px 20px rgba(0,0,0,.06);overflow:hidden;}
        .form-card-header{background:linear-gradient(135deg,#4255ff,#6b21a8);padding:24px 28px;color:#fff;}
        .form-card-header h4{font-size:1.2rem;font-weight:800;margin:0;display:flex;align-items:center;gap:10px;}
        .form-card-header p{margin:6px 0 0;opacity:.85;font-size:.875rem;}
        .form-card-body{padding:28px;}
        .form-label{font-weight:600;font-size:.875rem;color:#374151;margin-bottom:5px;}
        .form-control,.form-select{border:1.5px solid #e2e8f0;border-radius:9px;padding:10px 14px;font-size:.95rem;font-family:'Inter',sans-serif;}
        .form-control:focus,.form-select:focus{border-color:#4255ff;box-shadow:0 0 0 3px rgba(66,85,255,.12);outline:none;}
        .btn-submit{background:#4255ff;color:#fff;font-weight:700;font-size:.95rem;padding:12px 28px;border-radius:10px;border:none;cursor:pointer;transition:background .2s;}
        .btn-submit:hover{background:#3142e0;}
        .btn-cancel{background:#f1f5f9;color:#64748b;font-weight:600;font-size:.95rem;padding:12px 24px;border-radius:10px;border:none;text-decoration:none;transition:background .2s;}
        .btn-cancel:hover{background:#e2e8f0;color:#374151;}
        .divider{height:1px;background:#f0f2f5;margin:24px 0;}

        /* Rubric builder style */
        .rubric-table th{font-weight:600;font-size:.85rem;color:#475569;}
        .rubric-row input{border:1px solid #cbd5e1;border-radius:6px;padding:6px 10px;font-size:.875rem;}
        .btn-add-criterion{border:1.5px dashed #4255ff;color:#4255ff;background:none;width:100%;padding:10px;border-radius:8px;font-weight:600;font-size:.875rem;transition:all .2s;}
        .btn-add-criterion:hover{background:rgba(66,85,255,.05);}
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/courses" class="en-logo">Edu<span>Nexus</span></a>
    <a href="${pageContext.request.contextPath}/sme/assignment_list?moduleId=${module.id}" style="font-size:.875rem;color:#718096;text-decoration:none;font-weight:500;">
        <i class="fas fa-arrow-left me-1"></i>Hủy và quay lại
    </a>
</header>

<div class="form-wrap">
    <nav aria-label="breadcrumb">
        <ol class="breadcrumb">
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/courses">Khóa học</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/course_detail?id=${module.courseId}">Chi tiết</a></li>
            <li class="breadcrumb-item"><a href="${pageContext.request.contextPath}/sme/assignment_list?moduleId=${module.id}">Bài tập</a></li>
            <li class="breadcrumb-item active text-muted">Tạo mới</li>
        </ol>
    </nav>

    <div class="form-card">
        <div class="form-card-header">
            <h4><i class="fas fa-plus"></i>Tạo bài tập mới</h4>
            <p>Thuộc chương: <c:out value="${module.title}" /></p>
        </div>
        <div class="form-card-body">
            <c:if test="${not empty error}">
                <div class="alert alert-danger" role="alert">
                    <c:out value="${error}" />
                </div>
            </c:if>
            <form action="${pageContext.request.contextPath}/sme/assignment_new" method="post" id="assignmentForm">
                <input type="hidden" name="moduleId" value="${module.id}">
                <input type="hidden" name="rubric" id="rubricHiddenInput">

                <div class="mb-3">
                    <label for="title" class="form-label">Tiêu đề bài tập <span class="text-danger">*</span></label>
                    <input type="text" id="title" name="title" class="form-control" placeholder="Ví dụ: Bài luận phân tích cấu trúc giải thuật" required>
                </div>

                <div class="mb-3">
                    <label for="description" class="form-label">Yêu cầu & Đề bài (Markdown)</label>
                    <textarea id="description" name="description" class="form-control" rows="6" placeholder="Nhập đề bài chi tiết..."></textarea>
                </div>

                <div class="row mb-3">
                    <div class="col-md-6">
                        <label for="maxScore" class="form-label">Thang điểm tối đa</label>
                        <input type="number" step="0.5" id="maxScore" name="maxScore" class="form-control" value="10">
                    </div>
                    <div class="col-md-6">
                        <label for="dueDate" class="form-label">Hạn nộp bài</label>
                        <input type="datetime-local" id="dueDate" name="dueDate" class="form-control">
                    </div>
                </div>

                <div class="mb-3">
                    <div class="form-check form-switch">
                        <input class="form-check-input" type="checkbox" role="switch" id="isPublished" name="isPublished" checked>
                        <label class="form-check-label fw-semibold text-muted" for="isPublished">Phát hành ngay lập tức</label>
                    </div>
                </div>

                <div class="divider"></div>

                <div class="mb-4">
                    <h5 class="fw-bold mb-3" style="font-size:1rem;color:#1e293b;"><i class="fas fa-list-check me-2 text-primary"></i>Thiết lập tiêu chí đánh giá (Rubric)</h5>
                    <p class="text-muted" style="font-size:.8rem;margin-top:-8px;">Nhập các tiêu chí để AI dựa vào chấm điểm và nhận xét chi tiết bài làm.</p>
                    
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
                                <tr class="rubric-row">
                                    <td><input type="text" class="form-control r-name" placeholder="Ví dụ: Sự chính xác" value="Độ chính xác" required></td>
                                    <td><input type="number" step="0.5" class="form-control r-score" placeholder="5.0" value="5.0" required></td>
                                    <td><input type="text" class="form-control r-desc" placeholder="Nội dung giải quyết đúng yêu cầu đề" value="Giải đúng kết quả yêu cầu đề" required></td>
                                    <td class="text-center"><button type="button" class="btn btn-sm btn-link text-danger" onclick="deleteRow(this)"><i class="fas fa-trash-alt"></i></button></td>
                                </tr>
                                <tr class="rubric-row">
                                    <td><input type="text" class="form-control r-name" placeholder="Ví dụ: Trình bày" value="Bố cục & Trình bày" required></td>
                                    <td><input type="number" step="0.5" class="form-control r-score" placeholder="5.0" value="5.0" required></td>
                                    <td><input type="text" class="form-control r-desc" placeholder="Mạch lạc, có cấu trúc tốt" value="Các bước giải mạch lạc, dễ đọc" required></td>
                                    <td class="text-center"><button type="button" class="btn btn-sm btn-link text-danger" onclick="deleteRow(this)"><i class="fas fa-trash-alt"></i></button></td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                    <button type="button" class="btn-add-criterion" onclick="addCriterionRow()"><i class="fas fa-plus me-1"></i>Thêm tiêu chí</button>
                </div>

                <div class="divider"></div>
                <div class="d-flex gap-3">
                    <button type="submit" class="btn-submit"><i class="fas fa-check me-1"></i>Tạo bài tập</button>
                    <a href="${pageContext.request.contextPath}/sme/assignment_list?moduleId=${module.id}" class="btn-cancel">Hủy bỏ</a>
                </div>
            </form>
        </div>
    </div>
</div>

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
<script src="https://unpkg.com/easymde/dist/easymde.min.js"></script>
<script>
    const easyMDE = new EasyMDE({
        element: document.getElementById('description'),
        spellChecker: false,
        placeholder: "Mô tả nội dung bài tập, câu hỏi, hoặc đề bài tự luận..."
    });

    function addCriterionRow() {
        const tr = document.createElement('tr');
        tr.className = 'rubric-row';
        tr.innerHTML = `
            <td><input type="text" class="form-control r-name" placeholder="Tên tiêu chí" required></td>
            <td><input type="number" step="0.5" class="form-control r-score" placeholder="0.0" required></td>
            <td><input type="text" class="form-control r-desc" placeholder="Mô tả tiêu chí chấm" required></td>
            <td class="text-center"><button type="button" class="btn btn-sm btn-link text-danger" onclick="deleteRow(this)"><i class="fas fa-trash-alt"></i></button></td>
        `;
        document.getElementById('rubricContainer').appendChild(tr);
    }

    function deleteRow(btn) {
        const row = btn.closest('tr');
        row.remove();
    }

    document.getElementById('assignmentForm').addEventListener('submit', function (e) {
        // Thu thập thông tin Rubric đóng gói thành JSON trước khi submit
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
</script>
</body>
</html>
