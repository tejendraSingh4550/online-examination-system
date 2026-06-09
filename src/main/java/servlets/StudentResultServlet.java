package servlets;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.ResultDAO;
import models.Result;
import models.User;

@WebServlet("/studentResults")
public class StudentResultServlet
extends HttpServlet {

    protected void doGet(
            HttpServletRequest req,
            HttpServletResponse res)
            throws ServletException, IOException {

        HttpSession session =
        req.getSession();

        User user =
        (User) session.getAttribute("user");

        if(user == null){

            res.sendRedirect("login.jsp");
            return;
        }

        ResultDAO dao =
        new ResultDAO();

        List<Result> results =
        dao.getResultsByStudentId(
        user.getId());

        req.setAttribute(
        "results",
        results);

        req.getRequestDispatcher(
        "student/results.jsp")
        .forward(req, res);
    }
}