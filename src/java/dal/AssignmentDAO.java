package dal;

import Models.Assignment;
import Models.AssignmentSubmission;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

public class AssignmentDAO extends DBContext {

    public List<Assignment> getAssignmentsByModuleId(int moduleId) {
        List<Assignment> list = new ArrayList<>();
        String sql = "SELECT id, module_id, title, description, rubric, max_score, due_date, is_published, created_at, updated_at "
                   + "FROM assignments WHERE module_id = ? ORDER BY id ASC";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, moduleId);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    Assignment a = new Assignment();
                    a.setId(rs.getInt("id"));
                    a.setModuleId(rs.getInt("module_id"));
                    a.setTitle(rs.getString("title"));
                    a.setDescription(rs.getString("description"));
                    a.setRubric(rs.getString("rubric"));
                    a.setMaxScore(rs.getDouble("max_score"));
                    a.setDueDate(rs.getTimestamp("due_date"));
                    a.setPublished(rs.getBoolean("is_published"));
                    a.setCreatedAt(rs.getTimestamp("created_at"));
                    a.setUpdatedAt(rs.getTimestamp("updated_at"));
                    list.add(a);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Assignment getAssignmentById(int id) {
        String sql = "SELECT id, module_id, title, description, rubric, max_score, due_date, is_published, created_at, updated_at "
                   + "FROM assignments WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, id);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) {
                    Assignment a = new Assignment();
                    a.setId(rs.getInt("id"));
                    a.setModuleId(rs.getInt("module_id"));
                    a.setTitle(rs.getString("title"));
                    a.setDescription(rs.getString("description"));
                    a.setRubric(rs.getString("rubric"));
                    a.setMaxScore(rs.getDouble("max_score"));
                    a.setDueDate(rs.getTimestamp("due_date"));
                    a.setPublished(rs.getBoolean("is_published"));
                    a.setCreatedAt(rs.getTimestamp("created_at"));
                    a.setUpdatedAt(rs.getTimestamp("updated_at"));
                    return a;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public int insertAssignment(Assignment a) {
        String sql = "INSERT INTO assignments (module_id, title, description, rubric, max_score, due_date, is_published, created_at, updated_at) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?, GETDATE(), GETDATE())";
        try (PreparedStatement st = connection.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {
            st.setInt(1, a.getModuleId());
            st.setString(2, a.getTitle());
            st.setString(3, a.getDescription());
            st.setString(4, a.getRubric());
            st.setDouble(5, a.getMaxScore());
            st.setTimestamp(6, a.getDueDate());
            st.setBoolean(7, a.isPublished());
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

    public boolean updateAssignment(Assignment a) {
        String sql = "UPDATE assignments SET title = ?, description = ?, rubric = ?, max_score = ?, due_date = ?, is_published = ?, updated_at = GETDATE() "
                   + "WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setString(1, a.getTitle());
            st.setString(2, a.getDescription());
            st.setString(3, a.getRubric());
            st.setDouble(4, a.getMaxScore());
            st.setTimestamp(5, a.getDueDate());
            st.setBoolean(6, a.isPublished());
            st.setInt(7, a.getId());
            return st.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean deleteAssignment(int id) {
        String sql = "DELETE FROM assignments WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, id);
            return st.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public AssignmentSubmission getSubmission(int assignmentId, int studentId) {
        String sql = "SELECT id, assignment_id, student_id, content, file_url, submitted_at, score, feedback, rubric_detail, graded_at, status "
                   + "FROM assignment_submissions WHERE assignment_id = ? AND student_id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, assignmentId);
            st.setInt(2, studentId);
            try (ResultSet rs = st.executeQuery()) {
                if (rs.next()) {
                    AssignmentSubmission s = new AssignmentSubmission();
                    s.setId(rs.getInt("id"));
                    s.setAssignmentId(rs.getInt("assignment_id"));
                    s.setStudentId(rs.getInt("student_id"));
                    s.setContent(rs.getString("content"));
                    s.setFileUrl(rs.getString("file_url"));
                    s.setSubmittedAt(rs.getTimestamp("submitted_at"));
                    s.setScore(rs.getDouble("score"));
                    s.setFeedback(rs.getString("feedback"));
                    s.setRubricDetail(rs.getString("rubric_detail"));
                    s.setGradedAt(rs.getTimestamp("graded_at"));
                    s.setStatus(rs.getString("status"));
                    return s;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean insertSubmission(AssignmentSubmission s) {
        String sql = "INSERT INTO assignment_submissions (assignment_id, student_id, content, file_url, submitted_at, score, feedback, rubric_detail, graded_at, status) "
                   + "VALUES (?, ?, ?, ?, GETDATE(), ?, ?, ?, ?, ?)";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, s.getAssignmentId());
            st.setInt(2, s.getStudentId());
            st.setString(3, s.getContent());
            st.setString(4, s.getFileUrl());
            st.setObject(5, s.getScore() == 0 ? null : s.getScore());
            st.setString(6, s.getFeedback());
            st.setString(7, s.getRubricDetail());
            st.setTimestamp(8, s.getGradedAt());
            st.setString(9, s.getStatus());
            return st.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean updateSubmission(AssignmentSubmission s) {
        String sql = "UPDATE assignment_submissions SET content = ?, file_url = ?, submitted_at = GETDATE(), score = ?, feedback = ?, rubric_detail = ?, graded_at = ?, status = ? "
                   + "WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setString(1, s.getContent());
            st.setString(2, s.getFileUrl());
            st.setDouble(3, s.getScore());
            st.setString(4, s.getFeedback());
            st.setString(5, s.getRubricDetail());
            st.setTimestamp(6, s.getGradedAt());
            st.setString(7, s.getStatus());
            st.setInt(8, s.getId());
            return st.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public List<AssignmentSubmission> getSubmissionsByAssignmentId(int assignmentId) {
        List<AssignmentSubmission> list = new ArrayList<>();
        String sql = "SELECT s.id, s.assignment_id, s.student_id, s.content, s.file_url, s.submitted_at, s.score, s.feedback, s.rubric_detail, s.graded_at, s.status, u.full_name, u.email "
                   + "FROM assignment_submissions s JOIN users u ON s.student_id = u.id "
                   + "WHERE s.assignment_id = ? ORDER BY s.submitted_at DESC";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, assignmentId);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    AssignmentSubmission s = new AssignmentSubmission();
                    s.setId(rs.getInt("id"));
                    s.setAssignmentId(rs.getInt("assignment_id"));
                    s.setStudentId(rs.getInt("student_id"));
                    s.setContent(rs.getString("content"));
                    s.setFileUrl(rs.getString("file_url"));
                    s.setSubmittedAt(rs.getTimestamp("submitted_at"));
                    s.setScore(rs.getDouble("score"));
                    s.setFeedback(rs.getString("feedback"));
                    s.setRubricDetail(rs.getString("rubric_detail"));
                    s.setGradedAt(rs.getTimestamp("graded_at"));
                    s.setStatus(rs.getString("status"));
                    s.setStudentName(rs.getString("full_name"));
                    s.setStudentEmail(rs.getString("email"));
                    list.add(s);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public List<Assignment> getAssignmentsForStudent(int studentId) {
        List<Assignment> list = new ArrayList<>();
        String sql = "SELECT a.id, a.title, a.due_date, a.max_score, a.is_published, "
                   + "       m.title AS module_title, c.title AS course_title, "
                   + "       s.score, s.status "
                   + "FROM assignments a "
                   + "JOIN modules m ON a.module_id = m.id "
                   + "JOIN courses c ON m.course_id = c.id "
                   + "LEFT JOIN assignment_submissions s ON a.id = s.assignment_id AND s.student_id = ? "
                   + "WHERE a.is_published = 1 "
                   + "ORDER BY a.due_date ASC, a.id DESC";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, studentId);
            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    Assignment a = new Assignment();
                    a.setId(rs.getInt("id"));
                    a.setTitle(rs.getString("title"));
                    a.setDueDate(rs.getTimestamp("due_date"));
                    a.setMaxScore(rs.getDouble("max_score"));
                    a.setPublished(rs.getBoolean("is_published"));
                    a.setCourseTitle(rs.getString("course_title"));
                    a.setModuleTitle(rs.getString("module_title"));
                    a.setSubmissionStatus(rs.getString("status"));
                    
                    double score = rs.getDouble("score");
                    if (rs.wasNull()) {
                        a.setSubmissionScore(null);
                    } else {
                        a.setSubmissionScore(score);
                    }
                    list.add(a);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }
}
