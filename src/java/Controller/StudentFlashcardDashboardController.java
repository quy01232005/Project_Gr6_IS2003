package Controller;

import Models.FlashcardSetDTO;
import dal.FlashcardDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "StudentFlashcardDashboardController", urlPatterns = {"/student/flashcards"})
public class StudentFlashcardDashboardController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        FlashcardDAO dao = new FlashcardDAO();
        List<FlashcardSetDTO> sets = dao.getAllPublishedSetsWithContext();

        request.setAttribute("sets", sets);
        request.getRequestDispatcher("/views/FlashCard/flashcard_dashboard.jsp").forward(request, response);
    }
}
