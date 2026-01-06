package com.example.controller;

import com.example.dao.FundraisingSupportDAO;
import com.example.model.FundraisingSupport;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;

/**
 * 捐赠控制器 - 支持募捐活动捐赠
 */
@WebServlet("/app/donation")
public class DonationController extends HttpServlet {
    
    private FundraisingSupportDAO supportDAO = new FundraisingSupportDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        String activityIdStr = request.getParameter("activityId");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String amountStr = request.getParameter("amount");
        String message = request.getParameter("message");

        try {
            if (activityIdStr == null || activityIdStr.trim().isEmpty()) {
                response.getWriter().write("请选择募捐活动");
                return;
            }
            
            int activityId = Integer.parseInt(activityIdStr);
            BigDecimal amount = new BigDecimal(amountStr);
            
            FundraisingSupport support = new FundraisingSupport();
            support.setActivityId(activityId);
            support.setSupporterName(name);
            support.setSupporterEmail(email);
            support.setAmount(amount);
            support.setMessage(message);
            
            boolean success = supportDAO.insert(support);
            
            if (success) {
                response.getWriter().write("success");
            } else {
                response.getWriter().write("捐赠失败，请稍后重试");
            }
        } catch (NumberFormatException e) {
            response.getWriter().write("金额或活动ID格式错误");
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "捐赠失败，请稍后重试");
        }
    }
}




