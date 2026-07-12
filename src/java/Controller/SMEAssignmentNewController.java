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
import java.sql.Timestamp;

@WebServlet(name = "SMEAssignmentNewController", urlPatterns = {"/sme/assignment_new"})
public class SMEAssignmentNewController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String moduleIdStr = request.getParameter("moduleId");
        if (moduleIdStr == null) {
            response.sendRedirect(request.getContextPath() + "/courses");
            return;
        }

        try {
            int moduleId = Integer.parseInt(moduleIdStr);
            ModuleDAO moduleDAO = new ModuleDAO();
            Module m = moduleDAO.getModuleById(moduleId);
            if (m == null) {
                response.sendRedirect(request.getContextPath() + "/courses");
                return;
            }
            request.setAttribute("module", m);
            request.getRequestDispatcher("/views/Assignment/assignment_new.jsp").forward(request, response);
        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/courses");
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");
        String moduleIdStr = request.getParameter("moduleId");
        String title = request.getParameter("title");
        String description = request.getParameter("description");
        String rubric = request.getParameter("rubric");
        String maxScoreStr = request.getParameter("maxScore");
        String dueDateStr = request.getParameter("dueDate");
        String isPublishedStr = request.getParameter("isPublished");

        if (moduleIdStr == null || title == null || title.trim().isEmpty()) {
            request.setAttribute("error", "Tiêu đề không được để trống!");
            doGet(request, response);
            return;
        }

        try {
            int moduleId = Integer.parseInt(moduleIdStr);
            double maxScore = 10.0;
            if (maxScoreStr != null && !maxScoreStr.isEmpty()) {
                maxScore = Double.parseDouble(maxScoreStr);
            }

            Timestamp dueDate = null;
            if (dueDateStr != null && !dueDateStr.isEmpty()) {
                // Hỗ trợ định dạng datetime-local (yyyy-MM-dd'T'HH:mm) chuyển thành Timestamp
                String formatted = dueDateStr.replace("T", " ") + ":00";
                dueDate = Timestamp.valueOf(formatted);
            }

            boolean isPublished = "true".equals(isPublishedStr) || "1".equals(isPublishedStr) || "on".equals(isPublishedStr);

            Assignment a = new Assignment();
            a.setModuleId(moduleId);
            a.setTitle(title);
            a.setDescription(description);
            a.setRubric(rubric);
            a.setMaxScore(maxScore);
            a.setDueDate(dueDate);
            a.setPublished(isPublished);

            AssignmentDAO assignmentDAO = new AssignmentDAO();
            int newId = assignmentDAO.insertAssignment(a);

            if (newId > 0) {
                response.sendRedirect(request.getContextPath() + "/sme/assignment_list?moduleId=" + moduleId);
            } else {
                request.setAttribute("error", "Lỗi lưu cơ sở dữ liệu!");
                doGet(request, response);
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Lỗi dữ liệu đầu vào: " + e.getMessage());
            doGet(request, response);
        }
    }
}
