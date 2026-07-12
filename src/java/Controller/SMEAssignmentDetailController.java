package Controller;

import Models.Assignment;
import Models.AssignmentSubmission;
import Models.Module;
import dal.AssignmentDAO;
import dal.ModuleDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.Timestamp;
import java.util.List;

@WebServlet(name = "SMEAssignmentDetailController", urlPatterns = {"/sme/assignment_detail"})
public class SMEAssignmentDetailController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String idStr = request.getParameter("id");
        if (idStr == null) {
            response.sendRedirect(request.getContextPath() + "/courses");
            return;
        }

        try {
            int assignmentId = Integer.parseInt(idStr);
            AssignmentDAO assignmentDAO = new AssignmentDAO();
            Assignment assignment = assignmentDAO.getAssignmentById(assignmentId);
            if (assignment == null) {
                response.sendRedirect(request.getContextPath() + "/courses");
                return;
            }

            ModuleDAO moduleDAO = new ModuleDAO();
            Module module = moduleDAO.getModuleById(assignment.getModuleId());

            List<AssignmentSubmission> submissions = assignmentDAO.getSubmissionsByAssignmentId(assignmentId);

            request.setAttribute("assignment", assignment);
            request.setAttribute("module", module);
            request.setAttribute("submissions", submissions);
            request.getRequestDispatcher("/views/Assignment/assignment_detail.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/courses");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String idStr = request.getParameter("id");
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String rubric = request.getParameter("rubric");
        String maxScoreStr = request.getParameter("maxScore");
        String dueDateStr = request.getParameter("dueDate");
        String isPublishedStr = request.getParameter("isPublished");

        if (idStr == null || title == null || title.trim().isEmpty()) {
            request.setAttribute("error", "Dữ liệu không hợp lệ!");
            doGet(request, response);
            return;
        }

        try {
            int assignmentId = Integer.parseInt(idStr);
            AssignmentDAO assignmentDAO = new AssignmentDAO();
            Assignment a = assignmentDAO.getAssignmentById(assignmentId);
            if (a == null) {
                response.sendRedirect(request.getContextPath() + "/courses");
                return;
            }

            double maxScore = a.getMaxScore();
            if (maxScoreStr != null && !maxScoreStr.isEmpty()) {
                maxScore = Double.parseDouble(maxScoreStr);
            }

            Timestamp dueDate = a.getDueDate();
            if (dueDateStr != null && !dueDateStr.isEmpty()) {
                String formatted = dueDateStr.replace("T", " ");
                if (formatted.length() == 16) {
                    formatted += ":00";
                }
                dueDate = Timestamp.valueOf(formatted);
            }

            boolean isPublished = "true".equals(isPublishedStr) || "1".equals(isPublishedStr) || "on".equals(isPublishedStr);

            a.setTitle(title);
            a.setDescription(description);
            a.setRubric(rubric);
            a.setMaxScore(maxScore);
            a.setDueDate(dueDate);
            a.setPublished(isPublished);

            boolean success = assignmentDAO.updateAssignment(a);
            if (success) {
                response.sendRedirect(request.getContextPath() + "/sme/assignment_list?moduleId=" + a.getModuleId());
            } else {
                request.setAttribute("error", "Không thể cập nhật cơ sở dữ liệu!");
                doGet(request, response);
            }
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi dữ liệu: " + e.getMessage());
            doGet(request, response);
        }
    }
}
