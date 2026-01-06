package com.example.controller;

import com.example.dao.AnimalDAO;
import com.example.model.Animal;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.sql.SQLException;
import java.util.List;

/**
 * 动物展示控制器 - 为前端页面提供数据
 */
@WebServlet("/app/animal-introduction")
public class AnimalController extends HttpServlet {
    
    private AnimalDAO animalDAO = new AnimalDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) 
            throws ServletException, IOException {
        try {
            List<Animal> animals = animalDAO.findAll(null);
            request.setAttribute("animals", animals);
            request.getRequestDispatcher("/animal-introduction.jsp").forward(request, response);
        } catch (SQLException e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }
}




