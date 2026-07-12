package Controller;

import dal.UserDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "RegisterController", urlPatterns = {"/register"})
public class RegisterController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/common/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName  = request.getParameter("fullName")  != null ? request.getParameter("fullName").trim()  : "";
        String email     = request.getParameter("email")     != null ? request.getParameter("email").trim()     : "";
        String phone     = request.getParameter("phone")     != null ? request.getParameter("phone").trim()     : "";
        String password  = request.getParameter("password")  != null ? request.getParameter("password")         : "";
        String password2 = request.getParameter("password2") != null ? request.getParameter("password2")        : "";

        // Validation cơ bản
        if (fullName.isEmpty() || email.isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "Vui lòng điền đầy đủ thông tin bắt buộc.");
            request.getRequestDispatcher("/views/common/register.jsp").forward(request, response);
            return;
        }

        if (!password.equals(password2)) {
            request.setAttribute("error", "Mật khẩu xác nhận không khớp. Vui lòng kiểm tra lại.");
            request.setAttribute("prevFullName", fullName);
            request.setAttribute("prevEmail", email);
            request.setAttribute("prevPhone", phone);
            request.getRequestDispatcher("/views/common/register.jsp").forward(request, response);
            return;
        }

        if (password.length() < 6) {
            request.setAttribute("error", "Mật khẩu phải có ít nhất 6 ký tự.");
            request.setAttribute("prevFullName", fullName);
            request.setAttribute("prevEmail", email);
            request.setAttribute("prevPhone", phone);
            request.getRequestDispatcher("/views/common/register.jsp").forward(request, response);
            return;
        }

        UserDAO dao = new UserDAO();

        // Kiểm tra email đã tồn tại
        if (dao.isEmailExist(email)) {
            request.setAttribute("error", "Email này đã được đăng ký. Vui lòng dùng email khác hoặc đăng nhập.");
            request.setAttribute("prevFullName", fullName);
            request.setAttribute("prevPhone", phone);
            request.getRequestDispatcher("/views/common/register.jsp").forward(request, response);
            return;
        }

        // Tạo tài khoản
        boolean success = dao.register(email, password, fullName, phone);
        if (success) {
            // Đăng ký thành công → chuyển đến trang đăng nhập kèm thông báo
            response.sendRedirect(request.getContextPath() + "/login?registered=1");
        } else {
            request.setAttribute("error", "Đã xảy ra lỗi khi tạo tài khoản. Vui lòng thử lại.");
            request.getRequestDispatcher("/views/common/register.jsp").forward(request, response);
        }
    }
}
