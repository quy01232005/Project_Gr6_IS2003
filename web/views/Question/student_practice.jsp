<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Luyện tập trắc nghiệm - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: #f8fafc; min-height: 100vh; display: flex; flex-direction: column; }
        .en-navbar {
            background: #fff; border-bottom: 1px solid #e2e8f0;
            padding: 0 2rem; height: 64px;
            display: flex; align-items: center; justify-content: space-between;
            box-shadow: 0 1px 4px rgba(0,0,0,0.05);
        }
        .en-logo { font-size: 1.3rem; font-weight: 800; color: #4255ff; text-decoration: none; }
        .en-logo span { color: #1a202c; }
        
        .quiz-container { max-width: 800px; margin: 40px auto; padding: 0 16px; flex-grow: 1; }
        
        .quiz-card {
            background: #fff; border-radius: 20px; border: 1px solid #e2e8f0;
            box-shadow: 0 10px 30px rgba(0,0,0,0.03); padding: 32px;
            transition: all 0.3s ease; position: relative; overflow: hidden;
            margin-bottom: 24px;
        }
        
        .progress-container { margin-bottom: 30px; }
        .progress-bar-custom { height: 8px; background: #e2e8f0; border-radius: 10px; overflow: hidden; }
        .progress-fill { height: 100%; background: linear-gradient(90deg, #4255ff 0%, #6875f5 100%); width: 0%; transition: width 0.4s ease; }
        
        .q-header { display: flex; justify-content: space-between; align-items: center; margin-bottom: 16px; }
        .difficulty-badge { font-size: 0.75rem; font-weight: 700; padding: 4px 12px; border-radius: 20px; text-transform: uppercase; }
        .diff-easy { background: #e0f2fe; color: #0369a1; }
        .diff-medium { background: #fef3c7; color: #d97706; }
        .diff-hard { background: #fee2e2; color: #b91c1c; }
        
        .question-text { font-size: 1.25rem; font-weight: 700; color: #1e293b; margin-bottom: 24px; line-height: 1.6; }
        
        .option-item {
            border: 2px solid #e2e8f0; border-radius: 14px; padding: 16px 20px;
            margin-bottom: 12px; cursor: pointer; transition: all 0.2s ease;
            display: flex; align-items: center; gap: 12px; position: relative;
        }
        .option-item:hover { border-color: #cbd5e1; background: #f8fafc; }
        .option-item.selected { border-color: #4255ff; background: #eff2ff; }
        
        /* Correct / Incorrect states */
        .option-item.correct { border-color: #10b981 !important; background: #ecfdf5 !important; color: #065f46 !important; font-weight: 600; }
        .option-item.incorrect { border-color: #ef4444 !important; background: #fef2f2 !important; color: #991b1b !important; }
        
        .option-circle {
            width: 24px; height: 24px; border: 2px solid #cbd5e1; border-radius: 50%;
            display: flex; align-items: center; justify-content: center; font-size: 0.8rem; font-weight: 700;
            color: #64748b; background: #fff; flex-shrink: 0;
        }
        .option-item.selected .option-circle { border-color: #4255ff; background: #4255ff; color: #fff; }
        .option-item.correct .option-circle { border-color: #10b981; background: #10b981; color: #fff; }
        
        .quiz-actions { display: flex; justify-content: space-between; align-items: center; margin-top: 30px; }
        .btn-check-ans { background: #4255ff; color: #fff; font-weight: 600; padding: 12px 30px; border-radius: 12px; border: none; transition: all 0.2s; }
        .btn-check-ans:hover { background: #3344ee; }
        .btn-check-ans:disabled { background: #cbd5e1; cursor: not-allowed; }
        
        .btn-next { background: #1e293b; color: #fff; font-weight: 600; padding: 12px 30px; border-radius: 12px; border: none; display: none; transition: all 0.2s; }
        .btn-next:hover { background: #0f172a; }
        
        /* Result Screen */
        .result-screen { text-align: center; display: none; }
        .result-icon { font-size: 4.5rem; color: #4255ff; margin-bottom: 20px; animation: bounce 1s infinite alternate; }
        .result-score { font-size: 3rem; font-weight: 800; color: #1e293b; margin-bottom: 8px; }
        
        @keyframes bounce {
            from { transform: translateY(0); }
            to { transform: translateY(-10px); }
        }
        
        .empty-state { text-align: center; padding: 50px 20px; color: #64748b; }
        .empty-state i { font-size: 3rem; color: #cbd5e1; margin-bottom: 16px; }
    </style>
</head>
<body>
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/courses" class="en-logo">Edu<span>Nexus</span></a>
    <a href="${pageContext.request.contextPath}/course_detail?id=${course.id}" style="font-size:0.875rem; color:#4a5568; text-decoration:none; font-weight:500;">
        <i class="fas fa-arrow-left me-1"></i>Về chi tiết khóa học
    </a>
</header>

<div class="quiz-container">
    <c:choose>
        <c:when test="${empty questions}">
            <div class="quiz-card text-center">
                <div class="empty-state">
                    <i class="fas fa-clipboard-question"></i>
                    <h5 class="fw-bold">Chưa có câu hỏi trắc nghiệm</h5>
                    <p class="mb-0">Hệ thống chưa nạp câu hỏi trắc nghiệm nào cho khóa học này. Vui lòng quay lại sau!</p>
                </div>
            </div>
        </c:when>
        <c:otherwise>
            <!-- ================= CHẾ ĐỘ XEM TRƯỚC CHO SME/ADMIN ================= -->
            <c:if test="${user.role == 'SME' || user.role == 'ADMIN'}">
                <div class="mb-4 d-flex justify-content-between align-items-center">
                    <div>
                        <h4 class="fw-bold text-dark mb-1"><i class="fas fa-eye text-primary me-2"></i>Xem trước bộ câu hỏi</h4>
                        <p class="text-muted mb-0" style="font-size:0.9rem;">Dành cho Giảng viên kiểm tra lỗi nội dung và đáp án.</p>
                    </div>
                    <span class="badge bg-primary-subtle text-primary border border-primary px-3 py-2 fw-bold" style="border-radius:10px;">
                        TỔNG: ${questions.size()} CÂU HỎI
                    </span>
                </div>
                
                <c:forEach var="q" items="${questions}" varStatus="status">
                    <div class="quiz-card">
                        <div class="q-header">
                            <span class="fw-bold text-primary" style="font-size:1.05rem;">Câu hỏi ${status.index + 1}</span>
                            <span class="badge difficulty-badge 
                                <c:choose>
                                    <c:when test="${q.difficulty == 'EASY'}">diff-easy</c:when>
                                    <c:when test="${q.difficulty == 'MEDIUM'}">diff-medium</c:when>
                                    <c:otherwise>diff-hard</c:otherwise>
                                </c:choose>">
                                <c:out value="${q.difficulty}"/>
                            </span>
                        </div>
                        <div class="question-text mb-3">
                            <c:out value="${q.questionText}"/>
                        </div>
                        <div class="options-list">
                            <c:forEach var="o" items="${q.options}" varStatus="oStatus">
                                <div class="option-item ${o.isCorrect() ? 'correct' : ''}" style="cursor: default;">
                                    <div class="option-circle">${oStatus.index + 1}</div>
                                    <div class="option-content-text flex-grow-1">
                                        <c:out value="${o.optionText}"/>
                                    </div>
                                    <c:if test="${o.isCorrect()}">
                                        <span class="badge bg-success text-white px-2 py-1" style="font-size:0.7rem; border-radius:6px;">
                                            <i class="fas fa-check me-1"></i> Đáp án đúng
                                        </span>
                                    </c:if>
                                </div>
                            </c:forEach>
                        </div>
                    </div>
                </c:forEach>
            </c:if>

            <!-- ================= CHẾ ĐỘ THI/LUYỆN TẬP CHO STUDENT ================= -->
            <c:if test="${user.role == 'STUDENT'}">
                <!-- Màn chơi trắc nghiệm -->
                <div class="quiz-card" id="quizPlayground">
                    <div class="progress-container">
                        <div class="d-flex justify-content-between align-items-center mb-2" style="font-size: 0.85rem; color: #64748b; font-weight: 600;">
                            <span id="progressText">Câu 1 / ${questions.size()}</span>
                            <span id="scoreTracker">Đúng: 0</span>
                        </div>
                        <div class="progress-bar-custom">
                            <div class="progress-fill" id="progressBarFill"></div>
                        </div>
                    </div>

                    <!-- Thẻ chứa các câu hỏi ẩn sẵn -->
                    <div id="questionsWrapper">
                        <c:forEach var="q" items="${questions}" varStatus="status">
                            <div class="question-slide" id="qSlide-${status.index}" style="display: ${status.first ? 'block' : 'none'};" 
                                 data-difficulty="${q.difficulty}">
                                <div class="q-header">
                                    <span class="badge difficulty-badge 
                                        <c:choose>
                                            <c:when test="${q.difficulty == 'EASY'}">diff-easy</c:when>
                                            <c:when test="${q.difficulty == 'MEDIUM'}">diff-medium</c:when>
                                            <c:otherwise>diff-hard</c:otherwise>
                                        </c:choose>">
                                        <c:out value="${q.difficulty}"/>
                                    </span>
                                </div>
                                <div class="question-text">
                                    <c:out value="${q.questionText}"/>
                                </div>
                                <div class="options-list">
                                    <c:forEach var="o" items="${q.options}" varStatus="oStatus">
                                        <div class="option-item" data-correct="${o.isCorrect()}" onclick="selectOption(this, ${status.index})">
                                            <div class="option-circle">${oStatus.index + 1}</div>
                                            <div class="option-content-text"><c:out value="${o.optionText}"/></div>
                                        </div>
                                    </c:forEach>
                                </div>
                            </div>
                        </c:forEach>
                    </div>

                    <div class="quiz-actions">
                        <a href="${pageContext.request.contextPath}/course_detail?id=${course.id}" class="btn btn-secondary py-2.5 px-4" style="border-radius:12px; font-weight:600; text-decoration: none;">
                            Quay lại
                        </a>
                        <button class="btn-check-ans" id="btnCheck" onclick="checkAnswer()" disabled>
                            Kiểm tra đáp án
                        </button>
                        <button class="btn-next" id="btnNext" onclick="navigateQuestion(1)">
                            Tiếp theo <i class="fas fa-chevron-right ms-1"></i>
                        </button>
                    </div>
                </div>

                <!-- Màn hiển thị kết quả -->
                <div class="quiz-card result-screen" id="quizResult">
                    <div class="result-icon">
                        <i class="fas fa-trophy"></i>
                    </div>
                    <h3 class="fw-bold mb-1">Hoàn thành luyện tập!</h3>
                    <p class="text-muted mb-4">Bạn đã xuất sắc vượt qua các câu hỏi ôn tập của khóa học.</p>
                    <div class="result-score" id="finalScore">8/10</div>
                    <p class="fw-semibold mb-4" id="resultFeedback" style="font-size:1.1rem; color: #10b981;">Tuyệt vời! Bạn nắm kiến thức rất chắc chắn.</p>
                    <div class="d-flex justify-content-center gap-3">
                        <button class="btn btn-outline-primary py-2.5 px-4" onclick="location.reload()" style="border-radius:12px; font-weight:600;">
                            Làm lại từ đầu
                        </button>
                        <a href="${pageContext.request.contextPath}/course_detail?id=${course.id}" class="btn btn-primary py-2.5 px-4" style="background:#4255ff; border:none; border-radius:12px; font-weight:600;">
                            Quay lại khóa học
                        </a>
                    </div>
                </div>
            </c:if>
        </c:otherwise>
    </c:choose>
</div>

<script>
    let currentIdx = 0;
    const totalQuestions = ${empty questions ? 0 : questions.size()};
    let score = 0;
    let answeredState = Array(totalQuestions).fill(false); // Theo dõi câu hỏi đã kiểm tra đáp án chưa
    let userSelections = Array(totalQuestions).fill(null); // Lưu lựa chọn của người dùng cho mỗi câu hỏi

    function updateProgress() {
        if (totalQuestions === 0) return;
        const progressPercent = ((currentIdx + 1) / totalQuestions) * 100;
        const progressBar = document.getElementById('progressBarFill');
        if (progressBar) progressBar.style.width = progressPercent + '%';
        const progressText = document.getElementById('progressText');
        if (progressText) progressText.innerText = `Câu \${currentIdx + 1} / \${totalQuestions}`;
        const scoreTracker = document.getElementById('scoreTracker');
        if (scoreTracker) scoreTracker.innerText = `Đúng: \${score}`;

        // Quản lý nút quay lại đã được chuyển đổi thành link trực tiếp
    }

    function selectOption(element, qIndex) {
        if (answeredState[qIndex]) return; // Đã kiểm tra đáp án thì không cho chọn lại

        const slide = document.getElementById(`qSlide-\${qIndex}`);
        const options = slide.querySelectorAll('.option-item');
        
        options.forEach(opt => opt.classList.remove('selected'));
        element.classList.add('selected');
        
        userSelections[qIndex] = element;
        const btnCheck = document.getElementById('btnCheck');
        if (btnCheck) btnCheck.disabled = false;
    }

    function checkAnswer() {
        if (answeredState[currentIdx]) return;

        const selectedOpt = userSelections[currentIdx];
        if (!selectedOpt) return;

        const isCorrect = selectedOpt.getAttribute('data-correct') === 'true';
        answeredState[currentIdx] = true;

        const slide = document.getElementById(`qSlide-\${currentIdx}`);
        const options = slide.querySelectorAll('.option-item');

        if (isCorrect) {
            selectedOpt.classList.add('correct');
            score++;
        } else {
            selectedOpt.classList.add('incorrect');
            // Tìm và highlight đáp án đúng
            options.forEach(opt => {
                if (opt.getAttribute('data-correct') === 'true') {
                    opt.classList.add('correct');
                }
            });
        }

        const btnCheck = document.getElementById('btnCheck');
        if (btnCheck) btnCheck.style.display = 'none';
        const btnNext = document.getElementById('btnNext');
        if (btnNext) {
            btnNext.style.display = 'inline-block';
            if (currentIdx === totalQuestions - 1) {
                btnNext.innerHTML = 'Xem kết quả <i class="fas fa-trophy ms-1"></i>';
            }
        }

        updateProgress();
    }

    function navigateQuestion(direction) {
        // Ẩn câu hỏi hiện tại
        document.getElementById(`qSlide-\${currentIdx}`).style.display = 'none';
        
        currentIdx += direction;

        if (currentIdx >= totalQuestions) {
            // Hiển thị màn hình kết quả
            document.getElementById('quizPlayground').style.display = 'none';
            document.getElementById('quizResult').style.display = 'block';
            
            document.getElementById('finalScore').innerText = `\${score} / \${totalQuestions}`;
            const feedbackText = document.getElementById('resultFeedback');
            const ratio = score / totalQuestions;
            if (ratio >= 0.8) {
                feedbackText.innerText = "Tuyệt vời! Bạn nắm kiến thức rất chắc chắn.";
                feedbackText.style.color = "#10b981";
            } else if (ratio >= 0.5) {
                feedbackText.innerText = "Khá tốt! Bạn hãy ôn lại các câu trả lời sai nhé.";
                feedbackText.style.color = "#d97706";
            } else {
                feedbackText.innerText = "Hãy cố gắng luyện tập thêm để cải thiện kết quả!";
                feedbackText.style.color = "#ef4444";
            }
            return;
        }

        // Hiển thị câu hỏi mới
        document.getElementById(`qSlide-\${currentIdx}`).style.display = 'block';

        // Quản lý hiển thị nút hành động
        const btnCheck = document.getElementById('btnCheck');
        const btnNext = document.getElementById('btnNext');
        if (answeredState[currentIdx]) {
            if (btnCheck) btnCheck.style.display = 'none';
            if (btnNext) btnNext.style.display = 'inline-block';
        } else {
            if (btnCheck) {
                btnCheck.style.display = 'inline-block';
                btnCheck.disabled = (userSelections[currentIdx] === null);
            }
            if (btnNext) btnNext.style.display = 'none';
        }

        if (btnNext) {
            if (currentIdx === totalQuestions - 1 && answeredState[currentIdx]) {
                btnNext.innerHTML = 'Xem kết quả <i class="fas fa-trophy ms-1"></i>';
            } else {
                btnNext.innerHTML = 'Tiếp theo <i class="fas fa-chevron-right ms-1"></i>';
            }
        }

        updateProgress();
    }

    // Khởi chạy tiến độ ban đầu
    document.addEventListener("DOMContentLoaded", () => {
        updateProgress();
    });
</script>
</body>
</html>
