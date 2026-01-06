package com.example.controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * 页面控制器 - 处理页面跳转
 */
@WebServlet("/app")
public class PageController extends HttpServlet {
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        // 获取请求URI
        String requestURI = request.getRequestURI();
        
        // 跳过对静态资源的处理（如图片、CSS、JS）
        if (requestURI.endsWith(".jpg") || requestURI.endsWith(".png") || 
            requestURI.endsWith(".css") || requestURI.endsWith(".js")) {
            return; // 直接返回，让服务器处理静态资源
        }
        
        String action = request.getParameter("action");
        if (action == null) {
            action = "index";
        }
        
        // 转发到对应的JSP页面
        String forwardPath;
        switch (action) {
            case "index":
                forwardPath = "/index.jsp";
                break;
            case "animal-introduction":
                // 转发到AnimalController处理
                request.getRequestDispatcher("/app/animal-introduction").forward(request, response);
                return;
            case "participate-action":
                // 转发到FundraisingController处理
                request.getRequestDispatcher("/app/participate-action").forward(request, response);
                return;
            case "contact-us":
                forwardPath = "/contact-us.jsp";
                break;
            case "login":
                forwardPath = "/login.jsp";
                break;
            case "register":
                forwardPath = "/register.jsp";
                break;
            case "forgot-password":
                // 转发到ForgotPasswordController处理
                request.getRequestDispatcher("/app/forgot-password").forward(request, response);
                return;
            case "announcements":
                // 转发到AnnouncementController处理
                request.getRequestDispatcher("/app/announcements").forward(request, response);
                return;
            case "profile":
                // 转发到ProfileController处理
                request.getRequestDispatcher("/app/profile").forward(request, response);
                return;
            case "comments":
                // 转发到CommentController处理
                request.getRequestDispatcher("/app/comments").forward(request, response);
                return;
            default:
                forwardPath = "/index.jsp";
        }
        
        request.getRequestDispatcher(forwardPath).forward(request, response);
    }
}

