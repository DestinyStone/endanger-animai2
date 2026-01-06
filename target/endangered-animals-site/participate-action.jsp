<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>濒危动物保护网站 - 参与行动</title>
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

        .hero-banner {
            background: linear-gradient(rgba(46, 125, 50, 0.8), rgba(76, 175, 80, 0.9)),
                        url('<%= request.getContextPath() %>/images/conservation-banner.jpg');
            background-size: cover;
            background-position: center;
            color: white;
            text-align: center;
            padding: 80px 20px;
            margin-bottom: 60px;
            border-radius: 10px;
            box-shadow: var(--card-shadow);
        }

        .hero-banner h3 {
            font-size: 2rem;
            margin-bottom: 20px;
        }

        .hero-banner p {
            max-width: 800px;
            margin: 0 auto 30px;
            font-size: 1.1rem;
        }

        .btn-primary {
            background-color: white;
            color: var(--secondary-color);
            border: none;
            padding: 12px 30px;
            border-radius: 5px;
            font-size: 1rem;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .btn-primary:hover {
            background-color: #f0f0f0;
            transform: translateY(-2px);
        }

        .ways-to-help {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 30px;
            margin-bottom: 60px;
        }

        .help-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: var(--card-shadow);
            transition: transform 0.3s, box-shadow 0.3s;
            display: flex;
            flex-direction: column;
            height: 100%;
        }

        .help-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--card-hover);
        }

        .help-icon {
            background-color: var(--accent-color);
            color: white;
            text-align: center;
            padding: 20px;
        }

        .help-icon i {
            font-size: 3rem;
        }

        .help-content {
            padding: 20px;
            flex-grow: 1;
        }

        .help-content h3 {
            color: var(--secondary-color);
            margin-top: 0;
            margin-bottom: 15px;
        }

        .upcoming-events {
            margin-bottom: 60px;
        }

        .event {
            background: white;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: var(--card-shadow);
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
        }

        .event-date {
            background-color: var(--primary-color);
            color: white;
            border-radius: 5px;
            padding: 10px 15px;
            text-align: center;
            min-width: 80px;
        }

        .event-month {
            font-size: 1.2rem;
            font-weight: bold;
        }

        .event-day {
            font-size: 1.8rem;
            font-weight: bold;
        }

        .event-info {
            flex-grow: 1;
        }

        .event-title {
            color: var(--secondary-color);
            margin-top: 0;
            margin-bottom: 10px;
        }

        .event-location {
            color: #666;
            margin-bottom: 10px;
        }

        .event-location i {
            margin-right: 5px;
        }

        .donation-form {
            background: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: var(--card-shadow);
            max-width: 600px;
            margin: 0 auto;
        }

        .donation-form h3 {
            color: var(--secondary-color);
            text-align: center;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
        }

        .form-group input,
        .form-group select {
            width: 100%;
            padding: 10px;
            border: 1px solid #ccc;
            border-radius: 5px;
            font-size: 1rem;
        }

        .amount-options {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            margin-bottom: 20px;
        }

        .amount-btn {
            background-color: #f0f0f0;
            border: 2px solid #f0f0f0;
            padding: 10px 15px;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .amount-btn:hover,
        .amount-btn.active {
            background-color: var(--accent-color);
            border-color: var(--secondary-color);
            color: white;
        }

        .custom-amount {
            margin-top: 10px;
        }

        .donation-frequency {
            display: flex;
            gap: 20px;
            margin-bottom: 20px;
        }

        .donation-frequency label {
            display: flex;
            align-items: center;
            cursor: pointer;
        }

        .donation-frequency input {
            margin-right: 5px;
        }

        .btn-donate {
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

        .btn-donate:hover {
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

        @media (max-width: 768px) {
            h2 {
                font-size: 2rem;
            }

            .hero-banner h3 {
                font-size: 1.5rem;
            }

            .event {
                flex-direction: column;
            }

            .event-date {
                max-width: 120px;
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
        <div class="hero-banner">
            <h3>每一个行动都能改变未来</h3>
            <p>加入我们，一起为濒危动物创造更美好的明天。您的支持将直接帮助保护濒危物种及其栖息地。</p>
            <a href="#donation" class="btn-primary">立即捐赠</a>
        </div>

        <div class="ways-to-help">
            <div class="help-card">
                <div class="help-icon">
                    <i class="fas fa-heart"></i>
                </div>
                <div class="help-content">
                    <h3>资金捐赠</h3>
                    <p>您的捐款将用于支持野生动物保护项目、栖息地恢复和反盗猎行动，为濒危动物提供直接帮助。</p>
                </div>
            </div>

            <div class="help-card">
                <div class="help-icon">
                    <i class="fas fa-hands-helping"></i>
                </div>
                <div class="help-content">
                    <h3>成为志愿者</h3>
                    <p>参与实地保护工作、教育活动或办公室支持，用您的时间和技能为动物保护贡献力量。</p>
                </div>
            </div>

            <div class="help-card">
                <div class="help-icon">
                    <i class="fas fa-bullhorn"></i>
                </div>
                <div class="help-content">
                    <h3>宣传教育</h3>
                    <p>通过社交媒体、线下活动等方式，向身边的人宣传濒危动物保护的重要性，提高公众意识。</p>
                </div>
            </div>

            <div class="help-card">
                <div class="help-icon">
                    <i class="fas fa-paw"></i>
                </div>
                <div class="help-content">
                    <h3>领养动物</h3>
                    <p>象征性领养濒危动物，您的支持将用于该物种的保护和研究，同时获得领养证书和定期更新。</p>
                </div>
            </div>

            <div class="help-card">
                <div class="help-icon">
                    <i class="fas fa-tree"></i>
                </div>
                <div class="help-content">
                    <h3>栖息地保护</h3>
                    <p>参与植树造林、清理污染等活动，帮助恢复和保护濒危动物的自然栖息地。</p>
                </div>
            </div>

            <div class="help-card">
                <div class="help-icon">
                    <i class="fas fa-book"></i>
                </div>
                <div class="help-content">
                    <h3>科研支持</h3>
                    <p>支持濒危物种的科学研究工作，帮助科学家了解动物需求，制定更有效的保护策略。</p>
                </div>
            </div>
        </div>

        <%@ page import="java.util.*, com.example.model.FundraisingActivity" %>
        <%@ page import="java.text.SimpleDateFormat" %>
        <%
            List<FundraisingActivity> activities = (List<FundraisingActivity>) request.getAttribute("activities");
            if (activities != null && !activities.isEmpty()) {
        %>
        <div class="upcoming-events" style="margin-bottom: 60px;">
            <h2>募捐活动</h2>
            <%
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                for (FundraisingActivity activity : activities) {
                    if (!"active".equals(activity.getStatus())) continue;
                    double progress = activity.getProgress();
            %>
            <div class="event">
                <div class="event-info" style="width: 100%;">
                    <h3 class="event-title"><%= activity.getActivityName() %></h3>
                    <p><%= activity.getDescription() != null ? activity.getDescription() : "" %></p>
                    <div style="margin: 15px 0;">
                        <div style="display: flex; justify-content: space-between; margin-bottom: 5px;">
                            <span>目标金额: ¥<%= String.format("%.2f", activity.getTargetAmount().doubleValue()) %></span>
                            <span>当前金额: ¥<%= String.format("%.2f", activity.getCurrentAmount().doubleValue()) %></span>
                            <span>支持人数: <%= activity.getSupportCount() %></span>
                        </div>
                        <div style="background: #e0e0e0; height: 20px; border-radius: 10px; overflow: hidden;">
                            <div style="background: #4CAF50; height: 100%; width: <%= progress %>%"></div>
                        </div>
                        <div style="text-align: right; margin-top: 5px; color: #666;">
                            进度: <%= String.format("%.1f", progress) %>%
                        </div>
                    </div>
                </div>
            </div>
            <%
                }
            %>
        </div>
        <% } %>

        <div class="upcoming-events">
            <h2>专题活动</h2>
            <%@ page import="java.util.*, com.example.model.SpecialActivity" %>
            <%
                List<SpecialActivity> specialActivities = (List<SpecialActivity>) request.getAttribute("specialActivities");
                SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
                SimpleDateFormat monthFormat = new SimpleDateFormat("M月");
                SimpleDateFormat dayFormat = new SimpleDateFormat("d");
                if (specialActivities != null && !specialActivities.isEmpty()) {
                    for (SpecialActivity activity : specialActivities) {
                        if (!"active".equals(activity.getStatus())) continue;
                        String month = "";
                        String day = "";
                        if (activity.getStartDate() != null) {
                            month = monthFormat.format(activity.getStartDate());
                            day = dayFormat.format(activity.getStartDate());
                        }
            %>
            <div class="event" data-activity-id="<%= activity.getId() %>">
                <div class="event-date">
                    <div class="event-month"><%= month %></div>
                    <div class="event-day"><%= day %></div>
                </div>
                <div class="event-info">
                    <h3 class="event-title"><%= activity.getActivityName() %></h3>
                    <% if (activity.getLocation() != null && !activity.getLocation().isEmpty()) { %>
                    <p class="event-location"><i class="fas fa-map-marker-alt"></i> <%= activity.getLocation() %></p>
                    <% } %>
                    <p><%= activity.getDescription() != null ? activity.getDescription() : "" %></p>
                    <%
                        java.util.Set<Integer> registeredActivityIds = (java.util.Set<Integer>) request.getAttribute("registeredActivityIds");
                        boolean isRegistered = registeredActivityIds != null && registeredActivityIds.contains(activity.getId());
                    %>
                    <button class="btn-primary register-btn" data-activity-id="<%= activity.getId() %>"
                            style="font-size: 0.9rem; padding: 8px 15px; border: none; cursor: pointer; <%= isRegistered ? "background-color: #999; cursor: not-allowed;" : "" %>"
                            <%= isRegistered ? "disabled" : "" %>>
                        <%= isRegistered ? "已报名" : "我要报名" %>
                    </button>
                </div>
            </div>
            <%
                    }
                } else {
            %>
            <p style="text-align: center; padding: 40px; color: #999;">暂无专题活动</p>
            <% } %>
        </div>

        <div id="donation" class="donation-form">
    <h3>支持我们的保护工作</h3>
    <form id="donation-form" action="app/donation" method="post">
        <div class="form-group">
            <label>选择募捐活动</label>
            <select id="activityId" name="activityId" required>
                <option value="">请选择募捐活动</option>
                <% if (activities != null && !activities.isEmpty()) {
                    for (FundraisingActivity activity : activities) {
                        if (!"active".equals(activity.getStatus())) continue;
                %>
                <option value="<%= activity.getId() %>"><%= activity.getActivityName() %></option>
                <% }
                } %>
            </select>
        </div>

        <div class="form-group">
            <label for="name">您的姓名</label>
            <input type="text" id="name" name="name" required>
            <small class="error-message">请输入您的姓名</small>
        </div>

        <div class="form-group">
            <label for="email">电子邮箱</label>
            <input type="email" id="email" name="email" required>
            <small class="error-message">请输入有效的电子邮箱</small>
        </div>

        <div class="form-group">
            <label>捐赠金额</label>
            <div class="amount-options">
                <button type="button" class="amount-btn active" data-amount="50">¥50</button>
                <button type="button" class="amount-btn" data-amount="100">¥100</button>
                <button type="button" class="amount-btn" data-amount="200">¥200</button>
                <button type="button" class="amount-btn" data-amount="500">¥500</button>
                <button type="button" class="amount-btn" data-amount="1000">¥1000</button>
            </div>
            <div class="custom-amount">
                <label for="custom-amount">自定义金额</label>
                <input type="number" id="custom-amount" name="custom-amount" min="1">
                <small class="error-message">请输入有效的金额</small>
            </div>
        </div>

        <div class="form-group">
            <label for="message">留言（可选）</label>
            <textarea id="message" name="message" rows="4" placeholder="请输入您的留言，分享您对濒危动物保护的想法和支持..."
                      style="width: 100%; padding: 15px; border: 2px solid #e0e0e0; border-radius: 8px; font-size: 1rem;
                             font-family: inherit; resize: vertical; transition: border-color 0.3s, box-shadow 0.3s;
                             background-color: #fafafa; min-height: 100px;"></textarea>
            <style>
                #message:focus {
                    outline: none;
                    border-color: var(--primary-color);
                    box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
                    background-color: white;
                }
                #message::placeholder {
                    color: #999;
                    font-style: italic;
                }
            </style>
        </div>

        <button type="submit" class="btn-donate">确认捐赠</button>
    </form>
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
        // // 金额选择按钮交互
        // document.querySelectorAll('.amount-btn').forEach(btn => {
        //     btn.addEventListener('click', function() {
        //         // 移除所有按钮的active状态
        //         document.querySelectorAll('.amount-btn').forEach(b => b.classList.remove('active'));
        //         // 添加当前按钮的active状态
        //         this.classList.add('active');
        //         // 清空自定义金额
        //         document.getElementById('custom-amount').value = '';
        //     });
        // });

        // // 自定义金额输入时，移除按钮选择
        // document.getElementById('custom-amount').addEventListener('input', function() {
        //     if (this.value) {
        //         document.querySelectorAll('.amount-btn').forEach(b => b.classList.remove('active'));
        //     }
        // });

        // // 平滑滚动
        // document.querySelectorAll('a[href^="#"]').forEach(anchor => {
        //     anchor.addEventListener('click', function (e) {
        //         e.preventDefault();
        //         document.querySelector(this.getAttribute('href')).scrollIntoView({
        //             behavior: 'smooth'
        //         });
        //     });
        // });


        // 金额选择按钮交互
        document.querySelectorAll('.amount-btn').forEach(btn => {
            btn.addEventListener('click', function() {
                // 移除所有按钮的active状态
                document.querySelectorAll('.amount-btn').forEach(b => b.classList.remove('active'));
                // 添加当前按钮的active状态
                this.classList.add('active');
                // 清空自定义金额
                document.getElementById('custom-amount').value = '';
                // 隐藏错误信息
                hideError(document.getElementById('custom-amount'));
            });
        });

        // 自定义金额输入时，移除按钮选择
        document.getElementById('custom-amount').addEventListener('input', function() {
            if (this.value) {
                document.querySelectorAll('.amount-btn').forEach(b => b.classList.remove('active'));
                // 隐藏错误信息
                hideError(this);
            }
        });

        // 显示错误信息
        function showError(input, message) {
            const formGroup = input.parentElement;
            const errorElement = formGroup.querySelector('.error-message');
            if (errorElement) {
                errorElement.textContent = message;
                errorElement.style.display = 'block';
            }
            input.classList.add('error');
        }

        // 隐藏错误信息
        function hideError(input) {
            const formGroup = input.parentElement;
            const errorElement = formGroup.querySelector('.error-message');
            if (errorElement) {
                errorElement.style.display = 'none';
            }
            input.classList.remove('error');
        }

        // 获取选中的捐赠金额
        function getSelectedAmount() {
            const activeBtn = document.querySelector('.amount-btn.active');
            if (activeBtn) {
                return activeBtn.getAttribute('data-amount');
            }

            const customAmount = document.getElementById('custom-amount').value;
            if (customAmount) {
                return customAmount;
            }

            return null;
        }

        // 表单提交处理
        document.getElementById('donation-form').addEventListener('submit', function(e) {
            e.preventDefault();

            let isValid = true;

            // 验证姓名
            const nameInput = document.getElementById('name');
            if (!nameInput.value.trim()) {
                showError(nameInput, '请输入您的姓名');
                isValid = false;
            } else {
                hideError(nameInput);
            }

            // 验证邮箱
            const emailInput = document.getElementById('email');
            const emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
            if (!emailRegex.test(emailInput.value)) {
                showError(emailInput, '请输入有效的电子邮箱');
                isValid = false;
            } else {
                hideError(emailInput);
            }

            // 验证活动选择
            const activityIdInput = document.getElementById('activityId');
            if (!activityIdInput.value) {
                showError(activityIdInput, '请选择募捐活动');
                isValid = false;
            } else {
                hideError(activityIdInput);
            }

            // 验证金额
            const amount = getSelectedAmount();
            if (!amount) {
                showError(document.getElementById('custom-amount'), '请选择或输入捐赠金额');
                isValid = false;
            } else {
                hideError(document.getElementById('custom-amount'));
            }

            if (!isValid) return;

            // 显示加载状态
            const submitBtn = this.querySelector('.btn-donate');
            const originalText = submitBtn.innerHTML;
            submitBtn.disabled = true;
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> 处理中...';

            // 准备表单数据
            const formData = new URLSearchParams();
            formData.append('activityId', activityIdInput.value);
            formData.append('name', nameInput.value);
            formData.append('email', emailInput.value);
            formData.append('amount', amount);
            formData.append('message', document.getElementById('message').value || '');

            // 提交表单数据
            fetch('app/donation', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: formData.toString()
            })
            .then(response => {
                if (response.ok) {
                    return response.text();
                } else {
                    throw new Error('捐赠处理失败，请稍后再试');
                }
            })
            .then(data => {
               if (data === 'success') {
                    // 捐赠成功
                    alert('感谢您的捐赠！您的支持对濒危动物保护至关重要。');
                    this.reset();
                    document.querySelectorAll('.amount-btn')[0].classList.add('active');
                    location.reload();
                } else {
                    // 捐赠失败
                    throw new Error(data || '捐赠处理失败，请检查您的输入');
                }
            })
            .catch(error => {
                alert(error.message);
            })
            .finally(() => {
                // 恢复按钮状态
                submitBtn.disabled = false;
                submitBtn.innerHTML = originalText;
            });
        });

        // 自动填充用户信息
        <% if (session.getAttribute("user") != null) {
            try {
                com.example.dao.UserDAO userDAO = new com.example.dao.UserDAO();
                com.example.model.User currentUser = userDAO.findByUsername((String)session.getAttribute("user"));
                if (currentUser != null) {
        %>
        const userInfo = {
            name: '<%= currentUser.getRealName() != null ? currentUser.getRealName() : "" %>',
            phone: '<%= currentUser.getPhone() != null ? currentUser.getPhone() : "" %>',
            email: '<%= currentUser.getEmail() != null ? currentUser.getEmail() : "" %>'
        };

        // 填充捐赠表单
        if (userInfo.name) document.getElementById('name').value = userInfo.name;
        if (userInfo.email) document.getElementById('email').value = userInfo.email;

        // 填充报名表单
        function fillRegistrationForm(nameInput, phoneInput, emailInput) {
            if (userInfo.name) nameInput.value = userInfo.name;
            if (userInfo.phone) phoneInput.value = userInfo.phone;
            if (userInfo.email) emailInput.value = userInfo.email;
        }
        <% }
            } catch (Exception e) {}
        } %>

        // 活动报名功能
        document.querySelectorAll('.register-btn').forEach(btn => {
            btn.addEventListener('click', function() {
                const activityId = this.getAttribute('data-activity-id');
                showRegistrationModal(activityId);
            });
        });

        function showRegistrationModal(activityId) {
            const modal = document.getElementById('registrationModal');
            if (!modal) {
                createRegistrationModal();
            }
            document.getElementById('registrationActivityId').value = activityId;
            document.getElementById('registrationModal').style.display = 'block';
        }

        function createRegistrationModal() {
            const modal = document.createElement('div');
            modal.id = 'registrationModal';
            modal.className = 'modal';
            modal.innerHTML = `
                <div class="modal-content" style="max-width: 500px;">
                    <h2>活动报名</h2>
                    <form id="registration-form">
                        <input type="hidden" id="registrationActivityId" name="activityId">
                        <div class="form-group">
                            <label>姓名</label>
                            <input type="text" id="regName" name="name" required>
                        </div>
                        <div class="form-group">
                            <label>手机号</label>
                            <input type="tel" id="regPhone" name="phone" required>
                        </div>
                        <div class="form-group">
                            <label>电子邮箱</label>
                            <input type="email" id="regEmail" name="email" required>
                        </div>
                        <div style="text-align: right; margin-top: 20px;">
                            <button type="button" class="btn btn-secondary" onclick="closeRegistrationModal()">取消</button>
                            <button type="submit" class="btn btn-primary">确认报名</button>
                        </div>
                    </form>
                </div>
            `;
            document.body.appendChild(modal);

            <% if (session.getAttribute("user") != null) { %>
            // 自动填充
            fillRegistrationForm(
                document.getElementById('regName'),
                document.getElementById('regPhone'),
                document.getElementById('regEmail')
            );
            <% } %>

            document.getElementById('registration-form').addEventListener('submit', function(e) {
                e.preventDefault();
                const formData = new URLSearchParams();
                formData.append('activityId', document.getElementById('registrationActivityId').value);
                formData.append('name', document.getElementById('regName').value);
                formData.append('phone', document.getElementById('regPhone').value);
                formData.append('email', document.getElementById('regEmail').value);

                fetch('app/activity-register', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: formData.toString()
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        alert('报名成功！');
                        closeRegistrationModal();
                        // 更新按钮状态
                        const activityId = document.getElementById('registrationActivityId').value;
                        const btn = document.querySelector(`.register-btn[data-activity-id="${activityId}"]`);
                        if (btn) {
                            btn.textContent = '已报名';
                            btn.disabled = true;
                            btn.style.backgroundColor = '#999';
                            btn.style.cursor = 'not-allowed';
                        }
                        // 刷新页面以更新状态
                        setTimeout(() => {
                            location.reload();
                        }, 1000);
                    } else {
                        alert(data.message || '报名失败');
                    }
                })
                .catch(error => {
                    alert('报名失败，请稍后重试');
                });
            });
        }

        function closeRegistrationModal() {
            document.getElementById('registrationModal').style.display = 'none';
        }

        // 模态框样式
        const style = document.createElement('style');
        style.textContent = `
            .modal { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); }
            .modal-content { background: white; margin: 50px auto; padding: 30px; border-radius: 8px; }
            .btn { padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; margin-left: 10px; }
            .btn-primary { background: #4CAF50; color: white; }
            .btn-secondary { background: #757575; color: white; }
        `;
        document.head.appendChild(style);

        // 平滑滚动
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth'
                    });
                }
            });
        });

    </script>
</body>
</html>
