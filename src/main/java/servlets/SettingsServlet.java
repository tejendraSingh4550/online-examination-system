package servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import models.User;

@WebServlet("/settings")
public class SettingsServlet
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

        req.getRequestDispatcher(
        "student/settings.jsp")
        .forward(req, res);
    }
}