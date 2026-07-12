package Controller;

import Models.FlashcardSet;
import dal.FlashcardDAO;
import dal.ModuleDAO;
import Models.Module;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.util.List;

@WebServlet(name = "FlashcardListController", urlPatterns = {"/flashcard_list"})
public class FlashcardListController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // Kiểm tra phân quyền (Dành cho học viên và các role khác muốn xem)
        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("user") == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        String moduleIdParam = request.getParameter("moduleId");
        if (moduleIdParam == null || moduleIdParam.isEmpty()) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "Thiếu ID chương học (moduleId)");
            return;
        }

        try {
            int moduleId = Integer.parseInt(moduleIdParam);
            
            // Lấy thông tin Module để hiển thị tiêu đề cho đẹp
            ModuleDAO mDao = new ModuleDAO();
            Module module = mDao.getModuleById(moduleId);
            if (module == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy chương học");
                return;
            }

            // Lấy danh sách Flashcard Set
            FlashcardDAO fDao = new FlashcardDAO();
            List<FlashcardSet> sets = fDao.getSetsByModuleId(moduleId);

            // Đẩy dữ liệu sang JSP
            request.setAttribute("module", module);
            request.setAttribute("sets", sets);
            request.getRequestDispatcher("/views/FlashCard/flashcard_list.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendError(HttpServletResponse.SC_BAD_REQUEST, "ID chương học không hợp lệ");
        }
    }
}
