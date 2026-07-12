package Controller;

import Models.User;
import Models.FlashcardSet;
import dal.FlashcardDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "SMEFlashcardSetNewController", urlPatterns = {"/sme/flashcard_set_manage"})
public class SMEFlashcardSetNewController extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        request.setCharacterEncoding("UTF-8");
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        User user = (User) session.getAttribute("user");
        if (!"SME".equals(user.getRole()) && !"ADMIN".equals(user.getRole())) {
            response.sendError(HttpServletResponse.SC_FORBIDDEN, "Bạn không có quyền thực hiện.");
            return;
        }

        String action = request.getParameter("action");
        FlashcardDAO fDao = new FlashcardDAO();

        if ("create".equalsIgnoreCase(action)) {
            String moduleIdStr = request.getParameter("moduleId");
            String title = request.getParameter("title");
            String description = request.getParameter("description");
            boolean isPublished = "true".equalsIgnoreCase(request.getParameter("isPublished"));

            if (moduleIdStr == null || title == null || title.trim().isEmpty()) {
                response.sendRedirect(request.getContextPath() + "/courses");
                return;
            }

            try {
                int moduleId = Integer.parseInt(moduleIdStr);
                FlashcardSet set = new FlashcardSet();
                set.setModuleId(moduleId);
                set.setTitle(title.trim());
                set.setDescription(description != null ? description.trim() : "");
                set.setIsPublished(isPublished);

                fDao.insertFlashcardSet(set);

                response.sendRedirect(request.getContextPath() + "/flashcard_list?moduleId=" + moduleId);
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/courses");
            }
        } else if ("delete".equalsIgnoreCase(action)) {
            String setIdStr = request.getParameter("setId");
            String moduleIdStr = request.getParameter("moduleId");

            if (setIdStr == null || moduleIdStr == null) {
                response.sendRedirect(request.getContextPath() + "/courses");
                return;
            }

            try {
                int setId = Integer.parseInt(setIdStr);
                int moduleId = Integer.parseInt(moduleIdStr);

                fDao.deleteFlashcardSet(setId);

                response.sendRedirect(request.getContextPath() + "/flashcard_list?moduleId=" + moduleId);
            } catch (NumberFormatException e) {
                response.sendRedirect(request.getContextPath() + "/courses");
            }
        } else {
            response.sendRedirect(request.getContextPath() + "/courses");
        }
    }
}
