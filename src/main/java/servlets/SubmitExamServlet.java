package servlets;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.DBConnection;

@WebServlet("/submitExam")
public class SubmitExamServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req,
            HttpServletResponse res)
            throws ServletException, IOException {

        int studentId =
        Integer.parseInt(
        req.getParameter("studentId"));

        int examId =
        Integer.parseInt(
        req.getParameter("examId"));

        int score = 0;

        int totalQuestions = 0;

        try{

            Connection con =
            DBConnection.getConnection();

            PreparedStatement ps =
            con.prepareStatement(
            "SELECT * FROM questions WHERE exam_id=?");

            ps.setInt(1, examId);

            ResultSet rs =
            ps.executeQuery();

            while(rs.next()){

                totalQuestions++;

                int questionId =
                rs.getInt("id");

                String correctAnswer =
                rs.getString("correct_option");

                String userAnswer =
                req.getParameter(
                "q"+questionId);

                if(userAnswer != null &&
                   userAnswer.equals(
                   correctAnswer)){

                    score++;
                }
            }

            PreparedStatement save =
            con.prepareStatement(
            "INSERT INTO results(student_id,exam_id,score) VALUES(?,?,?)");

            save.setInt(1, studentId);

            save.setInt(2, examId);

            save.setInt(3, score);

            save.executeUpdate();

        }
        catch(Exception e){

            e.printStackTrace();
        }

        res.sendRedirect(
        "student/result.jsp?score="
        + score +
        "&total=" +
        totalQuestions);
    }
}
