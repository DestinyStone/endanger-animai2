<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <!-- 替换成支持 fab 的新版 CDN -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>濒危动物保护网站 - 联系我们</title>
    <style>
        :root {
            --primary-color: #4CAF50;
            --secondary-color: #2E7D32;
            --accent-color: #81C784;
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

        .contact-container {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 40px;
            margin-bottom: 40px;
        }

        @media (max-width: 768px) {
            .contact-container {
                grid-template-columns: 1fr;
            }
        }

        .contact-info {
            background: white;
            border-radius: 10px;
            padding: 40px;
            box-shadow: var(--card-shadow);
        }

        .info-item {
            display: flex;
            align-items: center;
            margin-bottom: 30px;
        }

        .info-icon {
            width: 50px;
            height: 50px;
            background-color: var(--accent-color);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-right: 20px;
        }

        .info-text h3 {
            color: var(--secondary-color);
            margin-top: 0;
            margin-bottom: 5px;
        }

        .info-text p {
            margin: 0;
        }

        .social-links {
            margin-top: 40px;
        }

        .social-links h3 {
            color: var(--secondary-color);
            margin-top: 0;
            margin-bottom: 20px;
        }

        .social-icons {
            display: flex;
            gap: 15px;
        }

        .social-icon {
            width: 40px;
            height: 40px;
            background-color: var(--accent-color);
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: background-color 0.3s;
        }

        .social-icon:hover {
            background-color: var(--secondary-color);
        }

        .contact-form {
            background: white;
            border-radius: 10px;
            padding: 40px;
            box-shadow: var(--card-shadow);
        }

        .form-group {
            margin-bottom: 25px;
        }

        .form-group label {
            display: block;
            margin-bottom: 10px;
            font-weight: bold;
            color: var(--secondary-color);
        }

        .form-group input,
        .form-group textarea {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }

        .form-group input:focus,
        .form-group textarea:focus {
            outline: none;
            border-color: var(--primary-color);
        }

        .form-group textarea {
            min-height: 150px;
            resize: vertical;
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
        <h2>联系我们</h2>
        <p>如果你有任何问题、建议或想要参与我们的保护行动，请通过以下方式与我们联系。我们期待听到你的声音！</p>

        <div class="contact-container">
            <div class="contact-info">
                <h3>联系方式</h3>

                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-map-marker-alt"></i>
                    </div>
                    <div class="info-text">
                        <h3>地址</h3>
                        <p>北京市海淀区中关村南大街5号</p>
                    </div>
                </div>

                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-phone"></i>
                    </div>
                    <div class="info-text">
                        <h3>电话</h3>
                        <p>+86 10 8888 8888</p>
                    </div>
                </div>

                <div class="info-item">
                    <div class="info-icon">
                        <i class="fas fa-envelope"></i>
                    </div>
                    <div class="info-text">
                        <h3>邮箱</h3>
                        <p>contact@endangeredanimals.org</p>
                    </div>
                </div>

                <div class="social-links">
                    <h3>关注我们</h3>
                    <div class="social-icons">
                        <a href="#" class="social-icon"><i class="fab fa-weibo"></i></a>
                        <a href="#" class="social-icon"><i class="fab fa-weixin"></i></a>
                        <a href="#" class="social-icon"><i class="fab fa-instagram"></i></a>
                        <a href="#" class="social-icon"><i class="fab fa-twitter"></i></a>
                    </div>
                </div>
            </div>

            <div class="contact-form">
                <h3>发送消息</h3>
                <form action="app/contact" method="post">
                    <div class="form-group">
                        <label for="name">姓名</label>
                        <input type="text" id="name" name="name" required>
                    </div>

                    <div class="form-group">
                        <label for="email">邮箱</label>
                        <input type="email" id="email" name="email" required>
                    </div>

                    <div class="form-group">
                        <label for="subject">主题</label>
                        <input type="text" id="subject" name="subject" required>
                    </div>

                    <div class="form-group">
                        <label for="message">留言</label>
                        <textarea id="message" name="message" rows="5" required></textarea>
                    </div>

                    <button type="submit" class="btn-submit">发送消息</button>
                </form>
            </div>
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

    <script>
       document.querySelector('form').addEventListener('submit', function(e) {
    e.preventDefault();

    const formData = new FormData(this);

   const params = new URLSearchParams();
for (const [key, value] of formData.entries()) {
    params.append(key, value);
}


    fetch('app/contact', {
        method: 'POST',
         headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
        body: params.toString()
    })
    .then(response => {
        if (response.ok) {
            alert('感谢您的留言！我们将尽快回复您。');
            this.reset();
        } else {
            throw new Error('提交失败，请重试');
        }
    })
    .catch(error => {
        alert(error.message);
    });
});
        // 页面滚动时导航栏样式变化
        window.addEventListener('scroll', function() {
            const nav = document.querySelector('nav');
            if (window.scrollY > 50) {
                nav.classList.add('shadow-lg');
            } else {
                nav.classList.remove('shadow-lg');
            }
        });
    </script>
</body>
</html>
