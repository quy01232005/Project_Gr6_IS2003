package Controller;

import Models.Course;
import Models.User;
import dal.CourseDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

/**
 * URL chung /courses — tất cả 3 role đều có thể truy cập.
 * Dữ liệu được lọc theo role:
 *   ADMIN   → tất cả khóa học
 *   SME     → chỉ khóa học do mình tạo
 *   STUDENT → chỉ khóa học đã PUBLISHED
 */
@WebServlet(name = "SharedCourseListController", urlPatterns = {"/courses"})
public class SharedCourseListController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        String role = user.getRole();

        CourseDAO dao = new CourseDAO();
        List<Course> courseList;

        switch (role) {
            case "ADMIN":
                courseList = dao.getAllCourses();
                break;
            case "SME":
                courseList = dao.getCoursesBySme(user.getId());
                break;
            case "STUDENT":
            default:
                courseList = dao.getAllPublishedCourses();
                break;
        }

        request.setAttribute("courseList", courseList);
        request.getRequestDispatcher("/views/common/course_list_shared.jsp").forward(request, response);
    }
}
