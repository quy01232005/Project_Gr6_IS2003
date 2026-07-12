package Controller;

import Models.User;
import Models.FlashcardStaging;
import Models.FlashcardSet;
import dal.FlashcardDAO;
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

@WebServlet(name = "SMEFlashcardStagingController", urlPatterns = {"/sme/flashcard_ai_staging"})
public class SMEFlashcardStagingController extends HttpServlet {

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

        FlashcardDAO flashcardDAO = new FlashcardDAO();
        
        String from = request.getParameter("from");
        String setIdParam = request.getParameter("setId");
        String courseIdParam = request.getParameter("courseId");
        
        String backUrl = request.getContextPath() + "/courses";
        if ("editor".equals(from)) {
            backUrl = request.getContextPath() + "/sme/flashcard_editor" + (setIdParam != null ? "?setId=" + setIdParam : "");
        } else if ("list".equals(from) && setIdParam != null && !setIdParam.isEmpty()) {
            try {
                int setId = Integer.parseInt(setIdParam);
                FlashcardSet set = flashcardDAO.getSetById(setId);
                if (set != null) {
                    backUrl = request.getContextPath() + "/flashcard_list?moduleId=" + set.getModuleId();
                }
            } catch (Exception e) {}
        } else if (courseIdParam != null && !courseIdParam.isEmpty()) {
            backUrl = request.getContextPath() + "/course_detail?id=" + courseIdParam;
        } else if (setIdParam != null && !setIdParam.isEmpty()) {
            try {
                int setId = Integer.parseInt(setIdParam);
                FlashcardSet set = flashcardDAO.getSetById(setId);
                if (set != null) {
                    backUrl = request.getContextPath() + "/flashcard_list?moduleId=" + set.getModuleId();
                }
            } catch (Exception e) {}
        }
        
        request.setAttribute("backUrl", backUrl);
        request.setAttribute("stagingCards", flashcardDAO.getPendingStagingCards());
        request.setAttribute("sets", flashcardDAO.getAllSetsWithContext());
        request.getRequestDispatcher("/views/FlashCard/flashcard_ai_staging.jsp").forward(request, response);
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
        FlashcardDAO flashcardDAO = new FlashcardDAO();

        if ("generate".equals(action)) {
            String topic = request.getParameter("topic");
            String setIdParam = request.getParameter("setId");

            if (topic != null && !topic.isEmpty() && setIdParam != null && !setIdParam.isEmpty()) {
                try {
                    int setId = Integer.parseInt(setIdParam);
                    AIService aiService = new AIService();
                    String rawJson = aiService.generateFlashcards(topic);

                    List<FlashcardStaging> cards = parseFlashcardsJson(rawJson, setId);
                    for (FlashcardStaging sc : cards) {
                        flashcardDAO.insertStagingCard(sc);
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
                    flashcardDAO.approveStagingCard(id);
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
        } else if ("delete".equals(action)) {
            String idParam = request.getParameter("id");
            if (idParam != null && !idParam.isEmpty()) {
                try {
                    int id = Integer.parseInt(idParam);
                    flashcardDAO.deleteStagingCard(id);
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
        }

        String from = request.getParameter("from");
        String setIdParam = request.getParameter("setId");
        String courseIdParam = request.getParameter("courseId");
        
        StringBuilder redirectUrl = new StringBuilder(request.getContextPath() + "/sme/flashcard_ai_staging");
        boolean hasParam = false;
        if (from != null && !from.isEmpty()) {
            redirectUrl.append("?from=").append(from);
            hasParam = true;
        }
        if (setIdParam != null && !setIdParam.isEmpty()) {
            redirectUrl.append(hasParam ? "&" : "?").append("setId=").append(setIdParam);
            hasParam = true;
        }
        if (courseIdParam != null && !courseIdParam.isEmpty()) {
            redirectUrl.append(hasParam ? "&" : "?").append("courseId=").append(courseIdParam);
        }
        
        response.sendRedirect(redirectUrl.toString());
    }

    private List<FlashcardStaging> parseFlashcardsJson(String json, int setId) {
        List<FlashcardStaging> list = new ArrayList<>();
        try {
            int index = 0;
            while (true) {
                int termStart = json.indexOf("\"term\":", index);
                if (termStart == -1) break;
                termStart = json.indexOf("\"", termStart + 7) + 1;
                int termEnd = json.indexOf("\"", termStart);
                String term = json.substring(termStart, termEnd);

                int defStart = json.indexOf("\"definition\":", termEnd);
                defStart = json.indexOf("\"", defStart + 13) + 1;
                int defEnd = json.indexOf("\"", defStart);
                String definition = json.substring(defStart, defEnd);

                FlashcardStaging s = new FlashcardStaging();
                s.setSetId(setId);
                s.setFrontText(term);
                s.setBackText(definition);
                s.setStatus("PENDING");
                list.add(s);

                index = defEnd;
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        return list;
    }
}
