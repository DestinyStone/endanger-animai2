package com.example.controller;

import com.example.dao.AnnouncementDAO;
import com.example.model.Announcement;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

/**
 * 公告与法制展示控制器
 */
@WebServlet("/app/announcements")
public class AnnouncementController extends HttpServlet {
    
    private AnnouncementDAO announcementDAO = new AnnouncementDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            String keyword = request.getParameter("keyword");
            String type = request.getParameter("type");
            List<Announcement> announcements = announcementDAO.findAll(keyword, type);
            request.setAttribute("announcements", announcements);
            request.setAttribute("keyword", keyword);
            request.setAttribute("type", type);
            request.getRequestDispatcher("/announcements.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}




