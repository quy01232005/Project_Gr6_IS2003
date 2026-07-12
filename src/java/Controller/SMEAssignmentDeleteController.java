package Controller;

import Models.Assignment;
import dal.AssignmentDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet(name = "SMEAssignmentDeleteController", urlPatterns = {"/sme/assignment_delete"})
public class SMEAssignmentDeleteController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect(request.getContextPath() + "/courses");
            return;
        }

        try {
            int id = Integer.parseInt(idStr);
            AssignmentDAO assignmentDAO = new AssignmentDAO();
            Assignment a = assignmentDAO.getAssignmentById(id);
            if (a != null) {
                int moduleId = a.getModuleId();
                assignmentDAO.deleteAssignment(id);
                response.sendRedirect(request.getContextPath() + "/sme/assignment_list?moduleId=" + moduleId);
            } else {
                response.sendRedirect(request.getContextPath() + "/courses");
            }
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/courses");
        }
    }
}
