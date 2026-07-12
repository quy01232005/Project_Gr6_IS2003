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

@WebServlet(name = "StudentAssignmentResultController", urlPatterns = {"/student/assignment_result"})
public class StudentAssignmentResultController extends HttpServlet {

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

            if (submission == null) {
                // Chưa nộp bài thì chuyển hướng sang nộp bài
                response.sendRedirect(request.getContextPath() + "/student/assignment_submit?assignmentId=" + assignmentId);
                return;
            }

            request.setAttribute("assignment", assignment);
            request.setAttribute("submission", submission);
            request.getRequestDispatcher("/views/Assignment/assignment_result.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/courses");
        }
    }
}
