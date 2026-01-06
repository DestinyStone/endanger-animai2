package com.example.controller;

import com.example.util.AiUtil;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * AI智能科普问答控制器
 */
@WebServlet("/app/ai-chat")
public class AiChatController extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/ai-chat.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        String question = request.getParameter("question");
        if (question == null || question.trim().isEmpty()) {
            response.getWriter().write("{\"success\":false,\"message\":\"问题不能为空\"}");
            return;
        }

        try {
            // 构建提示词，偏向濒危动物保护主题
            String prompt = buildPrompt(question);
            
            // 调用AI接口
            String answer = AiUtil.send(prompt);
            
            response.getWriter().write("{\"success\":true,\"answer\":\"" + 
                escapeJson(answer) + "\"}");
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("{\"success\":false,\"message\":\"AI服务暂时不可用，请稍后重试\"}");
        }
    }

    /**
     * 构建提示词，确保回答偏向濒危动物保护主题
     */
    private String buildPrompt(String question) {
        StringBuilder prompt = new StringBuilder();
        prompt.append("你是一位专业的濒危动物保护科普专家。请用专业、易懂、友好的方式回答以下问题。");
        prompt.append("回答应该围绕濒危动物保护、生态平衡、生物多样性等主题。");
        prompt.append("如果问题与濒危动物保护相关，请详细解答；如果问题不太相关，请尽量引导到濒危动物保护的话题。");
        prompt.append("回答要准确、科学，同时要通俗易懂，适合普通公众阅读。");
        prompt.append("请用中文回答，回答长度控制在200-500字之间。\n\n");
        prompt.append("问题：").append(question);
        return prompt.toString();
    }

    /**
     * 转义JSON字符串中的特殊字符
     */
    private String escapeJson(String str) {
        if (str == null) {
            return "";
        }
        return str.replace("\\", "\\\\")
                   .replace("\"", "\\\"")
                   .replace("\n", "\\n")
                   .replace("\r", "\\r")
                   .replace("\t", "\\t");
    }
}



