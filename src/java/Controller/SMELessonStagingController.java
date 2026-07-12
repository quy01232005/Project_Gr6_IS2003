package Controller;

import Models.User;
import dal.LessonDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "SMELessonStagingController", urlPatterns = {"/sme/lesson_ai_staging"})
public class SMELessonStagingController extends HttpServlet {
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

        String courseIdParam = request.getParameter("courseId");
        if (courseIdParam != null && !courseIdParam.isEmpty()) {
            request.setAttribute("courseId", courseIdParam);
        }

        LessonDAO lessonDAO = new LessonDAO();
        request.setAttribute("stagingList", lessonDAO.getPendingStagingLessons());
        request.getRequestDispatcher("/views/Lesson/lesson_ai_staging.jsp").forward(request, response);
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

        String action = request.getParameter("action");
        String idParam = request.getParameter("id");
        String courseIdParam = request.getParameter("courseId");

        if (idParam != null && !idParam.isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);
                LessonDAO lessonDAO = new LessonDAO();
                if ("approve".equals(action)) {
                    lessonDAO.approveStagingLesson(id, user.getId());
                } else if ("delete".equals(action)) {
                    lessonDAO.deleteStagingLesson(id);
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect(request.getContextPath() + "/sme/lesson_ai_staging" + (courseIdParam != null && !courseIdParam.isEmpty() ? "?courseId=" + courseIdParam : ""));
    }
}
