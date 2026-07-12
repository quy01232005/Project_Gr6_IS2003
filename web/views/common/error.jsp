<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Lỗi hệ thống - EduNexus</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body class="bg-light d-flex align-items-center justify-content-center" style="height: 100vh;">
    <div class="text-center">
        <h1 class="display-1 fw-bold text-danger">Lỗi</h1>
        <p class="fs-4">Đã xảy ra lỗi không mong muốn hoặc bạn không có quyền truy cập trang này.</p>
        <a href="${pageContext.request.contextPath}/login" class="btn btn-primary mt-3">Quay lại Đăng nhập</a>
    </div>
</body>
</html>
