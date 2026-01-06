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
 * 密码找回控制器
 */
@WebServlet("/app/forgot-password")
public class ForgotPasswordController extends HttpServlet {
    
    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.getRequestDispatcher("/forgot-password.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");
        
        String step = request.getParameter("step");
        
        try {
            if ("1".equals(step)) {
                // 第一步：验证邮箱
                String email = request.getParameter("email");
                if (email == null || email.trim().isEmpty()) {
                    response.getWriter().write("{\"success\":false,\"message\":\"请输入邮箱地址\"}");
                    return;
                }
                
                User user = userDAO.findByEmail(email);
                if (user == null) {
                    response.getWriter().write("{\"success\":false,\"message\":\"该邮箱未注册\"}");
                    return;
                }
                
                // 返回成功，前端会显示验证码输入框
                response.getWriter().write("{\"success\":true,\"message\":\"请输入验证码和新密码\"}");
            } else if ("2".equals(step)) {
                // 第二步：验证验证码并重置密码
                String email = request.getParameter("email");
                String verifyCode = request.getParameter("verifyCode");
                String newPassword = request.getParameter("newPassword");
                
                if (email == null || email.trim().isEmpty()) {
                    response.getWriter().write("{\"success\":false,\"message\":\"邮箱不能为空\"}");
                    return;
                }
                
                if (verifyCode == null || !"123456".equals(verifyCode)) {
                    response.getWriter().write("{\"success\":false,\"message\":\"验证码错误，请输入 123456\"}");
                    return;
                }
                
                if (newPassword == null || newPassword.trim().length() < 6) {
                    response.getWriter().write("{\"success\":false,\"message\":\"新密码长度至少6位\"}");
                    return;
                }
                
                User user = userDAO.findByEmail(email);
                if (user == null) {
                    response.getWriter().write("{\"success\":false,\"message\":\"用户不存在\"}");
                    return;
                }
                
                // 更新密码
                user.setPassword(newPassword);
                if (userDAO.update(user)) {
                    response.getWriter().write("{\"success\":true,\"message\":\"密码重置成功，即将跳转到登录页面\"}");
                } else {
                    response.getWriter().write("{\"success\":false,\"message\":\"密码重置失败，请稍后重试\"}");
                }
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"无效的请求\"}");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().write("{\"success\":false,\"message\":\"操作失败，请稍后重试\"}");
        }
    }
}

