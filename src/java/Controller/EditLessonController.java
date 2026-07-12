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

@WebServlet(name = "EditLessonController", urlPatterns = {"/edit_lesson"})
public class EditLessonController extends HttpServlet {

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
            if(m != null) {
                request.setAttribute("lesson", l);
                request.setAttribute("module", m);
                request.setAttribute("courseId", m.getCourseId());
                request.getRequestDispatcher("/views/Lesson/edit_lesson.jsp").forward(request, response);
            } else {
                response.sendRedirect(request.getContextPath() + "/courses");
            }
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy bài học.");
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

        String idParam        = request.getParameter("id");
        String courseIdParam  = request.getParameter("courseId");
        String title          = request.getParameter("title");
        String lessonType     = request.getParameter("lessonType");
        String videoUrl       = request.getParameter("videoUrl");
        String contentMd      = request.getParameter("contentMd");
        String orderIndexParam = request.getParameter("orderIndex");

        int id;
        int courseId;
        int orderIndex;
        try {
            id         = Integer.parseInt(idParam.trim());
            courseId   = Integer.parseInt(courseIdParam.trim());
            orderIndex = Integer.parseInt(orderIndexParam.trim());
        } catch (NumberFormatException | NullPointerException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Dữ liệu không hợp lệ.");
            return;
        }

        LessonDAO lDao = new LessonDAO();
        Lesson l = lDao.getLessonById(id);
        if (l == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy bài học.");
            return;
        }

        l.setTitle(title);
        l.setLessonType(lessonType);
        l.setVideoUrl(videoUrl != null ? videoUrl : "");
        l.setContentMd(contentMd != null ? contentMd : "");
        l.setOrderIndex(orderIndex);

        lDao.updateLesson(l);

        response.sendRedirect(request.getContextPath() + "/course_detail?id=" + courseId);
    }
}
