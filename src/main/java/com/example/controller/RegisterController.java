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
 * 注册控制器
 */
@WebServlet("/app/register")
public class RegisterController extends HttpServlet {
    
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String realName = request.getParameter("realName");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");

        try {
            // 检查用户是否已存在
            User existingUser = userDAO.findByUsername(username);
            if (existingUser != null) {
                response.getWriter().write("用户已存在！");
                return;
            }
            
            // 检查邮箱是否已被使用
            User existingEmail = userDAO.findByEmail(email);
            if (existingEmail != null) {
                response.getWriter().write("该邮箱已被注册！");
                return;
            }

            // 创建新用户
            User newUser = new User(username, password);
            newUser.setRealName(realName);
            newUser.setPhone(phone);
            newUser.setEmail(email);
            boolean success = userDAO.insert(newUser);
            
            if (success) {
                response.getWriter().write("success");
            } else {
                response.getWriter().write("注册失败，请稍后重试");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "注册失败，请稍后重试");
        }
    }
}




