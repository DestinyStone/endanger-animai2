<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>濒危动物保护网站 - 动物介绍</title>
    <style>
        :root {
            --primary-color: #4CAF50;
            --secondary-color: #2E7D32;
            --text-color: #333;
            --light-bg: #f9f9f9;
            --card-shadow: 0 4px 8px rgba(0,0,0,0.1);
            --card-hover: 0 8px 16px rgba(0,0,0,0.2);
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

        .animals-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 30px;
        }

        .animal-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: var(--card-shadow);
            transition: transform 0.3s, box-shadow 0.3s;
            display: flex;
            flex-direction: column;
            height: 100%;
        }

        .animal-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--card-hover);
        }

        .animal-image {
            height: 220px;
            overflow: hidden;
            position: relative;
        }

        .animal-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            transition: transform 0.5s;
        }

        .animal-card:hover .animal-image img {
            transform: scale(1.1);
        }

        .animal-info {
            padding: 20px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .animal-name {
            color: var(--secondary-color);
            margin-top: 0;
            margin-bottom: 10px;
            font-size: 1.8rem;
        }

        .animal-scientific {
            font-style: italic;
            color: #666;
            margin-bottom: 15px;
            font-size: 1rem;
        }

        .animal-description {
            margin-bottom: 20px;
            flex-grow: 1;
        }

        .animal-stats {
            display: flex;
            justify-content: space-between;
            margin-bottom: 15px;
            color: #666;
            font-size: 0.9rem;
        }

        .animal-status {
            padding: 5px 10px;
            border-radius: 5px;
            font-weight: bold;
            text-align: center;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-size: 0.9rem;
        }

        .status-critical { background-color: #FF5252; color: white; }
        .status-endangered { background-color: #FF9800; color: white; }
        .status-vulnerable { background-color: #FFC107; color: #333; }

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

        @media (max-width: 768px) {
            h2 {
                font-size: 2rem;
            }

            .animals-container {
                grid-template-columns: 1fr;
            }

            nav ul li a {
                padding: 10px 15px;
            }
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
        <h2>濒危动物介绍</h2>
        <div class="animals-container">
            <%@ page import="java.util.*, com.example.model.Animal" %>
            <%
                List<Animal> animals = (List<Animal>) request.getAttribute("animals");
                if (animals != null && !animals.isEmpty()) {
                    for (Animal animal : animals) {
                        String statusClass = "status-endangered";
                        if ("极危".equals(animal.getStatus())) {
                            statusClass = "status-critical";
                        } else if ("易危".equals(animal.getStatus())) {
                            statusClass = "status-vulnerable";
                        }
                        String imageUrl = animal.getImageUrl();
                        if (imageUrl == null || imageUrl.isEmpty()) {
                            imageUrl = request.getContextPath() + "/images/panda.jpg";
                        } else if (!imageUrl.startsWith("http") && !imageUrl.startsWith("/")) {
                            imageUrl = request.getContextPath() + "/" + imageUrl;
                        } else if (!imageUrl.startsWith("http")) {
                            imageUrl = request.getContextPath() + imageUrl;
                        }
            %>
            <div class="animal-card">
                <div class="animal-image">
                    <img src="<%= imageUrl %>" alt="<%= animal.getAnimalName() %>">
                </div>
                <div class="animal-info">
                    <h3 class="animal-name"><%= animal.getAnimalName() %></h3>
                    <% if (animal.getScientificName() != null && !animal.getScientificName().isEmpty()) { %>
                    <p class="animal-scientific"><%= animal.getScientificName() %></p>
                    <% } %>
                    <% if (animal.getHabitat() != null && !animal.getHabitat().isEmpty()) { %>
                    <div class="animal-stats">
                        <span>栖息地：<%= animal.getHabitat() %></span>
                    </div>
                    <% } %>
                    <% if (animal.getDescription() != null && !animal.getDescription().isEmpty()) { %>
                    <p class="animal-description"><%= animal.getDescription() %></p>
                    <% } %>
                    <% if (animal.getStatus() != null && !animal.getStatus().isEmpty()) { %>
                    <div class="animal-status <%= statusClass %>"><%= animal.getStatus() %></div>
                    <% } %>
                </div>
            </div>
            <%
                    }
                } else {
            %>
            <p style="text-align: center; padding: 40px;">暂无动物数据</p>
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
