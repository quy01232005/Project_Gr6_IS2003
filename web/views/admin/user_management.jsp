<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="vi">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Quản lý Người dùng - EduNexus</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <style>
        * { box-sizing: border-box; }
        body { font-family: 'Inter', sans-serif; background: #f7f8fc; }
        .en-navbar {
            background: #1a202c;
            padding: 0 2rem; height: 64px;
            display: flex; align-items: center; justify-content: space-between;
            position: sticky; top: 0; z-index: 1000;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }
        .en-logo { font-size: 1.3rem; font-weight: 800; color: #4255ff; text-decoration: none; letter-spacing: -0.5px; }
        .en-logo span { color: #fff; }
        .nav-link-pill {
            font-size: 0.85rem; font-weight: 500; padding: 7px 16px;
            border-radius: 8px; text-decoration: none; transition: all 0.2s;
            color: rgba(255,255,255,0.75);
        }
        .nav-link-pill:hover { background: rgba(255,255,255,0.1); color: #fff; }
        .nav-link-pill.active { background: #4255ff; color: #fff; }
        .nav-link-danger { background: rgba(239,68,68,0.15); color: #fca5a5; }
        .nav-link-danger:hover { background: rgba(239,68,68,0.3); color: #fff; }

        .page-header {
            background: linear-gradient(135deg, #1a202c 0%, #2d3748 100%);
            color: #fff; padding: 36px 0;
        }
        .page-header h2 { font-size: 1.6rem; font-weight: 800; margin: 0 0 4px; }
        .page-header p { opacity: 0.6; margin: 0; font-size: 0.9rem; }

        .data-card { background: #fff; border-radius: 14px; border: 1px solid #e2e8f0; box-shadow: 0 2px 8px rgba(0,0,0,0.04); overflow: hidden; }
        .data-card-header {
            padding: 18px 24px; border-bottom: 1px solid #f0f2f5;
            display: flex; justify-content: space-between; align-items: center;
        }
        .data-card-header h5 { font-size: 1rem; font-weight: 700; color: #1a202c; margin: 0; }
        table { font-size: 0.875rem; }
        thead th { background: #f8fafc !important; color: #4a5568 !important; font-weight: 600; font-size: 0.78rem; text-transform: uppercase; letter-spacing: 0.05em; border-bottom: 2px solid #e2e8f0 !important; }
        tbody tr:hover { background: #f8fafc; }
        td { vertical-align: middle !important; color: #2d3748; border-color: #f0f2f5 !important; }

        /* Role badges */
        .role-admin  { background:#f1f5f9; color:#1a202c; font-weight:700; padding:4px 12px; border-radius:20px; font-size:0.75rem; }
        .role-sme    { background:#e0e7ff; color:#3730a3; font-weight:700; padding:4px 12px; border-radius:20px; font-size:0.75rem; }
        .role-student{ background:#dcfce7; color:#166534; font-weight:700; padding:4px 12px; border-radius:20px; font-size:0.75rem; }
        .status-active   { background:#dcfce7; color:#16a34a; font-weight:600; padding:4px 12px; border-radius:20px; font-size:0.75rem; }
        .status-inactive { background:#fee2e2; color:#dc2626; font-weight:600; padding:4px 12px; border-radius:20px; font-size:0.75rem; }

        .search-box {
            display: flex; align-items: center; gap: 10px;
        }
        .search-box input {
            border: 1.5px solid #e2e8f0; border-radius: 8px;
            padding: 7px 14px; font-size: 0.875rem; font-family: 'Inter', sans-serif;
            outline: none;
        }
        .search-box input:focus { border-color: #4255ff; }
    </style>
</head>
<body>

<!-- NAVBAR -->
<header class="en-navbar">
    <a href="${pageContext.request.contextPath}/admin/admin_dashboard" class="en-logo">Edu<span>Nexus</span></a>
    <nav style="display:flex; align-items:center; gap:6px;">
        <a href="${pageContext.request.contextPath}/admin/admin_dashboard" class="nav-link-pill">
            <i class="fas fa-tachometer-alt me-1"></i>Dashboard
        </a>
        <a href="${pageContext.request.contextPath}/courses" class="nav-link-pill">
            <i class="fas fa-book me-1"></i>Khóa học
        </a>
        <a href="${pageContext.request.contextPath}/admin/user_management" class="nav-link-pill active">
            <i class="fas fa-users me-1"></i>Người dùng
        </a>
        <a href="${pageContext.request.contextPath}/logout" class="nav-link-pill nav-link-danger">
            <i class="fas fa-sign-out-alt me-1"></i>Đăng xuất
        </a>
    </nav>
</header>

<!-- PAGE HEADER -->
<div class="page-header">
    <div class="container">
        <h2><i class="fas fa-users me-2"></i>Quản lý Người dùng</h2>
        <p>Xem và quản lý toàn bộ tài khoản trong hệ thống</p>
    </div>
</div>

<div class="container" style="padding: 32px 15px 60px;">
    <div class="data-card">
        <div class="data-card-header">
            <h5><i class="fas fa-users me-2 text-primary"></i>Danh sách người dùng
                <span style="font-size:0.8rem; background:#eff2ff; color:#4255ff; padding:3px 10px; border-radius:20px; font-weight:600; margin-left:8px;">
                    ${userList.size()} tài khoản
                </span>
            </h5>
            <div class="search-box">
                <input type="text" id="searchInput" placeholder="🔍 Tìm theo tên hoặc email..." onkeyup="filterTable()">
            </div>
        </div>

        <c:choose>
            <c:when test="${empty userList}">
                <div class="text-center py-5" style="color:#a0aec0;">
                    <i class="fas fa-user-slash fa-2x mb-3 d-block opacity-50"></i>
                    Chưa có người dùng nào.
                </div>
            </c:when>
            <c:otherwise>
                <div class="table-responsive">
                    <table class="table table-hover mb-0" id="userTable">
                        <thead>
                            <tr>
                                <th style="width:55px; padding-left:24px;">ID</th>
                                <th>Họ và tên</th>
                                <th>Email</th>
                                <th style="width:110px;">Vai trò</th>
                                <th style="width:120px;">Trạng thái</th>
                            </tr>
                        </thead>
                        <tbody>
                            <c:forEach var="u" items="${userList}">
                                <tr>
                                    <td style="padding-left:24px; color:#a0aec0; font-weight:600;">#${u.id}</td>
                                    <td>
                                        <div style="display:flex; align-items:center; gap:10px;">
                                            <div style="width:34px; height:34px; border-radius:50%; background:linear-gradient(135deg,#4255ff,#6875f5); color:#fff; font-weight:700; font-size:0.85rem; display:flex; align-items:center; justify-content:center; flex-shrink:0;">
                                                ${u.fullName.substring(0,1).toUpperCase()}
                                            </div>
                                            <span style="font-weight:600; color:#1a202c;"><c:out value="${u.fullName}"/></span>
                                        </div>
                                    </td>
                                    <td style="color:#718096;"><c:out value="${u.email}"/></td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.role == 'ADMIN'}"><span class="role-admin"><i class="fas fa-shield-alt me-1"></i>ADMIN</span></c:when>
                                            <c:when test="${u.role == 'SME'}"><span class="role-sme"><i class="fas fa-chalkboard-teacher me-1"></i>SME</span></c:when>
                                            <c:otherwise><span class="role-student"><i class="fas fa-user-graduate me-1"></i>Student</span></c:otherwise>
                                        </c:choose>
                                    </td>
                                    <td>
                                        <c:choose>
                                            <c:when test="${u.status == 'ACTIVE'}">
                                                <span class="status-active"><i class="fas fa-circle me-1" style="font-size:0.55rem;"></i>Hoạt động</span>
                                            </c:when>
                                            <c:otherwise>
                                                <span class="status-inactive"><i class="fas fa-circle me-1" style="font-size:0.55rem;"></i><c:out value="${u.status}"/></span>
                                            </c:otherwise>
                                        </c:choose>
                                    </td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<script>
    function filterTable() {
        const q = document.getElementById('searchInput').value.toLowerCase();
        document.querySelectorAll('#userTable tbody tr').forEach(row => {
            const text = row.textContent.toLowerCase();
            row.style.display = text.includes(q) ? '' : 'none';
        });
    }
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
