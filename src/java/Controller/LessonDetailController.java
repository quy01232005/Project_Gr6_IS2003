package Controller;

import Models.Lesson;
import Models.Module;
import dal.LessonDAO;
import dal.ModuleDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "LessonDetailController", urlPatterns = {"/lesson_detail"})
public class LessonDetailController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String idParam = request.getParameter("id");
        if (idParam == null || idParam.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Thiếu ID bài học");
            return;
        }

        try {
            int id = Integer.parseInt(idParam);
            LessonDAO lDao = new LessonDAO();
            Lesson lesson = lDao.getLessonById(id);
            
            if (lesson == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy bài học");
                return;
            }
            
            ModuleDAO mDao = new ModuleDAO();
            Module module = mDao.getModuleById(lesson.getModuleId());

            request.setAttribute("lesson", lesson);
            request.setAttribute("module", module);
            request.getRequestDispatcher("/views/Lesson/lesson_detail.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID bài học không hợp lệ");
        }
    }
}
