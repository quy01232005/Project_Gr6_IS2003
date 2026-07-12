package Controller;

import Models.Assignment;
import Models.Course;
import Models.Lesson;
import Models.Module;
import Models.User;
import dal.AssignmentDAO;
import dal.CourseDAO;
import dal.LessonDAO;
import dal.ModuleDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/**
 * URL chung /course/detail — không có prefix role.
 * AuthFilter đã cấu hình cho /course/* bypass kiểm tra prefix.
 * Logic hiển thị nút hành động nằm trong JSP theo user.role.
 */
@WebServlet(name = "SharedCourseDetailController", urlPatterns = {"/course_detail"})
public class SharedCourseDetailController extends HttpServlet {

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

        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/courses");
            return;
        }

        int courseId;
        try {
            courseId = Integer.parseInt(idParam.trim());
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID không hợp lệ.");
            return;
        }

        CourseDAO dao = new CourseDAO();
        Course course = dao.getCourseById(courseId);

        if (course == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy khóa học.");
            return;
        }

        // STUDENT chỉ được xem khóa đã PUBLISHED
        if ("STUDENT".equals(role) && !"PUBLISHED".equals(course.getStatus())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Khóa học này chưa được công bố.");
            return;
        }

        // Nạp modules, lessons và assignments
        ModuleDAO mDao = new ModuleDAO();
        LessonDAO lDao = new LessonDAO();
        AssignmentDAO aDao = new AssignmentDAO();
        List<Module> mList = mDao.getModulesByCourse(courseId);
        Map<Integer, List<Lesson>> lessonMap = new HashMap<>();
        Map<Integer, List<Assignment>> assignmentMap = new HashMap<>();
        for (Module m : mList) {
            lessonMap.put(m.getId(), lDao.getLessonsByModule(m.getId()));
            assignmentMap.put(m.getId(), aDao.getAssignmentsByModuleId(m.getId()));
        }

        request.setAttribute("course", course);
        request.setAttribute("mList", mList);
        request.setAttribute("lessonMap", lessonMap);
        request.setAttribute("assignmentMap", assignmentMap);
        request.getRequestDispatcher("/views/common/course_detail_shared.jsp").forward(request, response);
    }
}
