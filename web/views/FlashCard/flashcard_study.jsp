<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ôn tập Flashcard - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: #f7f8fc; min-height: 100vh; }
        .en-navbar {
            background: #fff; border-bottom: 1px solid #e2e8f0;
            padding: 0 2rem; height: 64px;
            display: flex; align-items: center; justify-content: space-between;
            position: sticky; top: 0; z-index: 1000;
            box-shadow: 0 1px 4px rgba(0,0,0,0.06);
        }
        .en-logo { font-size: 1.3rem; font-weight: 800; color: #4255ff; text-decoration: none; }
        .en-logo span { color: #1a202c; }

        .study-wrap { max-width: 720px; margin: 36px auto 60px; padding: 0 16px; }

        /* Progress */
        .en-progress { height: 8px; background: #e2e8f0; border-radius: 4px; overflow: hidden; margin-bottom: 24px; }
        .en-progress-fill { height: 100%; background: linear-gradient(90deg, #4255ff, #6875f5); border-radius: 4px; transition: width 0.4s ease; }

        /* Flip Card */
        .scene { height: 380px; perspective: 1000px; }
        .card-flip {
            width: 100%; height: 100%; position: relative; cursor: pointer;
            transition: transform 0.55s cubic-bezier(0.4, 0.2, 0.2, 1);
            transform-style: preserve-3d;
        }
        .card-flip.is-flipped { transform: rotateY(180deg); }
        .card-face {
            position: absolute; width: 100%; height: 100%;
            backface-visibility: hidden; border-radius: 20px;
            display: flex; flex-direction: column; align-items: center; justify-content: center;
            padding: 36px; text-align: center;
        }
        .card-face-front {
            background: #fff; border: 2px solid #e2e8f0;
            box-shadow: 0 8px 30px rgba(0,0,0,0.08);
        }
        .card-face-front .flip-hint {
            position: absolute; bottom: 20px;
            font-size: 0.78rem; color: #a0aec0; font-weight: 500;
        }
        .card-face-back {
            transform: rotateY(180deg);
            background: linear-gradient(135deg, #eff2ff, #e0e7ff);
            border: 2px solid #c7d2fe;
            box-shadow: 0 8px 30px rgba(66,85,255,0.12);
        }
        .card-label { font-size: 0.75rem; font-weight: 700; letter-spacing: 0.08em; text-transform: uppercase; margin-bottom: 12px; }
        .card-label-front { color: #a0aec0; }
        .card-label-back { color: #6875f5; }
        .card-text { font-size: 1.4rem; font-weight: 600; color: #1a202c; line-height: 1.6; }
        .card-text-back { color: #3730a3; }

        /* Action buttons */
        .action-btns { display: none; }
        .btn-incorrect {
            background: #fff1f2; color: #e11d48; border: 2px solid #fecdd3;
            font-weight: 700; font-size: 0.95rem; padding: 14px;
            border-radius: 12px; cursor: pointer; transition: all 0.2s; flex: 1;
        }
        .btn-incorrect:hover { background: #ffe4e6; border-color: #fda4af; transform: translateY(-2px); }
        .btn-correct {
            background: #f0fdf4; color: #16a34a; border: 2px solid #bbf7d0;
            font-weight: 700; font-size: 0.95rem; padding: 14px;
            border-radius: 12px; cursor: pointer; transition: all 0.2s; flex: 1;
        }
        .btn-correct:hover { background: #dcfce7; border-color: #86efac; transform: translateY(-2px); }

        /* Completion */
        .completion { text-align: center; display: none; padding: 60px 20px; }
        .completion .trophy { font-size: 5rem; margin-bottom: 16px; }
        .completion h2 { font-size: 1.8rem; font-weight: 800; color: #1a202c; margin-bottom: 8px; }
        .completion p { color: #718096; margin-bottom: 28px; }
        .btn-done {
            background: #4255ff; color: #fff; font-weight: 700; font-size: 1rem;
            padding: 14px 40px; border-radius: 12px; border: none; text-decoration: none;
            display: inline-block;
        }
    </style>
</head>
<body>

<!-- Dữ liệu thẻ ẩn để JS đọc an toàn -->
<div id="fc-data" style="display:none;">
    <c:forEach var="card" items="${cards}">
        <div class="fc-item" data-id="${card.id}">
            <div class="fc-front"><c:out value="${card.frontText}"/></div>
            <div class="fc-back"><c:out value="${card.backText}"/></div>
        </div>
    </c:forEach>
</div>

<header class="en-navbar">
    <c:choose>
        <c:when test="${from == 'dashboard'}">
            <a href="${pageContext.request.contextPath}/flashcard_dashboard" class="en-logo">Edu<span>Nexus</span></a>
        </c:when>
        <c:otherwise>
            <a href="${pageContext.request.contextPath}/flashcard_list?moduleId=${param.moduleId}" class="en-logo">Edu<span>Nexus</span></a>
        </c:otherwise>
    </c:choose>
    <span id="card-counter" style="font-size:0.9rem; font-weight:700; color:#4255ff; background:#eff2ff; padding:4px 14px; border-radius:20px;">0 / 0</span>
</header>

<div class="study-wrap">
    <!-- Progress bar -->
    <div class="en-progress"><div class="en-progress-fill" id="progress-fill" style="width:0%"></div></div>

    <!-- Flashcard -->
    <div id="study-area">
        <div class="scene">
            <div class="card-flip" id="fc-card" onclick="flipCard()">
                <div class="card-face card-face-front">
                    <div class="card-label card-label-front">Câu hỏi</div>
                    <div class="card-text" id="fc-front-text">...</div>
                    <div class="flip-hint"><i class="fas fa-hand-pointer me-1"></i>Bấm để lật</div>
                </div>
                <div class="card-face card-face-back">
                    <div class="card-label card-label-back">Đáp án</div>
                    <div class="card-text card-text-back" id="fc-back-text">...</div>
                </div>
            </div>
        </div>

        <div class="action-btns d-flex gap-3 mt-4" id="action-btns">
            <button class="btn-incorrect" onclick="submitResult('INCORRECT')">
                <i class="fas fa-times me-2"></i>Chưa nhớ
            </button>
            <button class="btn-correct" onclick="submitResult('CORRECT')">
                <i class="fas fa-check me-2"></i>Nhớ rồi!
            </button>
        </div>
    </div>

    <!-- Hoàn thành -->
    <div class="completion" id="completion">
        <div class="trophy">🏆</div>
        <h2>Tuyệt vời!</h2>
        <p>Bạn đã hoàn thành toàn bộ bộ thẻ. Kết quả đã được lưu để tối ưu lần ôn tiếp theo.</p>
        <c:choose>
            <c:when test="${from == 'dashboard'}">
                <a href="${pageContext.request.contextPath}/flashcard_dashboard" class="btn-done">Quay lại</a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/flashcard_list?moduleId=${param.moduleId}" class="btn-done">Quay lại</a>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script>
    const setId = "${setId}";
    const ctx = "${pageContext.request.contextPath}";
    let cards = [];
    let idx = 0;

    document.querySelectorAll('.fc-item').forEach(el => {
        cards.push({
            id: el.dataset.id,
            front: el.querySelector('.fc-front').innerHTML,
            back: el.querySelector('.fc-back').innerHTML
        });
    });

    function showCard(i) {
        if (i >= cards.length) {
            document.getElementById('study-area').style.display = 'none';
            document.getElementById('completion').style.display = 'block';
            return;
        }
        const card = document.getElementById('fc-card');
        card.classList.remove('is-flipped');
        document.getElementById('action-btns').style.display = 'none';
        document.getElementById('fc-front-text').innerHTML = cards[i].front;
        document.getElementById('fc-back-text').innerHTML = cards[i].back;
        document.getElementById('card-counter').textContent = (i + 1) + ' / ' + cards.length;
        const pct = (i / cards.length * 100).toFixed(0);
        document.getElementById('progress-fill').style.width = pct + '%';
    }

    function flipCard() {
        const card = document.getElementById('fc-card');
        if (!card.classList.contains('is-flipped')) {
            card.classList.add('is-flipped');
            document.getElementById('action-btns').style.display = 'flex';
        }
    }

    function submitResult(result) {
        document.querySelectorAll('#action-btns button').forEach(b => b.disabled = true);
        fetch(ctx + '/flashcard_study', {
            method: 'POST',
            headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
            body: 'setId=' + setId + '&cardId=' + cards[idx].id + '&result=' + result
        }).finally(() => {
            idx++;
            showCard(idx);
            document.querySelectorAll('#action-btns button').forEach(b => b.disabled = false);
        });
    }

    if (cards.length === 0) {
        document.getElementById('study-area').innerHTML = '<div class="alert alert-warning text-center rounded-4 py-4">Bộ thẻ này chưa có thẻ nào!</div>';
    } else {
        showCard(0);
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
