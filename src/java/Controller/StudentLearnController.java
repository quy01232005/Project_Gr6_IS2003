package Controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "StudentLearnController", urlPatterns = {"/student/learn"})
public class StudentLearnController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Hiện tại DB chưa có bảng enrollments (đăng ký khóa học)
        // Nên tôi tạm thời chuyển hướng học viên sang trang tất cả khóa học
        // Khi nào có DB enrollments thì sẽ gọi DAO ở đây
        response.sendRedirect(request.getContextPath() + "/courses");
    }
}
