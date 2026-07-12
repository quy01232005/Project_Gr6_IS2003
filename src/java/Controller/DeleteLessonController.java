package Controller;

import Models.Lesson;
import Models.Module;
import Models.User;
import dal.LessonDAO;
import dal.ModuleDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "DeleteLessonController", urlPatterns = {"/delete_lesson"})
public class DeleteLessonController extends HttpServlet {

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
            response.sendRedirect(request.getContextPath() + "/courses");
            return;
        }

        int id;
        try {
            id = Integer.parseInt(idParam.trim());
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID bài học không hợp lệ.");
            return;
        }

        LessonDAO lDao = new LessonDAO();
        Lesson l = lDao.getLessonById(id);

        if (l != null) {
            ModuleDAO mDao = new ModuleDAO();
            Module m = mDao.getModuleById(l.getModuleId());
            int courseId = (m != null) ? m.getCourseId() : -1;
            
            lDao.deleteLesson(id);
            
            if (courseId != -1) {
                response.sendRedirect(request.getContextPath() + "/course_detail?id=" + courseId);
            } else {
                response.sendRedirect(request.getContextPath() + "/courses");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/courses");
        }
    }
}
