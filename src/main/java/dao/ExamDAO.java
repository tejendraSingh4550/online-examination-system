package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import models.Question;

public class ExamDAO {

    public List<Question> getQuestionsByExamId(int examId){

        List<Question> list = new ArrayList<>();

        try{

            Connection con =
            DBConnection.getConnection();

            PreparedStatement ps =
            con.prepareStatement(
            "SELECT * FROM questions WHERE exam_id=?");

            ps.setInt(1, examId);

            ResultSet rs = ps.executeQuery();

            while(rs.next()){

                Question q = new Question();

                q.setId(rs.getInt("id"));

                q.setExamId(
                rs.getInt("exam_id"));

                q.setQuestionText(
                rs.getString("question_text"));

                q.setOptionA(
                rs.getString("option_a"));

                q.setOptionB(
                rs.getString("option_b"));

                q.setOptionC(
                rs.getString("option_c"));

                q.setOptionD(
                rs.getString("option_d"));

                q.setCorrectOption(
                rs.getString("correct_option"));

                list.add(q);
            }

        }
        catch(Exception e){

            e.printStackTrace();
        }

        return list;
    }

    // GET EXAM DURATION

    public int getExamDuration(int examId){

        int duration = 0;

        try{

            Connection con =
            DBConnection.getConnection();

            PreparedStatement ps =
            con.prepareStatement(
            "SELECT duration FROM exams WHERE id=?");

            ps.setInt(1, examId);

            ResultSet rs =
            ps.executeQuery();

            if(rs.next()){

                duration =
                rs.getInt("duration");
            }

        }
        catch(Exception e){

            e.printStackTrace();
        }

        return duration;
    }
}