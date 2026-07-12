package dal;

import Models.Lesson;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class LessonDAO extends DBContext {

    private Lesson mapRow(ResultSet rs) throws SQLException {
        Lesson l = new Lesson();
        l.setId(rs.getInt("id"));
        l.setModuleId(rs.getInt("module_id"));
        l.setTitle(rs.getString("title"));
        l.setLessonType(rs.getString("lesson_type"));
        l.setVideoUrl(rs.getString("video_url"));
        l.setContentMd(rs.getString("content_md"));
        l.setOrderIndex(rs.getInt("order_index"));
        return l;
    }

    public Lesson getLessonById(int id) {
        String sql = "SELECT id, module_id, title, lesson_type, video_url, content_md, order_index "
                   + "FROM lessons WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, id);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Lesson> getLessonsByModule(int moduleId) {
        List<Lesson> list = new ArrayList<>();
        String sql = "SELECT id, module_id, title, lesson_type, video_url, content_md, order_index "
                   + "FROM lessons WHERE module_id = ? ORDER BY order_index ASC";

        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, moduleId);

            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void addLesson(Lesson l) {
        String sql = "INSERT INTO lessons (module_id, title, lesson_type, video_url, content_md, order_index) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";

        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, l.getModuleId());
            st.setString(2, l.getTitle());
            st.setString(3, l.getLessonType());
            st.setString(4, l.getVideoUrl());
            st.setString(5, l.getContentMd());
            st.setInt(6, l.getOrderIndex());
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updateLesson(Lesson l) {
        String sql = "UPDATE lessons SET title = ?, lesson_type = ?, video_url = ?, content_md = ?, order_index = ? WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setString(1, l.getTitle());
            st.setString(2, l.getLessonType());
            st.setString(3, l.getVideoUrl());
            st.setString(4, l.getContentMd());
            st.setInt(5, l.getOrderIndex());
            st.setInt(6, l.getId());
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteLesson(int id) {
        String sql = "DELETE FROM lessons WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, id);
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    // --- CÁC PHƯƠNG THỨC CHO LESSON STAGING (AI) ---

    public List<Models.LessonStaging> getPendingStagingLessons() {
        List<Models.LessonStaging> list = new ArrayList<>();
        String sql = "SELECT s.id, s.lesson_id, s.source_url, s.raw_transcript, s.ai_summary, s.status, s.reviewed_by, s.reviewed_at, s.created_at, "
                   + "l.title AS lesson_title, m.title AS module_title, c.title AS course_title "
                   + "FROM lesson_ai_staging s "
                   + "JOIN lessons l ON s.lesson_id = l.id "
                   + "JOIN modules m ON l.module_id = m.id "
                   + "JOIN courses c ON m.course_id = c.id "
                   + "WHERE s.status = 'PENDING' ORDER BY s.created_at DESC";
        try (PreparedStatement st = connection.prepareStatement(sql);
             ResultSet rs = st.executeQuery()) {
            while (rs.next()) {
                Models.LessonStaging s = new Models.LessonStaging();
                s.setId(rs.getInt("id"));
                s.setLessonId(rs.getInt("lesson_id"));
                s.setSourceUrl(rs.getString("source_url"));
                s.setRawTranscript(rs.getString("raw_transcript"));
                s.setAiSummary(rs.getString("ai_summary"));
                s.setStatus(rs.getString("status"));
                s.setReviewedBy(rs.getInt("reviewed_by"));
                s.setReviewedAt(rs.getTimestamp("reviewed_at"));
                s.setCreatedAt(rs.getTimestamp("created_at"));
                s.setLessonTitle(rs.getString("lesson_title"));
                s.setModuleTitle(rs.getString("module_title"));
                s.setCourseTitle(rs.getString("course_title"));
                list.add(s);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void insertStagingLesson(Models.LessonStaging ls) {
        String sql = "INSERT INTO lesson_ai_staging (lesson_id, source_url, raw_transcript, ai_summary, status, created_at) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, ls.getLessonId());
            st.setString(2, ls.getSourceUrl());
            st.setString(3, ls.getRawTranscript());
            st.setString(4, ls.getAiSummary());
            st.setString(5, ls.getStatus());
            st.setTimestamp(6, ls.getCreatedAt() != null ? ls.getCreatedAt() : new java.sql.Timestamp(System.currentTimeMillis()));
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public boolean approveStagingLesson(int stagingId, int reviewedBy) {
        String selectSql = "SELECT lesson_id, ai_summary FROM lesson_ai_staging WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(selectSql)) {
            st.setInt(1, stagingId);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) {
                    int lessonId = rs.getInt("lesson_id");
                    String aiSummary = rs.getString("ai_summary");

                    // Cập nhật nội dung bài học chính thức
                    String updateLessonSql = "UPDATE lessons SET content_md = ? WHERE id = ?";
                    try (PreparedStatement upSt = connection.prepareStatement(updateLessonSql)) {
                        upSt.setString(1, aiSummary);
                        upSt.setInt(2, lessonId);
                        upSt.executeUpdate();
                    }

                    // Cập nhật trạng thái staging thành APPROVED
                    String updateStagingSql = "UPDATE lesson_ai_staging SET status = 'APPROVED', reviewed_by = ?, reviewed_at = ? WHERE id = ?";
                    try (PreparedStatement upStageSt = connection.prepareStatement(updateStagingSql)) {
                        upStageSt.setInt(1, reviewedBy);
                        upStageSt.setTimestamp(2, new java.sql.Timestamp(System.currentTimeMillis()));
                        upStageSt.setInt(3, stagingId);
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

    public void deleteStagingLesson(int stagingId) {
        String sql = "DELETE FROM lesson_ai_staging WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, stagingId);
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    public List<java.util.Map<String, Object>> getLessonsListForExtraction() {
        List<java.util.Map<String, Object>> list = new ArrayList<>();
        String sql = "SELECT l.id, l.title, c.title AS course_title, m.title AS module_title "
                   + "FROM lessons l "
                   + "JOIN modules m ON l.module_id = m.id "
                   + "JOIN courses c ON m.course_id = c.id "
                   + "ORDER BY c.title, m.order_index, l.order_index";
        try (PreparedStatement st = connection.prepareStatement(sql);
             ResultSet rs = st.executeQuery()) {
            while (rs.next()) {
                java.util.Map<String, Object> map = new java.util.HashMap<>();
                map.put("id", rs.getInt("id"));
                map.put("title", rs.getString("title"));
                map.put("course_title", rs.getString("course_title"));
                map.put("module_title", rs.getString("module_title"));
                list.add(map);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
