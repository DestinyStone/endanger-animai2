<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.example.model.Comment" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>评论区 - 濒危动物保护网站</title>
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
            max-width: 1000px;
            margin: 0 auto;
        }

        .comment-form {
            background: white;
            border-radius: 10px;
            padding: 30px;
            margin-bottom: 30px;
            box-shadow: var(--card-shadow);
        }

        .comment-form textarea {
            width: 100%;
            padding: 15px;
            border: 1px solid #ddd;
            border-radius: 5px;
            min-height: 100px;
            font-size: 1rem;
            margin-bottom: 15px;
        }

        .btn-submit {
            background-color: var(--primary-color);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 1rem;
        }

        .comment-list {
            display: flex;
            flex-direction: column;
            gap: 20px;
        }

        .comment-item {
            background: white;
            border-radius: 10px;
            padding: 20px;
            box-shadow: var(--card-shadow);
        }

        .comment-header {
            display: flex;
            justify-content: space-between;
            margin-bottom: 10px;
        }

        .comment-author {
            font-weight: bold;
            color: var(--secondary-color);
        }

        .comment-time {
            color: #999;
            font-size: 0.9rem;
        }

        .comment-content {
            margin-bottom: 15px;
        }

        .comment-reply-btn {
            background: none;
            border: none;
            color: var(--primary-color);
            cursor: pointer;
            font-size: 0.9rem;
        }

        .comment-replies {
            margin-left: 40px;
            margin-top: 15px;
            padding-left: 20px;
            border-left: 2px solid #eee;
        }

        .reply-form {
            margin-top: 15px;
            display: none;
        }

        .message {
            padding: 15px;
            border-radius: 5px;
            margin-bottom: 20px;
            display: none;
        }

        .message.success {
            background-color: #d4edda;
            color: #155724;
        }

        .message.error {
            background-color: #f8d7da;
            color: #721c24;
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
        <h2>评论区</h2>

        <div id="message" class="message"></div>

        <% if (session.getAttribute("user") != null) { %>
        <div class="comment-form">
            <h3>发表评论</h3>
            <form id="comment-form">
                <textarea id="comment-content" name="content" placeholder="请输入您的评论..." required></textarea>
                <button type="submit" class="btn-submit">发表评论</button>
            </form>
        </div>
        <% } else { %>
        <div class="comment-form" style="text-align: center; padding: 40px;">
            <p>请先<a href="app?action=login">登录</a>后再发表评论</p>
        </div>
        <% } %>

        <div class="comment-list">
            <%
                List<Comment> comments = (List<Comment>) request.getAttribute("comments");
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
                if (comments != null && !comments.isEmpty()) {
                    for (Comment comment : comments) {
            %>
            <div class="comment-item" data-comment-id="<%= comment.getId() %>">
                <div class="comment-header">
                    <span class="comment-author">
                        <%= comment.getRealName() != null && !comment.getRealName().isEmpty()
                            ? comment.getRealName()
                            : (comment.getUsername() != null ? comment.getUsername() : "匿名用户") %>
                    </span>
                    <span class="comment-time"><%= sdf.format(comment.getCreateTime()) %></span>
                </div>
                <div class="comment-content"><%= comment.getContent() %></div>
                <% if (session.getAttribute("user") != null) { %>
                <button class="comment-reply-btn" onclick="showReplyForm(<%= comment.getId() %>)">回复</button>
                <% } %>

                <div id="reply-form-<%= comment.getId() %>" class="reply-form">
                    <textarea placeholder="请输入回复..." required 
                              style="width: 100%; padding: 12px; border: 2px solid #e0e0e0; border-radius: 8px; 
                                     font-size: 0.95rem; font-family: inherit; resize: vertical; 
                                     transition: border-color 0.3s, box-shadow 0.3s; 
                                     background-color: #fafafa; min-height: 80px; margin-bottom: 10px;"></textarea>
                    <style>
                        .reply-form textarea:focus {
                            outline: none;
                            border-color: var(--primary-color);
                            box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
                            background-color: white;
                        }
                        .reply-form textarea::placeholder {
                            color: #999;
                            font-style: italic;
                        }
                    </style>
                    <button type="button" onclick="submitReply(<%= comment.getId() %>)" class="btn-submit" style="margin-top: 10px;">提交回复</button>
                </div>

                <% if (comment.getReplies() != null && !comment.getReplies().isEmpty()) { %>
                <div class="comment-replies">
                    <% for (Comment reply : comment.getReplies()) { %>
                    <div class="comment-item" style="margin-bottom: 15px;">
                        <div class="comment-header">
                            <span class="comment-author">
                                <%= reply.getRealName() != null && !reply.getRealName().isEmpty()
                                    ? reply.getRealName()
                                    : (reply.getUsername() != null ? reply.getUsername() : "匿名用户") %>
                            </span>
                            <span class="comment-time"><%= sdf.format(reply.getCreateTime()) %></span>
                        </div>
                        <div class="comment-content"><%= reply.getContent() %></div>
                    </div>
                    <% } %>
                </div>
                <% } %>
            </div>
            <%
                    }
                } else {
            %>
            <div class="comment-item" style="text-align: center; padding: 40px;">
                <p style="color: #999;">暂无评论</p>
            </div>
            <% } %>
        </div>
    </section>

    <script>
        <% if (session.getAttribute("user") != null) { %>
        document.getElementById('comment-form').addEventListener('submit', function(e) {
            e.preventDefault();
            const content = document.getElementById('comment-content').value;

            fetch('<%= request.getContextPath() %>/app/comments', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: new URLSearchParams({ content: content }).toString()
            })
            .then(response => response.json())
            .then(data => {
                const messageDiv = document.getElementById('message');
                if (data.success) {
                    messageDiv.className = 'message success';
                    messageDiv.textContent = data.message;
                    messageDiv.style.display = 'block';
                    document.getElementById('comment-content').value = '';
                    setTimeout(() => {
                        location.reload();
                    }, 1500);
                } else {
                    messageDiv.className = 'message error';
                    messageDiv.textContent = data.message;
                    messageDiv.style.display = 'block';
                }
            });
        });

        function showReplyForm(commentId) {
            const form = document.getElementById('reply-form-' + commentId);
            form.style.display = form.style.display === 'none' ? 'block' : 'none';
        }

        function submitReply(parentId) {
            const form = document.getElementById('reply-form-' + parentId);
            const textarea = form.querySelector('textarea');
            const content = textarea.value;

            if (!content.trim()) {
                alert('请输入回复内容');
                return;
            }

            fetch('<%= request.getContextPath() %>/app/comments', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: new URLSearchParams({
                    content: content,
                    parentId: parentId
                }).toString()
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    alert(data.message);
                    location.reload();
                } else {
                    alert(data.message);
                }
            });
        }
        <% } %>
    </script>
</body>
</html>

