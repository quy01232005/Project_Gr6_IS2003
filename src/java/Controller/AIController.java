package Controller;

import Models.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.io.PrintWriter;
import service.AIService;

@WebServlet(name = "AIController", urlPatterns = {"/ai_generate"})
public class AIController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set encoding để không bị lỗi font Tiếng Việt
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        // 1. Phân quyền: Kiểm tra session
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            response.getWriter().write("{\"error\": \"Bạn chưa đăng nhập!\"}");
            return;
        }

        User user = (User) session.getAttribute("user");
        // Theo chuẩn hệ thống chung, cho phép cả SME và ADMIN
        if (!"SME".equals(user.getRole()) && !"ADMIN".equals(user.getRole())) {
            response.setStatus(HttpServletResponse.SC_FORBIDDEN);
            response.getWriter().write("{\"error\": \"Bạn không có quyền sử dụng AI!\"}");
            return;
        }

        // 2. Lấy Topic
        String topic = request.getParameter("topic");
        if (topic == null || topic.trim().isEmpty()) {
            response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
            response.getWriter().write("{\"error\": \"Thiếu thông tin chủ đề bài học.\"}");
            return;
        }

        // 3. Gọi AIService và trả về JSON
        try {
            AIService aiService = new AIService();
            String lessonContent = aiService.generateLessonContent(topic);

            // Xử lý escape chuỗi an toàn trước khi đóng gói thành JSON thủ công
            String safeContent = lessonContent.replace("\\", "\\\\")
                                              .replace("\"", "\\\"")
                                              .replace("\n", "\\n")
                                              .replace("\r", "");

            String jsonResponse = "{\"content\": \"" + safeContent + "\"}";
            response.getWriter().write(jsonResponse);
            
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
            
            // Xử lý an toàn nếu e.getMessage() bị null
            String errorMsg = (e.getMessage() != null) ? e.getMessage() : "Lỗi hệ thống không xác định";
            String safeError = errorMsg.replace("\"", "\\\"").replace("\n", " ").replace("\r", "");
            
            try {
                response.getWriter().write("{\"error\": \"Lỗi AI: " + safeError + "\"}");
            } catch (IOException ioEx) {
                ioEx.printStackTrace();
            }
        }
    }
}
