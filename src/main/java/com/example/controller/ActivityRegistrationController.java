package com.example.controller;

import com.example.dao.ActivityRegistrationDAO;
import com.example.model.ActivityRegistration;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/**
 * 活动报名控制器
 */
@WebServlet("/app/activity-register")
public class ActivityRegistrationController extends HttpServlet {
    
    private ActivityRegistrationDAO registrationDAO = new ActivityRegistrationDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");
        
        String activityIdStr = request.getParameter("activityId");
        String name = request.getParameter("name");
        String phone = request.getParameter("phone");
        String email = request.getParameter("email");
        
        Integer userId = null;
        if (request.getSession().getAttribute("userId") != null) {
            userId = (Integer) request.getSession().getAttribute("userId");
        }

        try {
            if (activityIdStr == null || activityIdStr.trim().isEmpty()) {
                response.getWriter().write("{\"success\":false,\"message\":\"活动ID不能为空\"}");
                return;
            }
            
            int activityId = Integer.parseInt(activityIdStr);
            
            // 检查是否已报名
            if (registrationDAO.exists(activityId, email)) {
                response.getWriter().write("{\"success\":false,\"message\":\"您已经报名过此活动\"}");
                return;
            }
            
            ActivityRegistration registration = new ActivityRegistration();
            registration.setActivityId(activityId);
            registration.setUserId(userId);
            registration.setName(name);
            registration.setPhone(phone);
            registration.setEmail(email);
            
            boolean success = registrationDAO.insert(registration);
            
            if (success) {
                response.getWriter().write("{\"success\":true,\"message\":\"报名成功\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"报名失败，请稍后重试\"}");
            }
        } catch (NumberFormatException e) {
            response.getWriter().write("{\"success\":false,\"message\":\"活动ID格式错误\"}");
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().write("{\"success\":false,\"message\":\"报名失败，请稍后重试\"}");
        }
    }
}



