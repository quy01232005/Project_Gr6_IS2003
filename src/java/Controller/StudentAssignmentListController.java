package Controller;

import Models.Assignment;
import Models.User;
import dal.AssignmentDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "StudentAssignmentListController", urlPatterns = {"/student/assignments"})
public class StudentAssignmentListController extends HttpServlet {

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
        AssignmentDAO assignmentDAO = new AssignmentDAO();
        List<Assignment> assignments = assignmentDAO.getAssignmentsForStudent(user.getId());

        request.setAttribute("assignments", assignments);
        request.getRequestDispatcher("/views/Assignment/assignments.jsp").forward(request, response);
    }
}
