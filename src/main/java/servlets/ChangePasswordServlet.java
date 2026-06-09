package servlets;

import java.io.IOException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import dao.UserDAO;
import models.User;

@WebServlet("/changePassword")
public class ChangePasswordServlet
extends HttpServlet {

    protected void doPost(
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

        String currentPassword =
        req.getParameter("currentPassword");

        String newPassword =
        req.getParameter("newPassword");

        String confirmPassword =
        req.getParameter("confirmPassword");

        // CHECK CURRENT PASSWORD

        if(!user.getPassword()
            .equals(currentPassword)){

            res.getWriter().println(
            "Current Password Incorrect");

            return;
        }

        // CHECK NEW PASSWORD MATCH

        if(!newPassword
            .equals(confirmPassword)){

            res.getWriter().println(
            "Passwords Do Not Match");

            return;
        }

        // UPDATE PASSWORD

        UserDAO dao =
        new UserDAO();

        dao.updatePassword(
        user.getId(),
        newPassword);

        // UPDATE SESSION

        user.setPassword(
        newPassword);

        session.setAttribute(
        "user",
        user);

        // REDIRECT

        res.sendRedirect(
        "student/settings.jsp");
    }
}