package com.example.controller;

import com.example.dao.CommentDAO;
import com.example.model.Comment;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

/**
 * 评论控制器
 */
@WebServlet("/app/comments")
public class CommentController extends HttpServlet {
    
    private CommentDAO commentDAO = new CommentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            List<Comment> comments = commentDAO.findApprovedComments();
            request.setAttribute("comments", comments);
            request.getRequestDispatcher("/comments.jsp").forward(request, response);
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
        Integer userId = (Integer) request.getSession().getAttribute("userId");
        if (userId == null) {
            response.getWriter().write("{\"success\":false,\"message\":\"请先登录\"}");
            return;
        }
        
        String content = request.getParameter("content");
        String parentIdStr = request.getParameter("parentId");
        
        try {
            Comment comment = new Comment();
            comment.setUserId(userId);
            comment.setContent(content);
            comment.setStatus("pending"); // 待审核
            
            if (parentIdStr != null && !parentIdStr.trim().isEmpty()) {
                comment.setParentId(Integer.parseInt(parentIdStr));
            }
            
            boolean success = commentDAO.insert(comment);
            
            if (success) {
                response.getWriter().write("{\"success\":true,\"message\":\"评论已提交，等待审核\"}");
            } else {
                response.getWriter().write("{\"success\":false,\"message\":\"评论提交失败\"}");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.getWriter().write("{\"success\":false,\"message\":\"评论提交失败，请稍后重试\"}");
        }
    }
}



