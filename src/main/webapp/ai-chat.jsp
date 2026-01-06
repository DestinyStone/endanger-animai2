<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>智能科普问答 - 濒危动物保护网站</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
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

        .chat-container {
            background: white;
            border-radius: 10px;
            padding: 30px;
            box-shadow: var(--card-shadow);
            margin-bottom: 30px;
        }

        .chat-header {
            text-align: center;
            margin-bottom: 30px;
            padding-bottom: 20px;
            border-bottom: 2px solid var(--light-bg);
        }

        .chat-header h2 {
            color: var(--secondary-color);
            margin: 0 0 10px 0;
        }

        .chat-header p {
            color: #666;
            margin: 0;
        }

        .chat-messages {
            max-height: 500px;
            overflow-y: auto;
            margin-bottom: 20px;
            padding: 20px;
            background: var(--light-bg);
            border-radius: 8px;
            min-height: 300px;
        }

        .message {
            margin-bottom: 20px;
            display: flex;
            align-items: flex-start;
            gap: 15px;
        }

        .message.user {
            flex-direction: row-reverse;
        }

        .message-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 20px;
            flex-shrink: 0;
        }

        .message.user .message-avatar {
            background: var(--primary-color);
            color: white;
        }

        .message.ai .message-avatar {
            background: var(--secondary-color);
            color: white;
        }

        .message-content {
            flex: 1;
            padding: 15px 20px;
            border-radius: 10px;
            max-width: 70%;
            word-wrap: break-word;
        }

        .message.user .message-content {
            background: var(--primary-color);
            color: white;
            border-top-right-radius: 0;
        }

        .message.ai .message-content {
            background: white;
            color: var(--text-color);
            border: 1px solid #e0e0e0;
            border-top-left-radius: 0;
        }

        .message-time {
            font-size: 12px;
            color: #999;
            margin-top: 5px;
        }

        .chat-input-container {
            display: flex;
            gap: 10px;
        }

        .chat-input {
            flex: 1;
            padding: 15px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 1rem;
            font-family: inherit;
            resize: none;
            transition: border-color 0.3s, box-shadow 0.3s;
        }

        .chat-input:focus {
            outline: none;
            border-color: var(--primary-color);
            box-shadow: 0 0 0 3px rgba(76, 175, 80, 0.1);
        }

        .btn-send {
            background-color: var(--primary-color);
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s;
            white-space: nowrap;
        }

        .btn-send:hover:not(:disabled) {
            background-color: var(--secondary-color);
        }

        .btn-send:disabled {
            background-color: #ccc;
            cursor: not-allowed;
        }

        .quick-questions {
            margin-top: 20px;
            padding-top: 20px;
            border-top: 1px solid #e0e0e0;
        }

        .quick-questions h3 {
            font-size: 1rem;
            color: #666;
            margin-bottom: 15px;
        }

        .quick-question-btn {
            display: inline-block;
            padding: 8px 15px;
            margin: 5px;
            background: var(--light-bg);
            border: 1px solid #e0e0e0;
            border-radius: 20px;
            cursor: pointer;
            font-size: 0.9rem;
            color: var(--text-color);
            transition: all 0.3s;
        }

        .quick-question-btn:hover {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }

        .loading {
            display: inline-block;
            width: 20px;
            height: 20px;
            border: 3px solid rgba(255,255,255,.3);
            border-radius: 50%;
            border-top-color: white;
            animation: spin 1s ease-in-out infinite;
        }

        @keyframes spin {
            to { transform: rotate(360deg); }
        }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #999;
        }

        .empty-state i {
            font-size: 48px;
            margin-bottom: 20px;
            opacity: 0.3;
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
        <div class="chat-container">
            <div class="chat-header">
                <h2><i class="fas fa-robot"></i> 智能科普问答</h2>
                <p>我是您的濒危动物保护科普助手，有什么问题尽管问我吧！</p>
            </div>

            <div class="chat-messages" id="chatMessages">
                <div class="empty-state">
                    <i class="fas fa-comments"></i>
                    <p>还没有对话，开始提问吧！</p>
                </div>
            </div>

            <div class="chat-input-container">
                <textarea class="chat-input" id="questionInput" rows="2"
                          placeholder="请输入您的问题，例如：大熊猫为什么是濒危动物？"></textarea>
                <button class="btn-send" id="sendBtn" onclick="sendQuestion()">
                    <i class="fas fa-paper-plane"></i> 发送
                </button>
            </div>

            <div class="quick-questions">
                <h3><i class="fas fa-lightbulb"></i> 常见问题：</h3>
                <button class="quick-question-btn" onclick="askQuestion('什么是濒危动物？')">什么是濒危动物？</button>
                <button class="quick-question-btn" onclick="askQuestion('大熊猫的保护现状如何？')">大熊猫的保护现状如何？</button>
                <button class="quick-question-btn" onclick="askQuestion('如何保护濒危动物？')">如何保护濒危动物？</button>
                <button class="quick-question-btn" onclick="askQuestion('濒危动物对生态系统有什么重要性？')">濒危动物对生态系统有什么重要性？</button>
                <button class="quick-question-btn" onclick="askQuestion('目前全球有多少种濒危动物？')">目前全球有多少种濒危动物？</button>
            </div>
        </div>
    </section>

    <script>
        function askQuestion(question) {
            document.getElementById('questionInput').value = question;
            sendQuestion();
        }

        function sendQuestion() {
            const input = document.getElementById('questionInput');
            const question = input.value.trim();

            if (!question) {
                alert('请输入您的问题');
                return;
            }

            // 添加用户消息
            addMessage('user', question);
            input.value = '';

            // 禁用发送按钮
            const sendBtn = document.getElementById('sendBtn');
            sendBtn.disabled = true;
            sendBtn.innerHTML = '<div class="loading"></div> 思考中...';

            // 发送请求
            const formData = new URLSearchParams();
            formData.append('question', question);

            fetch('<%= request.getContextPath() %>/app/ai-chat', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8'
                },
                body: formData.toString()
            })
            .then(response => response.json())
            .then(data => {
                sendBtn.disabled = false;
                sendBtn.innerHTML = '<i class="fas fa-paper-plane"></i> 发送';

                if (data.success) {
                    addMessage('ai', data.answer);
                } else {
                    addMessage('ai', '抱歉，我暂时无法回答您的问题。请稍后再试。');
                }
            })
            .catch(error => {
                sendBtn.disabled = false;
                sendBtn.innerHTML = '<i class="fas fa-paper-plane"></i> 发送';
                addMessage('ai', '抱歉，发生了错误。请稍后再试。');
                console.error('Error:', error);
            });
        }

        function addMessage(type, content) {
            const messagesDiv = document.getElementById('chatMessages');

            // 如果是第一条消息，移除空状态
            if (messagesDiv.querySelector('.empty-state')) {
                messagesDiv.innerHTML = '';
            }

            const messageDiv = document.createElement('div');
            messageDiv.className = 'message ' + type;

            const avatar = document.createElement('div');
            avatar.className = 'message-avatar';
            avatar.innerHTML = type === 'user' ? '<i class="fas fa-user"></i>' : '<i class="fas fa-robot"></i>';

            const contentDiv = document.createElement('div');
            contentDiv.className = 'message-content';
            contentDiv.innerHTML = content.replace(/\n/g, '<br>');

            const timeDiv = document.createElement('div');
            timeDiv.className = 'message-time';
            timeDiv.textContent = new Date().toLocaleTimeString('zh-CN', {
                hour: '2-digit',
                minute: '2-digit'
            });

            contentDiv.appendChild(timeDiv);
            messageDiv.appendChild(avatar);
            messageDiv.appendChild(contentDiv);
            messagesDiv.appendChild(messageDiv);

            // 滚动到底部
            messagesDiv.scrollTop = messagesDiv.scrollHeight;
        }

        // 支持回车发送（Shift+Enter换行）
        document.getElementById('questionInput').addEventListener('keydown', function(e) {
            if (e.key === 'Enter' && !e.shiftKey) {
                e.preventDefault();
                sendQuestion();
            }
        });
    </script>
</body>
</html>

