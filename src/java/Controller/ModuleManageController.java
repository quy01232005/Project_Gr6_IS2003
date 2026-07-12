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

@WebServlet(name = "ModuleManageController", urlPatterns = {"/add_module"})
public class ModuleManageController extends HttpServlet {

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

        // Truyền courseId vào JSP để giữ trong form hidden field
        request.setAttribute("courseId", request.getParameter("courseId"));
        request.getRequestDispatcher("/views/common/add_module.jsp").forward(request, response);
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

        // Lấy tham số từ form
        String courseIdParam  = request.getParameter("courseId");
        String title          = request.getParameter("title");
        String description    = request.getParameter("description");
        String orderIndexParam = request.getParameter("orderIndex");

        int courseId;
        int orderIndex;
        try {
            courseId   = Integer.parseInt(courseIdParam.trim());
            orderIndex = Integer.parseInt(orderIndexParam.trim());
        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Dữ liệu không hợp lệ.");
            return;
        }

        // Tạo đối tượng Module và lưu vào DB
        Module m = new Module();
        m.setCourseId(courseId);
        m.setTitle(title);
        m.setDescription(description);
        m.setOrderIndex(orderIndex);

        ModuleDAO mDao = new ModuleDAO();
        mDao.addModule(m);

        // Redirect về trang chi tiết khóa học
        response.sendRedirect(request.getContextPath() + "/course_detail?id=" + courseId);
    }
}
