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

@WebServlet(name = "AddLessonController", urlPatterns = {"/add_lesson"})
public class AddLessonController extends HttpServlet {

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

        String moduleIdParam = request.getParameter("moduleId");
        int moduleId;
        try {
            moduleId = Integer.parseInt(moduleIdParam.trim());
        } catch (NumberFormatException | NullPointerException e) {
            response.sendRedirect(request.getContextPath() + "/courses");
            return;
        }

        ModuleDAO mDao = new ModuleDAO();
        Module m = mDao.getModuleById(moduleId);
        if(m != null) {
            request.setAttribute("module", m);
            request.setAttribute("courseId", m.getCourseId());
            request.getRequestDispatcher("/views/Lesson/add_lesson.jsp").forward(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/courses");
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

        String courseIdParam  = request.getParameter("courseId");
        String moduleIdParam  = request.getParameter("moduleId");
        String title          = request.getParameter("title");
        String lessonType     = request.getParameter("lessonType");
        String videoUrl       = request.getParameter("videoUrl");
        String contentMd      = request.getParameter("contentMd");
        String orderIndexParam = request.getParameter("orderIndex");

        int courseId;
        int moduleId;
        int orderIndex;
        try {
            courseId   = Integer.parseInt(courseIdParam.trim());
            moduleId   = Integer.parseInt(moduleIdParam.trim());
            orderIndex = Integer.parseInt(orderIndexParam.trim());
        } catch (NumberFormatException | NullPointerException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Dữ liệu không hợp lệ.");
            return;
        }

        Lesson l = new Lesson();
        l.setModuleId(moduleId);
        l.setTitle(title);
        l.setLessonType(lessonType);
        l.setVideoUrl(videoUrl != null ? videoUrl : "");
        l.setContentMd(contentMd != null ? contentMd : "");
        l.setOrderIndex(orderIndex);

        LessonDAO lDao = new LessonDAO();
        lDao.addLesson(l);

        response.sendRedirect(request.getContextPath() + "/course_detail?id=" + courseId);
    }
}
