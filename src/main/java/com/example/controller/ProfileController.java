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
 * 个人中心控制器
 */
@WebServlet("/app/profile")
public class ProfileController extends HttpServlet {
    
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // 检查是否已登录
        String username = (String) request.getSession().getAttribute("user");
        if (username == null) {
            response.sendRedirect(request.getContextPath() + "/app?action=login");
            return;
        }
        
        try {
            User user = userDAO.findByUsername(username);
            if (user != null) {
                request.setAttribute("user", user);
            }
            request.getRequestDispatcher("/profile.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");
        
        // 检查是否已登录
        String username = (String) request.getSession().getAttribute("user");
        if (username == null) {
            response.getWriter().write("{\"success\":false,\"message\":\"请先登录\"}");
            return;
        }
        
        try {
            User user = userDAO.findByUsername(username);
            if (user == null) {
                response.getWriter().write("{\"success\":false,\"message\":\"用户不存在\"}");
                return;
            }
            
            // 更新用户信息
            String newPassword = request.getParameter("password");
            if (newPassword != null && !newPassword.trim().isEmpty()) {
                user.setPassword(newPassword);
            }
            
            // 更新个人信息
            user.setRealName(request.getParameter("realName"));
            user.setPhone(request.getParameter("phone"));
            user.setEmail(request.getParameter("email"));
            
            if (userDAO.update(user)) {
                response.getWriter().write("{\"success\":true,\"message\":\"更新成功\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"更新失败\"}");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().write("{\"success\":false,\"message\":\"操作失败: " + e.getMessage() + "\"}");
        }
    }
}


