package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import models.Result;

public class ResultDAO {

    Connection con;

    public ResultDAO() {

        try {

            con = DBConnection.getConnection();

        } catch (Exception e) {

            e.printStackTrace();
        }
    }

    // SAVE RESULT

    public void saveResult(int studentId,
                           int examId,
                           int score) {

        try {

            String query =
            "INSERT INTO results(student_id, exam_id, score) VALUES(?,?,?)";

            PreparedStatement ps =
            con.prepareStatement(query);

            ps.setInt(1, studentId);
            ps.setInt(2, examId);
            ps.setInt(3, score);

            ps.executeUpdate();

        } catch (Exception e) {

            e.printStackTrace();
        }
    }

    // GET ALL RESULTS

    public List<Result> getAllResults() {

        List<Result> list =
        new ArrayList<>();

        try {

            String query =
            "SELECT r.*, u.name AS student_name, e.title AS exam_title "
            +
            "FROM results r "
            +
            "JOIN users u ON r.student_id = u.id "
            +
            "JOIN exams e ON r.exam_id = e.id "
            +
            "ORDER BY r.submitted_at DESC";

            PreparedStatement ps =
            con.prepareStatement(query);

            ResultSet rs =
            ps.executeQuery();

            while(rs.next()) {

                Result r =
                new Result();

                r.setId(
                rs.getInt("id"));

                r.setStudentId(
                rs.getInt("student_id"));

                r.setExamId(
                rs.getInt("exam_id"));

                r.setScore(
                rs.getInt("score"));

                r.setStudentName(
                rs.getString("student_name"));

                r.setExamTitle(
                rs.getString("exam_title"));

                r.setSubmittedAt(
                rs.getString("submitted_at"));

                list.add(r);
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return list;
    }

    // GET RESULTS BY STUDENT ID

    public List<Result> getResultsByStudentId(
            int studentId) {

        List<Result> list =
        new ArrayList<>();

        try {

            String query =
            "SELECT r.*, e.title AS exam_title "
            +
            "FROM results r "
            +
            "JOIN exams e ON r.exam_id = e.id "
            +
            "WHERE r.student_id=? "
            +
            "ORDER BY r.submitted_at DESC";

            PreparedStatement ps =
            con.prepareStatement(query);

            ps.setInt(1, studentId);

            ResultSet rs =
            ps.executeQuery();

            while(rs.next()) {

                Result r =
                new Result();

                r.setId(
                rs.getInt("id"));

                r.setStudentId(
                rs.getInt("student_id"));

                r.setExamId(
                rs.getInt("exam_id"));

                r.setScore(
                rs.getInt("score"));

                r.setExamTitle(
                rs.getString("exam_title"));

                r.setSubmittedAt(
                rs.getString("submitted_at"));

                list.add(r);
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return list;
    }

    // TOTAL STUDENTS

    public int getTotalStudents() {

        int count = 0;

        try {

            String query =
            "SELECT COUNT(*) FROM users WHERE role='student'";

            PreparedStatement ps =
            con.prepareStatement(query);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()) {

                count =
                rs.getInt(1);
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return count;
    }

    // TOTAL EXAMS

    public int getTotalExams() {

        int count = 0;

        try {

            String query =
            "SELECT COUNT(*) FROM exams";

            PreparedStatement ps =
            con.prepareStatement(query);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()) {

                count =
                rs.getInt(1);
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return count;
    }

    // TOTAL ATTEMPTS

    public int getTotalAttempts() {

        int count = 0;

        try {

            String query =
            "SELECT COUNT(*) FROM results";

            PreparedStatement ps =
            con.prepareStatement(query);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()) {

                count =
                rs.getInt(1);
            }

        } catch(Exception e) {

            e.printStackTrace();
        }

        return count;
    }
}