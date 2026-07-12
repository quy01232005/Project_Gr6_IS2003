package Controller;

import Models.User;
import Models.Flashcard;
import Models.FlashcardSet;
import dal.FlashcardDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.List;

@WebServlet(name = "SMEFlashcardEditorController", urlPatterns = {"/sme/flashcard_editor"})
public class SMEFlashcardEditorController extends HttpServlet {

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

        FlashcardDAO flashcardDAO = new FlashcardDAO();
        String setIdParam = request.getParameter("setId");
        String from = request.getParameter("from");
        String courseIdParam = request.getParameter("courseId");
        
        request.setAttribute("from", from);
        request.setAttribute("courseId", courseIdParam);

        if (setIdParam == null || setIdParam.isEmpty()) {
            // Không có setId, hiển thị danh sách tất cả các bộ thẻ để chọn
            request.setAttribute("sets", flashcardDAO.getAllSetsWithContext());
            request.getRequestDispatcher("/views/FlashCard/flashcard_editor_select.jsp").forward(request, response);
            return;
        }

        try {
            int setId = Integer.parseInt(setIdParam);
            
            // Tìm thông tin bộ thẻ
            FlashcardSet set = flashcardDAO.getSetById(setId);

            if (set == null) {
                response.sendError(HttpServletResponse.SC_NOT_FOUND, "Không tìm thấy bộ thẻ ghi nhớ.");
                return;
            }

            List<Flashcard> cards = flashcardDAO.getCardsBySetId(setId);
            request.setAttribute("set", set);
            request.setAttribute("cards", cards);
            request.getRequestDispatcher("/views/FlashCard/flashcard_editor.jsp").forward(request, response);
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, e.getMessage());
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

        FlashcardDAO flashcardDAO = new FlashcardDAO();
        String action = request.getParameter("action");
        String from = request.getParameter("from");
        String redirectSuffix = (from != null && !from.isEmpty()) ? "&from=" + from : "";

        if ("deleteCard".equals(action)) {
            String cardIdParam = request.getParameter("cardId");
            String setIdParam = request.getParameter("setId");
            if (cardIdParam != null && !cardIdParam.isEmpty()) {
                try {
                    int cardId = Integer.parseInt(cardIdParam);
                    flashcardDAO.deleteCard(cardId);
                } catch (NumberFormatException e) {
                    e.printStackTrace();
                }
            }
            response.sendRedirect(request.getContextPath() + "/sme/flashcard_editor?setId=" + setIdParam + redirectSuffix);
            return;
        }

        if ("save".equals(action)) {
            String setIdParam = request.getParameter("setId");
            String setTitle = request.getParameter("setTitle");
            String setDescription = request.getParameter("setDescription");

            if (setIdParam != null && !setIdParam.isEmpty()) {
                try {
                    int setId = Integer.parseInt(setIdParam);

                    // Cập nhật thông tin tiêu đề và mô tả bộ thẻ
                    flashcardDAO.updateSet(setId, setTitle, setDescription);

                    // Đọc danh sách các thẻ gửi lên để cập nhật hoặc thêm mới
                    String[] cardIds = request.getParameterValues("cardIds");
                    String[] frontTexts = request.getParameterValues("frontTexts");
                    String[] backTexts = request.getParameterValues("backTexts");

                    if (frontTexts != null) {
                        for (int i = 0; i < frontTexts.length; i++) {
                            String front = frontTexts[i];
                            String back = (backTexts != null && backTexts.length > i) ? backTexts[i] : "";

                            if (front == null || front.trim().isEmpty()) continue;

                            String cardIdStr = (cardIds != null && cardIds.length > i) ? cardIds[i] : "";
                            if (cardIdStr == null || cardIdStr.isEmpty() || "0".equals(cardIdStr)) {
                                // Thêm mới
                                Flashcard card = new Flashcard();
                                card.setSetId(setId);
                                card.setFrontText(front);
                                card.setBackText(back);
                                card.setOrderIndex(i + 1);
                                flashcardDAO.insertCard(card);
                            } else {
                                // Cập nhật
                                try {
                                    int cardId = Integer.parseInt(cardIdStr);
                                    Flashcard card = new Flashcard();
                                    card.setId(cardId);
                                    card.setFrontText(front);
                                    card.setBackText(back);
                                    flashcardDAO.updateCard(card);
                                } catch (NumberFormatException e) {
                                    e.printStackTrace();
                                }
                            }
                        }
                    }
                } catch (Exception e) {
                    e.printStackTrace();
                }
                response.sendRedirect(request.getContextPath() + "/sme/flashcard_editor?setId=" + setIdParam + redirectSuffix);
                return;
            }
        }

        response.sendRedirect(request.getContextPath() + "/sme/flashcard_editor" + ((from != null && !from.isEmpty()) ? "?from=" + from : ""));
    }
}
