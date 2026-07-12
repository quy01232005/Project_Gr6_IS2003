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

@WebServlet(name = "EditCourseController", urlPatterns = {"/edit_course"})
public class EditCourseController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        if (!"SME".equals(user.getRole()) && !"ADMIN".equals(user.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập.");
            return;
        }

        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            if ("ADMIN".equals(user.getRole())) {
                response.sendRedirect(request.getContextPath() + "/admin/admin_dashboard");
            } else {
                response.sendRedirect(request.getContextPath() + "/courses");
            }
            return;
        }

        int courseId;
        try {
            courseId = Integer.parseInt(idParam.trim());
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID khóa học không hợp lệ.");
            return;
        }

        CourseDAO dao = new CourseDAO();
        Course course = dao.getCourseById(courseId);

        if (course != null) {
            // Kiểm tra xem SME này có phải là người tạo ra khóa học không
            if ("SME".equals(user.getRole()) && course.getCreatedBy() != user.getId()) {
                response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền sửa khóa học của người khác.");
                return;
            }
            
            request.setAttribute("course", course);
            request.getRequestDispatcher("/views/common/edit_course.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy khóa học.");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        if (!"SME".equals(user.getRole()) && !"ADMIN".equals(user.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền truy cập.");
            return;
        }

        String idParam = request.getParameter("id");
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        String status = request.getParameter("status");

        int courseId;
        try {
            courseId = Integer.parseInt(idParam.trim());
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID khóa học không hợp lệ.");
            return;
        }

        CourseDAO dao = new CourseDAO();
        Course existingCourse = dao.getCourseById(courseId);
        
        if (existingCourse == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy khóa học.");
            return;
        }
        
        if ("SME".equals(user.getRole()) && existingCourse.getCreatedBy() != user.getId()) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền sửa khóa học của người khác.");
            return;
        }

        existingCourse.setTitle(title);
        existingCourse.setDescription(description);
        existingCourse.setCategory(category);
        existingCourse.setStatus(status);

        dao.updateCourse(existingCourse);

        // Redirect đúng trang theo role sau khi lưu
        if ("ADMIN".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/admin/admin_dashboard");
        } else {
            response.sendRedirect(request.getContextPath() + "/course_detail?id=" + courseId);
        }
    }
}
