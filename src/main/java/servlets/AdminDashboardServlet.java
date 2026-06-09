package servlets;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import dao.ResultDAO;
import models.Result;

@WebServlet("/adminDashboard")
public class AdminDashboardServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req,
            HttpServletResponse res)
            throws ServletException, IOException {

        ResultDAO dao = new ResultDAO();

        int totalStudents =
        dao.getTotalStudents();

        int totalExams =
        dao.getTotalExams();

        int totalAttempts =
        dao.getTotalAttempts();

        List<Result> results =
        dao.getAllResults();

        req.setAttribute(
        "totalStudents",
        totalStudents);

        req.setAttribute(
        "totalExams",
        totalExams);

        req.setAttribute(
        "totalAttempts",
        totalAttempts);

        req.setAttribute(
        "results",
        results);

        req.getRequestDispatcher(
        "admin/dashboard.jsp")
        .forward(req, res);
    }
}