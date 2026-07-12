package Controller;

import Models.Course;
import dal.CourseDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

/**
 * Trang Landing Page công khai — KHÔNG cần đăng nhập.
 * Hiển thị toàn bộ khóa học PUBLISHED để khách hàng xem.
 * URL gốc: / hoặc /home
 */
@WebServlet(name = "HomeController", urlPatterns = {"/home"})
public class HomeController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        CourseDAO dao = new CourseDAO();
        List<Course> courses = dao.getAllPublishedCourses();
        request.setAttribute("courses", courses);
        request.getRequestDispatcher("/views/common/home.jsp").forward(request, response);
    }
}
