<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Đăng ký tài khoản - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        body {
            font-family: 'Inter', sans-serif;
            min-height: 100vh;
            background: linear-gradient(135deg, #4255ff 0%, #6875f5 50%, #a78bfa 100%);
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 16px;
        }
        .register-box {
            background: #fff;
            border-radius: 20px;
            box-shadow: 0 24px 60px rgba(0,0,0,0.15);
            width: 100%;
            max-width: 480px;
            padding: 40px;
        }
        .register-logo { font-size: 1.5rem; font-weight: 800; color: #4255ff; text-align: center; margin-bottom: 4px; }
        .register-title { font-size: 1.5rem; font-weight: 700; text-align: center; color: #1a202c; margin-bottom: 6px; }
        .register-sub { text-align: center; color: #718096; font-size: 0.9rem; margin-bottom: 28px; }
        .form-label { font-weight: 500; font-size: 0.875rem; color: #4a5568; margin-bottom: 5px; }
        .form-control {
            border-radius: 8px; border: 1px solid #e2e8f0;
            padding: 10px 14px; font-size: 0.95rem; transition: border-color 0.2s;
        }
        .form-control:focus { border-color: #4255ff; box-shadow: 0 0 0 3px rgba(66,85,255,0.12); }
        .btn-register {
            background: #4255ff; color: #fff; font-weight: 700; font-size: 1rem;
            padding: 12px; border-radius: 10px; border: none; width: 100%;
            transition: background 0.2s, transform 0.2s;
        }
        .btn-register:hover { background: #3344ee; transform: translateY(-1px); }
        .divider { text-align: center; color: #a0aec0; font-size: 0.85rem; margin: 20px 0; position: relative; }
        .divider::before, .divider::after {
            content: ''; position: absolute; top: 50%; width: 38%; height: 1px; background: #e2e8f0;
        }
        .divider::before { left: 0; }
        .divider::after { right: 0; }
        .login-link { text-align: center; margin-top: 20px; font-size: 0.9rem; color: #718096; }
        .login-link a { color: #4255ff; font-weight: 600; text-decoration: none; }
        .login-link a:hover { text-decoration: underline; }
        .required-star { color: #ef4444; }
    </style>
</head>
<body>

<div class="register-box">
    <div class="register-logo">EduNexus</div>
    <div class="register-title">Tạo tài khoản học viên</div>
    <div class="register-sub">Miễn phí — Học ngay hôm nay</div>

    <!-- Thông báo lỗi -->
    <c:if test="${not empty error}">
        <div class="alert alert-danger rounded-3 py-2" style="font-size:0.875rem;">
            <i class="fas fa-exclamation-circle me-2"></i><c:out value="${error}" />
        </div>
    </c:if>

    <form action="${pageContext.request.contextPath}/register" method="post" novalidate>

        <div class="mb-3">
            <label class="form-label">Họ và tên <span class="required-star">*</span></label>
            <input type="text" name="fullName" class="form-control"
                   placeholder="Nguyễn Văn A"
                   value="<c:out value='${prevFullName}'/>"
                   required autofocus>
        </div>

        <div class="mb-3">
            <label class="form-label">Địa chỉ Email <span class="required-star">*</span></label>
            <input type="email" name="email" class="form-control"
                   placeholder="email@example.com"
                   value="<c:out value='${prevEmail}'/>"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">Số điện thoại</label>
            <input type="tel" name="phone" class="form-control"
                   placeholder="0901 234 567"
                   value="<c:out value='${prevPhone}'/>">
        </div>

        <div class="mb-3">
            <label class="form-label">Mật khẩu <span class="required-star">*</span></label>
            <div style="position: relative;">
                <input type="password" name="password" id="pwd" class="form-control"
                       placeholder="Tối thiểu 6 ký tự" required style="padding-right: 42px;">
                <button type="button" onclick="togglePwd('pwd','eyePwd')"
                        style="position:absolute;right:12px;top:50%;transform:translateY(-50%);background:none;border:none;color:#a0aec0;cursor:pointer;">
                    <i class="fas fa-eye" id="eyePwd"></i>
                </button>
            </div>
        </div>

        <div class="mb-4">
            <label class="form-label">Xác nhận mật khẩu <span class="required-star">*</span></label>
            <div style="position: relative;">
                <input type="password" name="password2" id="pwd2" class="form-control"
                       placeholder="Nhập lại mật khẩu" required style="padding-right: 42px;">
                <button type="button" onclick="togglePwd('pwd2','eyePwd2')"
                        style="position:absolute;right:12px;top:50%;transform:translateY(-50%);background:none;border:none;color:#a0aec0;cursor:pointer;">
                    <i class="fas fa-eye" id="eyePwd2"></i>
                </button>
            </div>
        </div>

        <button type="submit" class="btn-register">
            <i class="fas fa-user-plus me-2"></i>Tạo tài khoản ngay
        </button>

    </form>

    <div class="divider">hoặc</div>

    <div class="login-link">
        Đã có tài khoản? <a href="${pageContext.request.contextPath}/login">Đăng nhập tại đây →</a>
    </div>

    <div class="login-link mt-2">
        <a href="${pageContext.request.contextPath}/home" style="color:#a0aec0; font-weight:400;">
            ← Quay lại trang giới thiệu
        </a>
    </div>
</div>

<script>
    function togglePwd(inputId, iconId) {
        const input = document.getElementById(inputId);
        const icon = document.getElementById(iconId);
        if (input.type === 'password') {
            input.type = 'text';
            icon.classList.replace('fa-eye', 'fa-eye-slash');
        } else {
            input.type = 'password';
            icon.classList.replace('fa-eye-slash', 'fa-eye');
        }
    }
</script>

</body>
</html>
