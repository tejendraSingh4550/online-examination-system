package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import models.User;

public class UserDAO {

    // LOGIN

    public User login(String email,
                      String password) {

        String sql =
        "SELECT * FROM users WHERE email=? AND password=?";

        try (

            Connection conn =
            DBConnection.getConnection();

            PreparedStatement ps =
            conn.prepareStatement(sql)

        ) {

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()) {

                User user =
                new User();

                user.setId(
                rs.getInt("id"));

                user.setName(
                rs.getString("name"));

                user.setEmail(
                rs.getString("email"));

                user.setPassword(
                rs.getString("password"));

                user.setRole(
                rs.getString("role"));

                return user;
            }

        } catch(SQLException e) {

            e.printStackTrace();
        }

        return null;
    }

    // UPDATE PASSWORD

    public void updatePassword(int userId,
                               String newPassword) {

        String sql =
        "UPDATE users SET password=? WHERE id=?";

        try (

            Connection conn =
            DBConnection.getConnection();

            PreparedStatement ps =
            conn.prepareStatement(sql)

        ) {

            ps.setString(1, newPassword);

            ps.setInt(2, userId);

            ps.executeUpdate();

        } catch(SQLException e) {

            e.printStackTrace();
        }
    }
}