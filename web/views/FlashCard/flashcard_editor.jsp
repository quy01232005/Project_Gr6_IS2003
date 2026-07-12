<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Flashcard - EduNexus</title>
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
        .editor-card { background: #fff; border-radius: 16px; border: 1px solid #e2e8f0; padding: 24px; box-shadow: 0 4px 12px rgba(0,0,0,0.04); }
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/courses" class="en-logo">Edu<span>Nexus</span></a>
    <c:choose>
        <c:when test="${from == 'list'}">
            <a href="${pageContext.request.contextPath}/flashcard_list?moduleId=${set.moduleId}" style="font-size: .875rem; color:#718096; text-decoration:none; font-weight:500;">
                <i class="fas fa-arrow-left me-1"></i>Quay lại
            </a>
        </c:when>
        <c:otherwise>
            <a href="${pageContext.request.contextPath}/sme/flashcard_editor" style="font-size: .875rem; color:#718096; text-decoration:none; font-weight:500;">
                <i class="fas fa-arrow-left me-1"></i>Quay lại
            </a>
        </c:otherwise>
    </c:choose>
</header>

<div class="main-container">
    <div class="page-header d-flex justify-content-between align-items-center mb-4">
        <div>
            <h1 class="fw-extrabold text-dark" style="font-size: 1.75rem; font-weight: 800;">
                <i class="fas fa-edit text-primary me-2"></i>Flashcard Editor
            </h1>
            <p class="text-muted mb-0">Tạo mới, sửa đổi hoặc xóa các thẻ ôn tập kiến thức nhanh.</p>
        </div>
        <a href="${pageContext.request.contextPath}/sme/flashcard_ai_staging?setId=${set.id}&amp;from=editor" class="btn btn-warning fw-bold">
            <i class="fas fa-robot me-1"></i>Tự động tạo bằng AI
        </a>
    </div>

    <div class="editor-card">
        <form action="${pageContext.request.contextPath}/sme/flashcard_editor?from=${from}" method="POST" id="editorForm">
            <input type="hidden" name="action" value="save">
            <input type="hidden" name="setId" value="${set.id}">

            <h5 class="fw-bold mb-4">Các thuật ngữ và định nghĩa</h5>
            <div class="mb-3">
                <label class="form-label fw-semibold">Tên bộ Flashcards</label>
                <input type="text" name="setTitle" class="form-control" value="${set.title}" required>
            </div>
            <div class="mb-3">
                <label class="form-label fw-semibold">Mô tả bộ Flashcards</label>
                <textarea name="setDescription" class="form-control" rows="2">${set.description}</textarea>
            </div>
            
            <hr class="my-4">

            <div id="flashcard-list">
                <c:forEach var="card" items="${cards}">
                    <div class="row g-3 mb-3 align-items-end card-row">
                        <input type="hidden" name="cardIds" value="${card.id}">
                        <div class="col-md-5">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Thuật ngữ (Mặt trước)</label>
                            <input type="text" name="frontTexts" class="form-control" value="${card.frontText}" required>
                        </div>
                        <div class="col-md-6">
                            <label class="form-label text-muted" style="font-size: 0.8rem;">Định nghĩa (Mặt sau)</label>
                            <input type="text" name="backTexts" class="form-control" value="${card.backText}" required>
                        </div>
                        <div class="col-md-1">
                            <button type="button" class="btn btn-outline-danger w-100" onclick="deleteCard(${card.id}, this)"><i class="fas fa-trash"></i></button>
                        </div>
                    </div>
                </c:forEach>
            </div>

            <button type="button" class="btn btn-outline-primary mt-3" onclick="addNewCardRow()">
                <i class="fas fa-plus me-1"></i>Thêm thẻ mới
            </button>
            <button type="submit" class="btn btn-primary mt-3 ms-2">
                <i class="fas fa-save me-1"></i>Lưu bộ Flashcards
            </button>
        </form>
    </div>

    <!-- Hidden form for card deletion -->
    <form id="deleteForm" action="${pageContext.request.contextPath}/sme/flashcard_editor?from=${from}" method="POST" style="display:none;">
        <input type="hidden" name="action" value="deleteCard">
        <input type="hidden" name="setId" value="${set.id}">
        <input type="hidden" name="cardId" id="deleteCardId">
    </form>

    <script>
        function addNewCardRow() {
            var container = document.getElementById('flashcard-list');
            var row = document.createElement('div');
            row.className = 'row g-3 mb-3 align-items-end card-row';
            row.innerHTML = `
                <input type="hidden" name="cardIds" value="0">
                <div class="col-md-5">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Thuật ngữ (Mặt trước)</label>
                    <input type="text" name="frontTexts" class="form-control" placeholder="Nhập thuật ngữ" required>
                </div>
                <div class="col-md-6">
                    <label class="form-label text-muted" style="font-size: 0.8rem;">Định nghĩa (Mặt sau)</label>
                    <input type="text" name="backTexts" class="form-control" placeholder="Nhập định nghĩa" required>
                </div>
                <div class="col-md-1">
                    <button type="button" class="btn btn-outline-danger w-100" onclick="this.closest('.card-row').remove()"><i class="fas fa-trash"></i></button>
                </div>
            `;
            container.appendChild(row);
        }

        function deleteCard(cardId, button) {
            if (confirm('Bạn có chắc chắn muốn xóa thẻ ghi nhớ này?')) {
                if (cardId === 0 || !cardId) {
                    button.closest('.card-row').remove();
                } else {
                    document.getElementById('deleteCardId').value = cardId;
                    document.getElementById('deleteForm').submit();
                }
            }
        }
    </script>
</div>
</body>
</html>
