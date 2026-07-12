package dal;

import Models.Module;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class ModuleDAO extends DBContext {

    private Module mapRow(ResultSet rs) throws SQLException {
        Module m = new Module();
        m.setId(rs.getInt("id"));
        m.setCourseId(rs.getInt("course_id"));
        m.setTitle(rs.getString("title"));
        m.setDescription(rs.getString("description"));
        m.setOrderIndex(rs.getInt("order_index"));
        return m;
    }

    public Module getModuleById(int id) {
        String sql = "SELECT id, course_id, title, description, order_index "
                   + "FROM modules WHERE id = ?";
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

    public List<Module> getModulesByCourse(int courseId) {
        List<Module> list = new ArrayList<>();
        String sql = "SELECT id, course_id, title, description, order_index "
                   + "FROM modules WHERE course_id = ? ORDER BY order_index ASC";

        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, courseId);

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

    public void addModule(Module m) {
        String sql = "INSERT INTO modules (course_id, title, description, order_index) "
                   + "VALUES (?, ?, ?, ?)";

        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, m.getCourseId());
            st.setString(2, m.getTitle());
            st.setString(3, m.getDescription());
            st.setInt(4, m.getOrderIndex());
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void updateModule(Module m) {
        String sql = "UPDATE modules SET title = ?, description = ?, order_index = ? WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setString(1, m.getTitle());
            st.setString(2, m.getDescription());
            st.setInt(3, m.getOrderIndex());
            st.setInt(4, m.getId());
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public void deleteModule(int id) {
        String sql = "DELETE FROM modules WHERE id = ?";
        try (PreparedStatement st = connection.prepareStatement(sql)) {
            st.setInt(1, id);
            st.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
