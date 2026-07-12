package dal;

import Models.Course;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class CourseDAO extends DBContext {

    /**
     * Ánh xạ một dòng ResultSet hiện tại sang đối tượng Course.
     * Hàm nội bộ, không phải public API.
     */
    private Course mapRow(ResultSet rs) throws SQLException {
        Course course = new Course();
        course.setId(rs.getInt("id"));
        course.setTitle(rs.getString("title"));
        course.setDescription(rs.getString("description"));
        course.setCategory(rs.getString("category"));
        course.setStatus(rs.getString("status"));
        course.setCreatedBy(rs.getInt("created_by"));
        return course;
    }

    public List<Course> getAllPublishedCourses() {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT id, title, description, category, status, created_by "
                   + "FROM courses WHERE status = 'PUBLISHED'";

        try (PreparedStatement st = connection.prepareStatement(sql);
             ResultSet rs = st.executeQuery()) {

            while (rs.next()) {
                courses.add(mapRow(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return courses;
    }

    public List<Course> getCoursesBySme(int smeId) {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT id, title, description, category, status, created_by "
                   + "FROM courses WHERE created_by = ?";

        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, smeId);

            try (ResultSet rs = st.executeQuery()) {
                while (rs.next()) {
                    courses.add(mapRow(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return courses;
    }

    public Course getCourseById(int courseId) {
        String sql = "SELECT id, title, description, category, status, created_by "
                   + "FROM courses WHERE id = ?";

        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, courseId);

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

    public List<Course> getAllCourses() {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT id, title, description, category, status, created_by FROM courses";

        try (PreparedStatement st = connection.prepareStatement(sql);
             ResultSet rs = st.executeQuery()) {

            while (rs.next()) {
                courses.add(mapRow(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return courses;
    }

    public void updateCourse(Course c) {
        String sql = "UPDATE courses SET title = ?, description = ?, category = ?, status = ? WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setString(1, c.getTitle());
            st.setString(2, c.getDescription());
            st.setString(3, c.getCategory());
            st.setString(4, c.getStatus());
            st.setInt(5, c.getId());
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void addCourse(Course c) {
        String sql = "INSERT INTO courses (title, description, category, status, created_by) VALUES (?, ?, ?, ?, ?)";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setString(1, c.getTitle());
            st.setString(2, c.getDescription());
            st.setString(3, c.getCategory());
            st.setString(4, c.getStatus());
            st.setInt(5, c.getCreatedBy());
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteCourse(int id) {
        String sql = "DELETE FROM courses WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, id);
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
