package Controller;

import Models.User;
import dal.LessonDAO;
import dal.CourseDAO;
import service.AIService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet(name = "SMELessonExtractController", urlPatterns = {"/sme/lesson_extract"})
public class SMELessonExtractController extends HttpServlet {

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

        // Tải danh sách bài học để người dùng chọn bài học mục tiêu
        dal.LessonDAO lessonDAO = new dal.LessonDAO();
        List<Map<String, Object>> lessonsList = lessonDAO.getLessonsListForExtraction();

        request.setAttribute("lessonsList", lessonsList);
        request.getRequestDispatcher("/views/Lesson/lesson_extract.jsp").forward(request, response);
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

        String ytUrl = request.getParameter("ytUrl");
        String lessonIdParam = request.getParameter("lessonId");
        String courseIdParam = request.getParameter("courseId");

        if (ytUrl == null || ytUrl.isEmpty() || lessonIdParam == null || lessonIdParam.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Thiếu thông tin yêu cầu.");
            return;
        }

        try {
            int lessonId = Integer.parseInt(lessonIdParam);
            
            // Gọi AIService để sinh tóm tắt / nội dung dựa trên video URL
            AIService aiService = new AIService();
            String topic = "Video Youtube (" + ytUrl + ") về bài học " + lessonId + ". Hãy viết nội dung bài giảng chi tiết, có cấu trúc đầy đủ bao gồm Lý thuyết, Ví dụ minh họa và Kết luận.";
            String aiSummary = aiService.generateLessonContent(topic);

            // Lưu vào lesson_ai_staging
            Models.LessonStaging ls = new Models.LessonStaging();
            ls.setLessonId(lessonId);
            ls.setSourceUrl(ytUrl);
            ls.setRawTranscript("Youtube Transcript for: " + ytUrl);
            ls.setAiSummary(aiSummary);
            ls.setStatus("PENDING");

            LessonDAO lessonDAO = new LessonDAO();
            lessonDAO.insertStagingLesson(ls);

            response.sendRedirect(request.getContextPath() + "/sme/lesson_ai_staging" + (courseIdParam != null && !courseIdParam.isEmpty() ? "?courseId=" + courseIdParam : ""));
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi khi gọi AI: " + e.getMessage());
        }
    }
}
