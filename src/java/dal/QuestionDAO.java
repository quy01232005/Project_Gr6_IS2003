package dal;

import Models.Question;
import Models.QuestionOption;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class QuestionDAO extends DBContext {

    public List<Question> getQuestionsBySource(String source) {
        List<Question> list = new ArrayList<>();
        String sql = "SELECT q.id, q.course_id, q.created_by, q.question_text, q.question_type, q.difficulty, q.source, q.created_at, "
                   + "c.title AS course_title "
                   + "FROM question_bank q "
                   + "JOIN courses c ON q.course_id = c.id "
                   + "WHERE q.source = ? ORDER BY q.created_at DESC";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setString(1, source);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    Question q = new Question();
                    q.setId(rs.getInt("id"));
                    q.setCourseId(rs.getInt("course_id"));
                    q.setCreatedBy(rs.getInt("created_by"));
                    q.setQuestionText(rs.getString("question_text"));
                    q.setQuestionType(rs.getString("question_type"));
                    q.setDifficulty(rs.getString("difficulty"));
                    q.setSource(rs.getString("source"));
                    q.setCreatedAt(rs.getTimestamp("created_at"));
                    q.setCourseTitle(rs.getString("course_title"));
                    q.setOptions(getOptionsForQuestion(q.getId()));
                    list.add(q);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<QuestionOption> getOptionsForQuestion(int questionId) {
        List<QuestionOption> list = new ArrayList<>();
        String sql = "SELECT id, question_id, option_text, is_correct, order_index FROM question_options WHERE question_id = ? ORDER BY order_index";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, questionId);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    QuestionOption o = new QuestionOption();
                    o.setId(rs.getInt("id"));
                    o.setQuestionId(rs.getInt("question_id"));
                    o.setOptionText(rs.getString("option_text"));
                    o.setCorrect(rs.getBoolean("is_correct"));
                    o.setOrderIndex(rs.getInt("order_index"));
                    list.add(o);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public void insertQuestion(Question q) {
        String sql = "INSERT INTO question_bank (course_id, created_by, question_text, question_type, difficulty, source, created_at) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (PreparedStatement st = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            st.setInt(1, q.getCourseId());
            st.setInt(2, q.getCreatedBy());
            st.setString(3, q.getQuestionText());
            st.setString(4, q.getQuestionType() != null ? q.getQuestionType() : "MULTIPLE_CHOICE");
            st.setString(5, q.getDifficulty() != null ? q.getDifficulty() : "EASY");
            st.setString(6, q.getSource() != null ? q.getSource() : "MANUAL");
            st.setTimestamp(7, q.getCreatedAt() != null ? q.getCreatedAt() : new Timestamp(System.currentTimeMillis()));
            st.executeUpdate();

            try (ResultSet gk = st.getGeneratedKeys()) {
                if (gk.next()) {
                    q.setId(gk.getInt(1));
                    if (q.getOptions() != null) {
                        for (QuestionOption o : q.getOptions()) {
                            o.setQuestionId(q.getId());
                            insertOption(o);
                        }
                    }
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private void insertOption(QuestionOption o) {
        String sql = "INSERT INTO question_options (question_id, option_text, is_correct, order_index) VALUES (?, ?, ?, ?)";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, o.getQuestionId());
            st.setString(2, o.getOptionText());
            st.setBoolean(3, o.isCorrect());
            st.setInt(4, o.getOrderIndex());
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void approveQuestion(int questionId) {
        String sql = "UPDATE question_bank SET source = 'MANUAL' WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, questionId);
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteQuestion(int questionId) {
        // Delete options first due to FK constraint
        String sqlOpt = "DELETE FROM question_options WHERE question_id = ?";
        String sqlQues = "DELETE FROM question_bank WHERE id = ?";
        try {
            connection.setAutoCommit(false);
            try (PreparedStatement stOpt = connection.prepareStatement(sqlOpt);
                 PreparedStatement stQues = connection.prepareStatement(sqlQues)) {
                stOpt.setInt(1, questionId);
                stOpt.executeUpdate();

                stQues.setInt(1, questionId);
                stQues.executeUpdate();

                connection.commit();
            } catch (SQLException ex) {
                connection.rollback();
                throw ex;
            } finally {
                connection.setAutoCommit(true);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    public List<Question> getQuestionsByCourseId(int courseId) {
        List<Question> list = new ArrayList<>();
        String sql = "SELECT q.id, q.course_id, q.created_by, q.question_text, q.question_type, q.difficulty, q.source, q.created_at "
                   + "FROM question_bank q "
                   + "WHERE q.course_id = ? AND q.source = 'MANUAL' ORDER BY q.id ASC";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, courseId);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    Question q = new Question();
                    q.setId(rs.getInt("id"));
                    q.setCourseId(rs.getInt("course_id"));
                    q.setCreatedBy(rs.getInt("created_by"));
                    q.setQuestionText(rs.getString("question_text"));
                    q.setQuestionType(rs.getString("question_type"));
                    q.setDifficulty(rs.getString("difficulty"));
                    q.setSource(rs.getString("source"));
                    q.setCreatedAt(rs.getTimestamp("created_at"));
                    q.setOptions(getOptionsForQuestion(q.getId()));
                    list.add(q);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
