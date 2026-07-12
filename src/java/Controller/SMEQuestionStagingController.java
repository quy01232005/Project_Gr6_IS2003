package Controller;

import Models.User;
import Models.Question;
import Models.QuestionOption;
import dal.QuestionDAO;
import dal.CourseDAO;
import service.AIService;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet(name = "SMEQuestionStagingController", urlPatterns = {"/sme/question_ai_staging"})
public class SMEQuestionStagingController extends HttpServlet {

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

        QuestionDAO questionDAO = new QuestionDAO();
        CourseDAO courseDAO = new CourseDAO();

        request.setAttribute("stagingQuestions", questionDAO.getQuestionsBySource("AI"));
        request.setAttribute("courses", courseDAO.getAllPublishedCourses());
        request.getRequestDispatcher("/views/Question/question_ai_staging.jsp").forward(request, response);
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
        String courseIdParam = request.getParameter("courseId");
        QuestionDAO questionDAO = new QuestionDAO();

        if ("generate".equals(action)) {
            String topic = request.getParameter("topic");
            String targetCourseIdParam = request.getParameter("courseIdSelect");

            if (topic != null && !topic.isEmpty() && targetCourseIdParam != null && !targetCourseIdParam.isEmpty()) {
                try {
                    int courseId = Integer.parseInt(targetCourseIdParam);
                    AIService aiService = new AIService();
                    String rawJson = aiService.generateQuestions(topic);
                    
                    List<Question> questions = parseQuestionsJson(rawJson, courseId, user.getId());
                    for (Question q : questions) {
                        questionDAO.insertQuestion(q);
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                    response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "Lỗi gọi AI: " + e.getMessage());
                    return;
                }
            }
        } else if ("approve".equals(action)) {
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.isEmpty()) {
                try {
                    int id = Integer.parseInt(idParam);
                    questionDAO.approveQuestion(id);
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
        } else if ("delete".equals(action)) {
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.isEmpty()) {
                try {
                    int id = Integer.parseInt(idParam);
                    questionDAO.deleteQuestion(id);
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
        }

        response.sendRedirect(request.getContextPath() + "/sme/question_ai_staging" + (courseIdParam != null && !courseIdParam.isEmpty() ? "?courseId=" + courseIdParam : ""));
    }

    private List<Question> parseQuestionsJson(String json, int courseId, int userId) {
        List<Question> list = new ArrayList<>();
        try {
            int index = 0;
            while (true) {
                int qTextStart = json.indexOf("\"questionText\":", index);
                if (qTextStart == -1) break;
                qTextStart = json.indexOf("\"", qTextStart + 15) + 1;
                int qTextEnd = json.indexOf("\"", qTextStart);
                String qText = json.substring(qTextStart, qTextEnd);

                int diffStart = json.indexOf("\"difficulty\":", qTextEnd);
                diffStart = json.indexOf("\"", diffStart + 13) + 1;
                int diffEnd = json.indexOf("\"", diffStart);
                String difficulty = json.substring(diffStart, diffEnd);

                Question q = new Question();
                q.setCourseId(courseId);
                q.setCreatedBy(userId);
                q.setQuestionText(qText);
                q.setQuestionType("MULTIPLE_CHOICE");
                q.setDifficulty(difficulty);
                q.setSource("AI");

                List<QuestionOption> options = new ArrayList<>();
                int optionsStart = json.indexOf("\"options\":", diffEnd);
                int optionsEnd = json.indexOf("]", optionsStart);
                
                int optIndex = optionsStart;
                int orderIndex = 1;
                while (true) {
                    int optTextStart = json.indexOf("\"text\":", optIndex);
                    if (optTextStart == -1 || optTextStart > optionsEnd) break;
                    optTextStart = json.indexOf("\"", optTextStart + 7) + 1;
                    int optTextEnd = json.indexOf("\"", optTextStart);
                    String optText = json.substring(optTextStart, optTextEnd);

                    int isCorrStart = json.indexOf("\"isCorrect\":", optTextEnd);
                    int isCorrEnd = isCorrStart + 12;
                    String sub = json.substring(isCorrStart, isCorrStart + 25);
                    boolean isCorrect = sub.contains("true");

                    QuestionOption o = new QuestionOption();
                    o.setOptionText(optText);
                    o.setCorrect(isCorrect);
                    o.setOrderIndex(orderIndex++);
                    options.add(o);

                    optIndex = isCorrEnd;
                }
                q.setOptions(options);
                list.add(q);

                index = optionsEnd;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
