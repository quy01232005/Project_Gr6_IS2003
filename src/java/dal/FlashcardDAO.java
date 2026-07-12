package dal;

import Models.Flashcard;
import Models.FlashcardSet;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class FlashcardDAO extends DBContext {

    // 1. Lấy danh sách bộ thẻ theo moduleId
    public List<FlashcardSet> getSetsByModuleId(int moduleId) {
        List<FlashcardSet> list = new ArrayList<>();
        String sql = "SELECT id, module_id, title, description, is_published, created_at "
                   + "FROM flashcard_sets WHERE module_id = ? ORDER BY id ASC";
        
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, moduleId);
            
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    FlashcardSet set = new FlashcardSet();
                    set.setId(rs.getInt("id"));
                    set.setModuleId(rs.getInt("module_id"));
                    set.setTitle(rs.getString("title"));
                    set.setDescription(rs.getString("description"));
                    set.setIsPublished(rs.getBoolean("is_published"));
                    set.setCreatedAt(rs.getTimestamp("created_at"));
                    list.add(set);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // 2. Lấy toàn bộ thẻ trong một bộ
    public List<Flashcard> getCardsBySetId(int setId) {
        List<Flashcard> list = new ArrayList<>();
        String sql = "SELECT id, set_id, front_text, back_text, front_image_url, back_image_url, order_index "
                   + "FROM flashcards WHERE set_id = ? ORDER BY order_index ASC, id ASC";
        
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, setId);
            
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    Flashcard card = new Flashcard();
                    card.setId(rs.getInt("id"));
                    card.setSetId(rs.getInt("set_id"));
                    card.setFrontText(rs.getString("front_text"));
                    card.setBackText(rs.getString("back_text"));
                    card.setFrontImageUrl(rs.getString("front_image_url"));
                    card.setBackImageUrl(rs.getString("back_image_url"));
                    card.setOrderIndex(rs.getInt("order_index"));
                    list.add(card);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // 3. Ghi log kết quả thực hành thẻ của học viên
    public void savePracticeResult(int studentId, int setId, int cardId, String result) {
        String sql = "INSERT INTO flashcard_practice_log (student_id, set_id, card_id, result, practiced_at) "
                   + "VALUES (?, ?, ?, ?, GETDATE())";
        
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, studentId);
            st.setInt(2, setId);
            st.setInt(3, cardId);
            st.setString(4, result); // 'CORRECT', 'INCORRECT', 'SKIPPED'
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // 4. Lấy toàn bộ Flashcard Sets (kèm tên Chương và tên Khóa học)
    public List<Models.FlashcardSetDTO> getAllPublishedSetsWithContext() {
        List<Models.FlashcardSetDTO> list = new ArrayList<>();
        String sql = "SELECT f.id, f.title as set_title, f.description, "
                   + "m.title as module_title, c.title as course_title "
                   + "FROM flashcard_sets f "
                   + "JOIN modules m ON f.module_id = m.id "
                   + "JOIN courses c ON m.course_id = c.id "
                   + "WHERE f.is_published = 1 "
                   + "ORDER BY c.id, m.order_index";
        
        try (PreparedStatement st = connection.prepareStatement(sql);
             ResultSet rs = st.executeQuery()) {
            
            while (rs.next()) {
                Models.FlashcardSetDTO dto = new Models.FlashcardSetDTO();
                dto.setSetId(rs.getInt("id"));
                dto.setSetTitle(rs.getString("set_title"));
                dto.setSetDescription(rs.getString("description"));
                dto.setModuleTitle(rs.getString("module_title"));
                dto.setCourseTitle(rs.getString("course_title"));
                list.add(dto);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
    // --- CÁC PHƯƠNG THỨC CHO FLASHCARD STAGING VÀ EDITOR ---

    public List<Models.FlashcardStaging> getPendingStagingCards() {
        List<Models.FlashcardStaging> list = new ArrayList<>();
        String sql = "SELECT s.id, s.set_id, s.front_text, s.back_text, s.status, s.created_at, "
                   + "f.title AS set_title, m.title AS module_title, c.title AS course_title "
                   + "FROM flashcard_ai_staging s "
                   + "JOIN flashcard_sets f ON s.set_id = f.id "
                   + "JOIN modules m ON f.module_id = m.id "
                   + "JOIN courses c ON m.course_id = c.id "
                   + "WHERE s.status = 'PENDING' ORDER BY s.created_at DESC";
        try (PreparedStatement st = connection.prepareStatement(sql);
             ResultSet rs = st.executeQuery()) {
            while (rs.next()) {
                Models.FlashcardStaging s = new Models.FlashcardStaging();
                s.setId(rs.getInt("id"));
                s.setSetId(rs.getInt("set_id"));
                s.setFrontText(rs.getString("front_text"));
                s.setBackText(rs.getString("back_text"));
                s.setStatus(rs.getString("status"));
                s.setCreatedAt(rs.getTimestamp("created_at"));
                s.setSetTitle(rs.getString("set_title"));
                s.setModuleTitle(rs.getString("module_title"));
                s.setCourseTitle(rs.getString("course_title"));
                list.add(s);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void insertStagingCard(Models.FlashcardStaging sc) {
        String sql = "INSERT INTO flashcard_ai_staging (set_id, front_text, back_text, status, created_at) "
                   + "VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, sc.getSetId());
            st.setString(2, sc.getFrontText());
            st.setString(3, sc.getBackText());
            st.setString(4, sc.getStatus());
            st.setTimestamp(5, sc.getCreatedAt() != null ? sc.getCreatedAt() : new java.sql.Timestamp(System.currentTimeMillis()));
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public boolean approveStagingCard(int stagingId) {
        String selectSql = "SELECT set_id, front_text, back_text FROM flashcard_ai_staging WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(selectSql)) {
            st.setInt(1, stagingId);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) {
                    int setId = rs.getInt("set_id");
                    String frontText = rs.getString("front_text");
                    String backText = rs.getString("back_text");

                    // Lấy order_index lớn nhất hiện tại
                    int nextOrder = 1;
                    String maxOrderSql = "SELECT COALESCE(MAX(order_index), 0) + 1 FROM flashcards WHERE set_id = ?";
                    try (PreparedStatement orderSt = connection.prepareStatement(maxOrderSql)) {
                        orderSt.setInt(1, setId);
                        try (ResultSet orderRs = orderSt.executeQuery()) {
                            if (orderRs.next()) {
                                nextOrder = orderRs.getInt(1);
                            }
                        }
                    }

                    // Chèn vào bảng flashcards chính thức
                    String insertCardSql = "INSERT INTO flashcards (set_id, front_text, back_text, order_index) VALUES (?, ?, ?, ?)";
                    try (PreparedStatement insSt = connection.prepareStatement(insertCardSql)) {
                        insSt.setInt(1, setId);
                        insSt.setString(2, frontText);
                        insSt.setString(3, backText);
                        insSt.setInt(4, nextOrder);
                        insSt.executeUpdate();
                    }

                    // Cập nhật trạng thái staging thành APPROVED
                    String updateStagingSql = "UPDATE flashcard_ai_staging SET status = 'APPROVED' WHERE id = ?";
                    try (PreparedStatement upStageSt = connection.prepareStatement(updateStagingSql)) {
                        upStageSt.setInt(1, stagingId);
                        upStageSt.executeUpdate();
                    }
                    return true;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public void deleteStagingCard(int stagingId) {
        String sql = "DELETE FROM flashcard_ai_staging WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, stagingId);
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteCard(int cardId) {
        String sql = "DELETE FROM flashcards WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, cardId);
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void insertCard(Flashcard card) {
        String sql = "INSERT INTO flashcards (set_id, front_text, back_text, order_index) VALUES (?, ?, ?, ?)";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, card.getSetId());
            st.setString(2, card.getFrontText());
            st.setString(3, card.getBackText());
            st.setInt(4, card.getOrderIndex());
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updateCard(Flashcard card) {
        String sql = "UPDATE flashcards SET front_text = ?, back_text = ? WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setString(1, card.getFrontText());
            st.setString(2, card.getBackText());
            st.setInt(3, card.getId());
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Models.FlashcardSetDTO> getAllSetsWithContext() {
        List<Models.FlashcardSetDTO> list = new ArrayList<>();
        String sql = "SELECT f.id, f.title as set_title, f.description, "
                   + "m.title as module_title, c.title as course_title "
                   + "FROM flashcard_sets f "
                   + "JOIN modules m ON f.module_id = m.id "
                   + "JOIN courses c ON m.course_id = c.id "
                   + "ORDER BY c.id, m.order_index";
        try (PreparedStatement st = connection.prepareStatement(sql);
             ResultSet rs = st.executeQuery()) {
            while (rs.next()) {
                Models.FlashcardSetDTO dto = new Models.FlashcardSetDTO();
                dto.setSetId(rs.getInt("id"));
                dto.setSetTitle(rs.getString("set_title"));
                dto.setSetDescription(rs.getString("description"));
                dto.setModuleTitle(rs.getString("module_title"));
                dto.setCourseTitle(rs.getString("course_title"));
                list.add(dto);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public FlashcardSet getSetById(int setId) {
        String sql = "SELECT id, module_id, title, description, is_published, created_at FROM flashcard_sets WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, setId);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) {
                    FlashcardSet set = new FlashcardSet();
                    set.setId(rs.getInt("id"));
                    set.setModuleId(rs.getInt("module_id"));
                    set.setTitle(rs.getString("title"));
                    set.setDescription(rs.getString("description"));
                    set.setIsPublished(rs.getBoolean("is_published"));
                    set.setCreatedAt(rs.getTimestamp("created_at"));
                    return set;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean updateSet(int setId, String title, String description) {
        String sql = "UPDATE flashcard_sets SET title = ?, description = ? WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setString(1, title);
            st.setString(2, description);
            st.setInt(3, setId);
            return st.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public int insertFlashcardSet(FlashcardSet set) {
        String sql = "INSERT INTO flashcard_sets (module_id, title, description, is_published, created_at) "
                   + "VALUES (?, ?, ?, ?, GETDATE())";
        try (PreparedStatement st = connection.prepareStatement(sql, java.sql.Statement.RETURN_GENERATED_KEYS)) {
            st.setInt(1, set.getModuleId());
            st.setString(2, set.getTitle());
            st.setString(3, set.getDescription());
            st.setBoolean(4, set.isIsPublished());
            st.executeUpdate();
            try (ResultSet gk = st.getGeneratedKeys()) {
                if (gk.next()) {
                    return gk.getInt(1);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1;
    }

    public void deleteFlashcardSet(int setId) {
        String deleteLogSql = "DELETE FROM flashcard_practice_log WHERE set_id = ?";
        String deleteCardsSql = "DELETE FROM flashcards WHERE set_id = ?";
        String deleteStagingSql = "DELETE FROM flashcard_ai_staging WHERE set_id = ?";
        String deleteSetSql = "DELETE FROM flashcard_sets WHERE id = ?";
        try {
            connection.setAutoCommit(false);
            try (PreparedStatement stLog = connection.prepareStatement(deleteLogSql);
                 PreparedStatement stCards = connection.prepareStatement(deleteCardsSql);
                 PreparedStatement stStaging = connection.prepareStatement(deleteStagingSql);
                 PreparedStatement stSet = connection.prepareStatement(deleteSetSql)) {
                
                stLog.setInt(1, setId);
                stLog.executeUpdate();
                
                stCards.setInt(1, setId);
                stCards.executeUpdate();
                
                stStaging.setInt(1, setId);
                stStaging.executeUpdate();
                
                stSet.setInt(1, setId);
                stSet.executeUpdate();
                
                connection.commit();
            } catch (SQLException e) {
                connection.rollback();
                throw e;
            } finally {
                connection.setAutoCommit(true);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
