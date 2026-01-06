<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.example.model.Announcement" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>动物保护法制与公告 - 濒危动物保护网站</title>
    <style>
        :root {
            --primary-color: #4CAF50;
            --secondary-color: #2E7D32;
            --text-color: #333;
            --light-bg: #f9f9f9;
            --card-shadow: 0 4px 8px rgba(0,0,0,0.1);
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            color: var(--text-color);
            background-color: var(--light-bg);
            line-height: 1.6;
        }

        header {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            text-align: center;
            padding: 30px 0;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }

        nav {
            background-color: var(--secondary-color);
            color: white;
            position: sticky;
            top: 0;
            z-index: 100;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        nav ul {
            list-style-type: none;
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
        }

        nav ul li {
            margin: 0;
        }

        nav ul li a {
            color: white;
            text-decoration: none;
            display: block;
            padding: 15px 20px;
            transition: background-color 0.3s;
        }

        nav ul li a:hover {
            background-color: rgba(255,255,255,0.1);
        }

        section {
            padding: 40px 20px;
            max-width: 1200px;
            margin: 0 auto;
        }

        h2 {
            color: var(--secondary-color);
            text-align: center;
            margin-bottom: 40px;
            font-size: 2.5rem;
            position: relative;
        }

        h2::after {
            content: '';
            position: absolute;
            bottom: -10px;
            left: 50%;
            transform: translateX(-50%);
            width: 80px;
            height: 4px;
            background: var(--primary-color);
            border-radius: 2px;
        }

        .search-box {
            background: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 30px;
            box-shadow: var(--card-shadow);
            display: flex;
            gap: 10px;
            flex-wrap: wrap;
        }

        .search-box input,
        .search-box select {
            flex: 1;
            min-width: 200px;
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1rem;
        }

        .search-box button {
            background-color: var(--primary-color);
            color: white;
            border: none;
            padding: 10px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1rem;
        }

        .search-box button:hover {
            background-color: var(--secondary-color);
        }

        .announcements-container {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .announcement-card {
            background: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: var(--card-shadow);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .announcement-card:hover {
            transform: translateY(-3px);
            box-shadow: 0 8px 16px rgba(0,0,0,0.15);
        }

        .announcement-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 15px;
            flex-wrap: wrap;
            gap: 10px;
        }

        .announcement-title {
            color: var(--secondary-color);
            font-size: 1.5rem;
            margin: 0;
            flex: 1;
        }

        .announcement-badge {
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: bold;
        }

        .badge-announcement {
            background-color: #2196F3;
            color: white;
        }

        .badge-law {
            background-color: #FF9800;
            color: white;
        }

        .announcement-meta {
            display: flex;
            gap: 20px;
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 15px;
            flex-wrap: wrap;
        }

        .announcement-content {
            color: #555;
            line-height: 1.8;
            margin-top: 15px;
        }

        footer {
            background: linear-gradient(135deg, var(--secondary-color), var(--primary-color));
            color: white;
            text-align: center;
            padding: 20px 0;
            margin-top: 40px;
        }

        .footer-content {
            max-width: 800px;
            margin: 0 auto;
        }

        .footer-links {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-bottom: 15px;
        }

        .footer-links a {
            color: white;
            text-decoration: none;
            transition: color 0.3s;
        }

        .footer-links a:hover {
            color: #ddd;
        }
    </style>
</head>
<body>
    <header>
        <h1>濒危动物保护网站</h1>
        <p>守护自然，共筑未来</p>
    </header>
    <nav>
        <ul>
            <li><a href="<%= request.getContextPath() %>/app?action=index">首页</a></li>
            <li><a href="<%= request.getContextPath() %>/app?action=animal-introduction">动物介绍</a></li>
            <li><a href="<%= request.getContextPath() %>/app?action=animal-introduction">濒危动物知识科普</a></li>
            <li><a href="<%= request.getContextPath() %>/app?action=announcements">动物保护法制与公告</a></li>
            <li><a href="<%= request.getContextPath() %>/app?action=participate-action">参与行动</a></li>
            <li><a href="<%= request.getContextPath() %>/app?action=contact-us">联系我们</a></li>
            <li><a href="<%= request.getContextPath() %>/app/comments">评论区</a></li>
            <li><a href="<%= request.getContextPath() %>/app/ai-chat">智能科普问答</a></li>
            <% if (session.getAttribute("user") != null) { %>
            <li><a href="<%= request.getContextPath() %>/app?action=profile">个人中心</a></li>
            <li><a href="<%= request.getContextPath() %>/app/logout">退出</a></li>
            <% } else { %>
            <li><a href="<%= request.getContextPath() %>/app?action=login">登录</a></li>
            <% } %>
        </ul>
    </nav>

    <section>
        <h2>动物保护法制与公告</h2>

        <div class="search-box">
            <form method="get" action="app/announcements" style="display: flex; width: 100%; gap: 10px; flex-wrap: wrap;">
                <input type="text" name="keyword" placeholder="搜索标题或内容..." value="${keyword}">
                <select name="type">
                    <option value="">全部类型</option>
                    <option value="announcement" ${type == 'announcement' ? 'selected' : ''}>公告</option>
                    <option value="law" ${type == 'law' ? 'selected' : ''}>法制</option>
                </select>
                <button type="submit"><i class="fas fa-search"></i> 搜索</button>
            </form>
        </div>

        <div class="announcements-container">
            <%
                List<Announcement> announcements = (List<Announcement>) request.getAttribute("announcements");
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
                if (announcements != null && !announcements.isEmpty()) {
                    for (Announcement announcement : announcements) {
                        if (!"published".equals(announcement.getStatus())) continue;
            %>
            <div class="announcement-card">
                <div class="announcement-header">
                    <h3 class="announcement-title"><%= announcement.getTitle() %></h3>
                    <span class="announcement-badge badge-<%= "law".equals(announcement.getType()) ? "law" : "announcement" %>">
                        <%= "law".equals(announcement.getType()) ? "法制" : "公告" %>
                    </span>
                </div>
                <div class="announcement-meta">
                    <span><i class="fas fa-user"></i> <%= announcement.getAuthor() != null ? announcement.getAuthor() : "管理员" %></span>
                    <span><i class="fas fa-clock"></i> <%= announcement.getPublishTime() != null ? sdf.format(announcement.getPublishTime()) : "" %></span>
                </div>
                <div class="announcement-content">
                    <%= announcement.getContent() != null ? announcement.getContent().replace("\n", "<br>") : "" %>
                </div>
            </div>
            <%
                    }
                } else {
            %>
            <div class="announcement-card" style="text-align: center; padding: 60px 20px;">
                <p style="color: #999; font-size: 1.2rem;">暂无公告或法制信息</p>
            </div>
            <% } %>
        </div>
    </section>

    <footer>
        <div class="footer-content">
            <div class="footer-links">
                <a href="app?action=about-us">关于我们</a>
                <a href="app?action=contact-us">联系方式</a>
                <a href="app?action=privacy-policy">隐私政策</a>
                <a href="app?action=terms-of-service">服务条款</a>
            </div>
            <p>&copy; 2025 濒危动物保护网站. 保留所有权利.</p>
            <p>携手保护濒危动物，共建美好家园</p>
        </div>
    </footer>
</body>
</html>


