<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.example.model.User" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>个人中心 - 濒危动物保护网站</title>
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
            max-width: 800px;
            margin: 0 auto;
        }

        .profile-card {
            background: white;
            border-radius: 10px;
            padding: 40px;
            box-shadow: var(--card-shadow);
        }

        .profile-header {
            text-align: center;
            margin-bottom: 40px;
            padding-bottom: 20px;
            border-bottom: 2px solid #eee;
        }

        .profile-avatar {
            width: 120px;
            height: 120px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            color: white;
            font-size: 3rem;
        }

        .profile-header h2 {
            color: var(--secondary-color);
            margin: 0;
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: var(--secondary-color);
        }

        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--primary-color);
        }

        .form-group input[readonly] {
            background-color: #f5f5f5;
            cursor: not-allowed;
        }

        .btn-submit {
            background-color: var(--primary-color);
            color: white;
            border: none;
            padding: 12px 30px;
            border-radius: 5px;
            font-size: 1rem;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
            width: 100%;
        }

        .btn-submit:hover {
            background-color: var(--secondary-color);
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
            border: 1px solid #c3e6cb;
        }

        .message.error {
            background-color: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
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
            <li><a href="<%= request.getContextPath() %>/app?action=profile">个人中心</a></li>
            <li><a href="<%= request.getContextPath() %>/app/logout">退出</a></li>
        </ul>
    </nav>

    <section>
        <div class="profile-card">
            <div class="profile-header">
                <div class="profile-avatar">
                    <i class="fas fa-user"></i>
                </div>
                <h2>个人中心</h2>
            </div>

            <div id="message" class="message"></div>

            <form id="profile-form">
                <%
                    User user = (User) request.getAttribute("user");
                    if (user == null) {
                        response.sendRedirect(request.getContextPath() + "/app?action=login");
                        return;
                    }
                %>
                <div class="form-group">
                    <label>用户名</label>
                    <input type="text" name="username" value="<%= user.getUsername() %>" readonly>
                </div>

                <div class="form-group">
                    <label>角色</label>
                    <input type="text" value="<%= user.getRole().equals("admin") ? "管理员" : "普通用户" %>" readonly>
                </div>

                <div class="form-group">
                    <label for="realName">姓名</label>
                    <input type="text" id="realName" name="realName" value="<%= user.getRealName() != null ? user.getRealName() : "" %>" placeholder="请输入姓名">
                </div>

                <div class="form-group">
                    <label for="phone">手机号</label>
                    <input type="tel" id="phone" name="phone" value="<%= user.getPhone() != null ? user.getPhone() : "" %>" placeholder="请输入手机号">
                </div>

                <div class="form-group">
                    <label for="email">电子邮箱</label>
                    <input type="email" id="email" name="email" value="<%= user.getEmail() != null ? user.getEmail() : "" %>" placeholder="请输入电子邮箱">
                </div>

                <div class="form-group">
                    <label for="password">新密码（留空则不修改）</label>
                    <input type="password" id="password" name="password" placeholder="请输入新密码">
                </div>

                <div class="form-group">
                    <label for="confirmPassword">确认新密码</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" placeholder="请再次输入新密码">
                </div>

                <button type="submit" class="btn-submit">保存修改</button>
            </form>
        </div>
    </section>

    <script>
        document.getElementById('profile-form').addEventListener('submit', function(e) {
            e.preventDefault();

            const password = document.getElementById('password').value;
            const confirmPassword = document.getElementById('confirmPassword').value;

            // 如果填写了密码，需要验证
            if (password || confirmPassword) {
                if (password.length < 6) {
                    showMessage('密码长度至少6位', 'error');
                    return;
                }
                if (password !== confirmPassword) {
                    showMessage('两次输入的密码不一致', 'error');
                    return;
                }
            }

            const formData = new URLSearchParams();
            formData.append('realName', document.getElementById('realName').value);
            formData.append('phone', document.getElementById('phone').value);
            formData.append('email', document.getElementById('email').value);
            if (password) {
                formData.append('password', password);
            }

            fetch('<%= request.getContextPath() %>/app/profile', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8'
                },
                body: formData.toString()
            })
            .then(response => response.json())
            .then(data => {
                if (data.success) {
                    showMessage(data.message, 'success');
                    document.getElementById('password').value = '';
                    document.getElementById('confirmPassword').value = '';
                } else {
                    showMessage(data.message, 'error');
                }
            })
            .catch(error => {
                showMessage('操作失败: ' + error.message, 'error');
            });
        });

        function showMessage(message, type) {
            const messageDiv = document.getElementById('message');
            messageDiv.textContent = message;
            messageDiv.className = 'message ' + type;
            messageDiv.style.display = 'block';

            setTimeout(() => {
                messageDiv.style.display = 'none';
            }, 3000);
        }
    </script>
</body>
</html>

