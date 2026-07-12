package Controller;

import Models.Assignment;
import Models.Module;
import dal.AssignmentDAO;
import dal.ModuleDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "SMEAssignmentListController", urlPatterns = {"/sme/assignment_list"})
public class SMEAssignmentListController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");

        String moduleIdStr = request.getParameter("moduleId");
        if (moduleIdStr == null) {
            response.sendRedirect(request.getContextPath() + "/courses");
            return;
        }

        try {
            int moduleId = Integer.parseInt(moduleIdStr);
            ModuleDAO moduleDAO = new ModuleDAO();
            Module module = moduleDAO.getModuleById(moduleId);
            if (module == null) {
                response.sendRedirect(request.getContextPath() + "/courses");
                return;
            }

            AssignmentDAO assignmentDAO = new AssignmentDAO();
            List<Assignment> assignments = assignmentDAO.getAssignmentsByModuleId(moduleId);

            request.setAttribute("module", module);
            request.setAttribute("assignments", assignments);
            request.getRequestDispatcher("/views/Assignment/assignment_list.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/courses");
        }
    }
}
