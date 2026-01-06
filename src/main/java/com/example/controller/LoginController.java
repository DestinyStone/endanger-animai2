package com.example.controller;

import com.example.dao.UserDAO;
import com.example.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/**
 * 登录控制器
 */
@WebServlet("/app/login")
public class LoginController extends HttpServlet {
    
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        try {
            User user = userDAO.findByUsernameAndPassword(username, password);
            if (user != null) {
                // 登录成功，将用户信息存入session
                request.getSession().setAttribute("user", username);
                request.getSession().setAttribute("userRole", user.getRole());
                request.getSession().setAttribute("userId", user.getId());
                if (user.getEmail() != null) {
                    request.getSession().setAttribute("userEmail", user.getEmail());
                }
                
                // 如果是管理员，返回admin标识
                if (user.isAdmin()) {
                    response.getWriter().write("admin");
                } else {
                    response.getWriter().write("success");
                }
            } else {
                // 登录失败
                response.getWriter().write("error");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "登录失败，请稍后重试");
        }
    }
}

