package Controller;

import Models.Module;
import Models.User;
import dal.ModuleDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet(name = "EditModuleController", urlPatterns = {"/edit_module"})
public class EditModuleController extends HttpServlet {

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

        String idParam = request.getParameter("id");
        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/courses");
            return;
        }

        int id;
        try {
            id = Integer.parseInt(idParam.trim());
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID chương học không hợp lệ.");
            return;
        }

        ModuleDAO mDao = new ModuleDAO();
        Module m = mDao.getModuleById(id);

        if (m != null) {
            request.setAttribute("module", m);
            request.getRequestDispatcher("/views/common/edit_module.jsp").forward(request, response);
        } else {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy chương học.");
        }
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

        String idParam        = request.getParameter("id");
        String courseIdParam  = request.getParameter("courseId");
        String title          = request.getParameter("title");
        String description    = request.getParameter("description");
        String orderIndexParam = request.getParameter("orderIndex");

        int id;
        int courseId;
        int orderIndex;
        try {
            id         = Integer.parseInt(idParam.trim());
            courseId   = Integer.parseInt(courseIdParam.trim());
            orderIndex = Integer.parseInt(orderIndexParam.trim());
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Dữ liệu không hợp lệ.");
            return;
        }

        ModuleDAO mDao = new ModuleDAO();
        Module m = mDao.getModuleById(id);
        if (m == null) {
            response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy chương học.");
            return;
        }

        m.setTitle(title);
        m.setDescription(description);
        m.setOrderIndex(orderIndex);

        mDao.updateModule(m);

        response.sendRedirect(request.getContextPath() + "/course_detail?id=" + courseId);
    }
}
