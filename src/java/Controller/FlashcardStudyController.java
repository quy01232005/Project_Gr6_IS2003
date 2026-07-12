package Controller;

import Models.Flashcard;
import Models.User;
import dal.FlashcardDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "FlashcardStudyController", urlPatterns = {"/flashcard_study"})
public class FlashcardStudyController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String setIdParam = request.getParameter("setId");
        String from = request.getParameter("from");
        String courseIdParam = request.getParameter("courseId");

        if (setIdParam == null || setIdParam.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Thiếu ID bộ thẻ");
            return;
        }

        try {
            int setId = Integer.parseInt(setIdParam);
            FlashcardDAO fDao = new FlashcardDAO();
            List<Flashcard> cards = fDao.getCardsBySetId(setId);

            request.setAttribute("cards", cards);
            request.setAttribute("setId", setId);
            request.setAttribute("from", from);
            request.setAttribute("courseId", courseIdParam);
            request.getRequestDispatcher("/views/FlashCard/flashcard_study.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID bộ thẻ không hợp lệ");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        // API nhận AJAX lưu kết quả học tập
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.setStatus(HttpServletResponse.SC_UNAUTHORIZED);
            return;
        }
        
        User user = (User) session.getAttribute("user");
        int studentId = user.getId();

        try {
            int setId = Integer.parseInt(request.getParameter("setId"));
            int cardId = Integer.parseInt(request.getParameter("cardId"));
            String result = request.getParameter("result"); // CORRECT, INCORRECT

            if (result == null || (!result.equals("CORRECT") && !result.equals("INCORRECT") && !result.equals("SKIPPED"))) {
                response.setStatus(HttpServletResponse.SC_BAD_REQUEST);
                return;
            }

            FlashcardDAO fDao = new FlashcardDAO();
            fDao.savePracticeResult(studentId, setId, cardId, result);
            
            response.setStatus(HttpServletResponse.SC_OK);
            response.getWriter().write("{\"status\":\"success\"}");
        } catch (Exception e) {
            e.printStackTrace();
            response.setStatus(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}
