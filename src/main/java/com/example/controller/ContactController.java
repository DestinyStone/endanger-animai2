package com.example.controller;

import com.example.dao.ContactDAO;
import com.example.model.Contact;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;

/**
 * 联系表单控制器
 */
@WebServlet("/app/contact")
public class ContactController extends HttpServlet {
    
    private ContactDAO contactDAO = new ContactDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/html;charset=UTF-8");
        
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String subject = request.getParameter("subject");
        String message = request.getParameter("message");

        try {
            Contact contact = new Contact(name, email, subject, message);
            boolean success = contactDAO.insert(contact);
            
            if (success) {
                response.getWriter().write("success");
            } else {
                response.getWriter().write("提交失败，请稍后重试");
            }
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR, "提交失败，请稍后重试");
        }
    }
}




