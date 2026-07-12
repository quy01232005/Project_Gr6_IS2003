package Controller;

import Models.User;
import dal.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "LoginController", urlPatterns = {"/login"})
public class LoginController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/common/login.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email    = request.getParameter("email");
        String password = request.getParameter("password");

        UserDAO dao = new UserDAO();
        User u = dao.login(email, password);

        if (u != null) {
            if ("ACTIVE".equals(u.getStatus())) {
                request.getSession().setAttribute("user", u);

                switch (u.getRole()) {
                    case "ADMIN":
                        response.sendRedirect(request.getContextPath() + "/admin/admin_dashboard");
                        break;
                    case "SME":
                        response.sendRedirect(request.getContextPath() + "/courses");
                        break;
                    case "STUDENT":
                    default:
                        response.sendRedirect(request.getContextPath() + "/student/student_dashboard");
                        break;
                }
            } else {
                // Tài khoản tồn tại nhưng không ACTIVE (bị khóa, chờ duyệt...)
                request.setAttribute("error", "Tài khoản của bạn đã bị vô hiệu hóa. Vui lòng liên hệ quản trị viên.");
                request.getRequestDispatcher("/views/common/login.jsp").forward(request, response);
            }
        } else {
            request.setAttribute("error", "Sai email hoặc mật khẩu!");
            request.getRequestDispatcher("/views/common/login.jsp").forward(request, response);
        }
    }
}
