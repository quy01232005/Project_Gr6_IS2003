package Controller;

import Models.Assignment;
import Models.AssignmentSubmission;
import Models.User;
import dal.AssignmentDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Timestamp;
import service.AIService;

@WebServlet(name = "StudentAssignmentSubmitController", urlPatterns = {"/student/assignment_submit"})
public class StudentAssignmentSubmitController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        String assignmentIdStr = request.getParameter("assignmentId");

        if (assignmentIdStr == null) {
            response.sendRedirect(request.getContextPath() + "/courses");
            return;
        }

        try {
            int assignmentId = Integer.parseInt(assignmentIdStr);
            AssignmentDAO assignmentDAO = new AssignmentDAO();
            Assignment assignment = assignmentDAO.getAssignmentById(assignmentId);

            if (assignment == null) {
                response.sendRedirect(request.getContextPath() + "/courses");
                return;
            }

            AssignmentSubmission submission = assignmentDAO.getSubmission(assignmentId, user.getId());

            request.setAttribute("assignment", assignment);
            request.setAttribute("submission", submission);
            request.getRequestDispatcher("/views/Assignment/assignment_submit.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/courses");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        String assignmentIdStr = request.getParameter("assignmentId");
        String content = request.getParameter("content");
        String fileUrl = request.getParameter("fileUrl");

        if (assignmentIdStr == null || content == null || content.trim().isEmpty()) {
            request.setAttribute("error", "Nội dung bài nộp không được để trống!");
            doGet(request, response);
            return;
        }

        try {
            int assignmentId = Integer.parseInt(assignmentIdStr);
            AssignmentDAO assignmentDAO = new AssignmentDAO();
            Assignment assignment = assignmentDAO.getAssignmentById(assignmentId);

            if (assignment == null) {
                response.sendRedirect(request.getContextPath() + "/courses");
                return;
            }

            AssignmentSubmission existingSub = assignmentDAO.getSubmission(assignmentId, user.getId());
            boolean isNew = false;
            if (existingSub == null) {
                existingSub = new AssignmentSubmission();
                existingSub.setAssignmentId(assignmentId);
                existingSub.setStudentId(user.getId());
                isNew = true;
            }

            existingSub.setContent(content);
            existingSub.setFileUrl(fileUrl);
            existingSub.setSubmittedAt(new Timestamp(System.currentTimeMillis()));
            existingSub.setScore(0.0);
            existingSub.setFeedback("Bài đang được hệ thống chấm tự động...");
            existingSub.setRubricDetail("");
            existingSub.setGradedAt(null);
            existingSub.setStatus("PENDING");

            boolean dbSuccess;
            if (isNew) {
                dbSuccess = assignmentDAO.insertSubmission(existingSub);
            } else {
                dbSuccess = assignmentDAO.updateSubmission(existingSub);
            }

            if (dbSuccess) {
                // Lấy lại đối tượng vừa cập nhật để có đầy đủ id cho background thread
                final AssignmentSubmission finalSub = assignmentDAO.getSubmission(assignmentId, user.getId());
                
                // Kích hoạt tiến trình chấm điểm bằng AI bất đồng bộ (Asynchronous Background Thread)
                new Thread(() -> {
                    try {
                        AIService aiService = new AIService();
                        String rawResult = aiService.gradeSubmission(
                            assignment.getTitle(),
                            assignment.getDescription(),
                            assignment.getRubric(),
                            content,
                            assignment.getMaxScore()
                        );

                        // Trích xuất "score" và "overall_feedback" bằng chuỗi thủ công để đảm bảo tương thích
                        double score = 0.0;
                        String scoreKey = "\"score\":";
                        int scoreIdx = rawResult.indexOf(scoreKey);
                        if (scoreIdx != -1) {
                            int start = scoreIdx + scoreKey.length();
                            int end = rawResult.indexOf(",", start);
                            if (end == -1) end = rawResult.indexOf("}", start);
                            String scoreValStr = rawResult.substring(start, end).replace("\"", "").trim();
                            score = Double.parseDouble(scoreValStr);
                        }

                        String feedbackKey = "\"overall_feedback\":";
                        int fbIdx = rawResult.indexOf(feedbackKey);
                        String feedback = "Hoàn thành chấm điểm từ AI.";
                        if (fbIdx != -1) {
                            int start = rawResult.indexOf("\"", fbIdx + feedbackKey.length());
                            int end = rawResult.indexOf("\"", start + 1);
                            if (start != -1 && end != -1) {
                                feedback = rawResult.substring(start + 1, end);
                            }
                        }

                        finalSub.setScore(score);
                        finalSub.setFeedback(feedback);
                        finalSub.setRubricDetail(rawResult);
                        finalSub.setGradedAt(new Timestamp(System.currentTimeMillis()));
                        finalSub.setStatus("GRADED");

                        AssignmentDAO backgroundDAO = new AssignmentDAO();
                        backgroundDAO.updateSubmission(finalSub);

                    } catch (Exception e) {
                        e.printStackTrace();
                        try {
                            finalSub.setFeedback("Lỗi chấm điểm tự động từ AI: " + e.getMessage());
                            finalSub.setStatus("GRADED");
                            AssignmentDAO backgroundDAO = new AssignmentDAO();
                            backgroundDAO.updateSubmission(finalSub);
                        } catch (Exception ex) {
                            ex.printStackTrace();
                        }
                    }
                }).start();

                response.sendRedirect(request.getContextPath() + "/student/assignment_submit?assignmentId=" + assignmentId);
            } else {
                request.setAttribute("error", "Lỗi cơ sở dữ liệu khi lưu bài làm.");
                doGet(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Đã xảy ra lỗi: " + e.getMessage());
            doGet(request, response);
        }
    }
}
