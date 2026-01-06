package com.example.filter;

import java.io.IOException;

import javax.servlet.Filter;
import javax.servlet.FilterChain;
import javax.servlet.ServletException;
import javax.servlet.ServletRequest;
import javax.servlet.ServletResponse;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebFilter("/*")
public class LoginFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {

                HttpServletRequest httpServletRequest = (HttpServletRequest)request;
                HttpServletResponse httpServletResponse = (HttpServletResponse)response;
               String uri =  httpServletRequest.getRequestURI();
               System.out.println("loginFilter : " + uri);
               
               // 排除登录、注册、忘记密码、管理员路径和静态资源
               if(uri.contains("login") || uri.contains("register") || uri.contains("forgot-password") ||
                  uri.startsWith(httpServletRequest.getContextPath() + "/admin") ||
                  uri.endsWith(".css") || uri.endsWith(".js") || uri.endsWith(".jpg") || 
                  uri.endsWith(".png") || uri.endsWith(".gif") || uri.endsWith(".ico")){
                    chain.doFilter(request, response);
               }else{
                    Object user = httpServletRequest.getSession().getAttribute("user");
                    if(user == null){
                         httpServletResponse.sendRedirect(httpServletRequest.getContextPath() + "/login.jsp");
                     }else{
                         chain.doFilter(request, response);
                     }
               }
    }

}
