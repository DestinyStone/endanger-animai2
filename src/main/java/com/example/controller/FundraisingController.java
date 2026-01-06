package com.example.controller;

import com.example.dao.FundraisingActivityDAO;
import com.example.dao.SpecialActivityDAO;
import com.example.dao.ActivityRegistrationDAO;
import com.example.model.FundraisingActivity;
import com.example.model.SpecialActivity;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

/**
 * 参与行动控制器 - 为前端页面提供数据
 */
@WebServlet("/app/participate-action")
public class FundraisingController extends HttpServlet {
    
    private FundraisingActivityDAO fundraisingDAO = new FundraisingActivityDAO();
    private SpecialActivityDAO specialActivityDAO = new SpecialActivityDAO();
    private ActivityRegistrationDAO registrationDAO = new ActivityRegistrationDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            List<FundraisingActivity> fundraisingActivities = fundraisingDAO.findAll(null);
            List<SpecialActivity> specialActivities = specialActivityDAO.findAll(null);
            request.setAttribute("activities", fundraisingActivities);
            request.setAttribute("specialActivities", specialActivities);
            
            // 检查用户已报名的活动
            Integer userId = (Integer) request.getSession().getAttribute("userId");
            if (userId != null) {
                java.util.Set<Integer> registeredActivityIds = new java.util.HashSet<>();
                for (SpecialActivity activity : specialActivities) {
                    try {
                        if (registrationDAO.existsByUserId(activity.getId(), userId)) {
                            registeredActivityIds.add(activity.getId());
                        }
                    } catch (SQLException e) {
                        // 忽略错误
                    }
                }
                request.setAttribute("registeredActivityIds", registeredActivityIds);
            }
            
            request.getRequestDispatcher("/participate-action.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}




