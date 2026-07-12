package Controller;

import Models.User;
import dal.QuestionDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "SMEQuestionBankController", urlPatterns = {"/sme/question_bank"})
public class SMEQuestionBankController extends HttpServlet {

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
        request.setAttribute("questions", questionDAO.getQuestionsBySource("MANUAL"));
        request.getRequestDispatcher("/views/Question/question_bank.jsp").forward(request, response);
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

        if ("delete".equals(action) && idParam != null && !idParam.isEmpty()) {
            try {
                int id = Integer.parseInt(idParam);
                QuestionDAO questionDAO = new QuestionDAO();
                questionDAO.deleteQuestion(id);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }

        response.sendRedirect(request.getContextPath() + "/sme/question_bank" + (courseIdParam != null && !courseIdParam.isEmpty() ? "?courseId=" + courseIdParam : ""));
    }
}
