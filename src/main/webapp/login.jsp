<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>濒危动物保护网站 - 登录</title>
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
            display: flex;
            flex-direction: column;
            min-height: 100vh;
        }

        header {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            text-align: center;
            padding: 30px 0;
            box-shadow: 0 2px 5px rgba(0,0,0,0.2);
        }

        main {
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
        }

        .login-form {
            background: white;
            border-radius: 10px;
            padding: 40px;
            box-shadow: var(--card-shadow);
            max-width: 400px;
            width: 100%;
        }

        .login-form h2 {
            color: var(--secondary-color);
            margin-top: 0;
            font-size: 2rem;
            position: relative;
            padding-bottom: 15px;
            text-align: center;
        }

        .login-form h2::after {
            content: '';
            position: absolute;
            bottom: 0;
            left: 50%;
            transform: translateX(-50%);
            width: 60px;
            height: 3px;
            background: var(--primary-color);
            border-radius: 2px;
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
        .form-group select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1rem;
            transition: border-color 0.3s;
        }

        .form-group input:focus,
        .form-group select:focus {
            outline: none;
            border-color: var(--primary-color);
        }

        .form-group.password {
            position: relative;
        }

        .form-group.password .toggle-password {
            position: absolute;
            right: 15px;
            top: 12px;
            background: none;
            border: none;
            color: #666;
            cursor: pointer;
            font-size: 1.2rem;
        }

        .form-group.captcha {
            display: flex;
            gap: 15px;
        }

        @media (max-width: 576px) {
            .form-group.captcha {
                flex-direction: column;
            }
        }

        .captcha-input {
            flex: 1;
        }

        .captcha-image {
            width: 100%;
            max-width: 180px;
            height: 50px;
            background-color: #f0f0f0;
            border-radius: 5px;
            display: flex;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            box-shadow: inset 0 0 5px rgba(0,0,0,0.1);
            transition: all 0.3s;
        }

        .captcha-image:hover {
            box-shadow: inset 0 0 10px rgba(0,0,0,0.2);
        }

        .captcha-image canvas {
            width: 100%;
            height: 100%;
        }

        .form-group small {
            display: block;
            color: #f44336;
            margin-top: 5px;
            font-size: 0.85rem;
            display: none;
        }

        .form-group.error small {
            display: block;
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
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-submit:hover {
            background-color: var(--secondary-color);
        }

        .login-actions {
            display: flex;
            flex-direction: column;
            gap: 15px;
            margin-top: 20px;
        }

        .login-actions a {
            text-align: center;
            color: var(--primary-color);
            text-decoration: none;
            padding: 10px;
            border-radius: 5px;
            transition: background-color 0.3s;
            font-weight: 500;
        }

        .login-actions a:hover {
            background-color: rgba(76, 175, 80, 0.1);
        }

        footer {
            background: linear-gradient(135deg, var(--secondary-color), var(--primary-color));
            color: white;
            text-align: center;
            padding: 20px 0;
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

        .animate-shake {
            animation: shake 0.5s cubic-bezier(.36,.07,.19,.97) both;
        }

        @keyframes shake {
            10%, 90% { transform: translateX(-1px); }
            20%, 80% { transform: translateX(2px); }
            30%, 50%, 70% { transform: translateX(-3px); }
            40%, 60% { transform: translateX(3px); }
        }
    </style>
</head>
<body>
    <header>
        <h1>濒危动物保护网站</h1>
        <p>守护自然，共筑未来</p>
    </header>

    <main>
        <div class="login-form">
            <h2>登录账户</h2>
            <form id="login-form" action="<%= request.getContextPath() %>/app/login" method="post">
                <div class="form-group">
                    <label for="username">用户名</label>
                    <input type="text" id="username" name="username" required placeholder="请输入用户名">
                    <small>请输入正确的用户名</small>
                </div>

                <div class="form-group password">
                    <label for="password">密码</label>
                    <input type="password" id="password" name="password" required placeholder="请输入密码">
                    <button type="button" class="toggle-password" aria-label="切换密码可见性">
                        <i class="fas fa-eye-slash"></i>
                    </button>
                    <small>密码长度至少6位</small>
                </div>

                <div class="form-group captcha">
                    <label for="captcha">图形验证码</label>
                    <div class="captcha-input">
                        <input type="text" id="captcha" name="captcha" required placeholder="请输入验证码">
                        <small>验证码错误，请重新输入</small>
                    </div>
                    <div class="captcha-image" id="captcha-container">
                        <canvas id="captcha-canvas" width="180" height="50"></canvas>
                    </div>
                </div>

                <button type="submit" class="btn-submit">
                    <i class="fas fa-sign-in-alt"></i>
                    登录系统
                </button>

                <div class="login-actions">
                    <a href="<%= request.getContextPath() %>/app/register"><i class="fas fa-user-plus"></i> 立即注册</a>
                    <a href="<%= request.getContextPath() %>/app/forgot-password"><i class="fas fa-key"></i> 忘记密码？</a>
                </div>
            </form>
        </div>
    </main>

    <script>
        // 图形验证码相关
        const captchaCanvas = document.getElementById('captcha-canvas');
        const captchaContext = captchaCanvas.getContext('2d');
        const captchaContainer = document.getElementById('captcha-container');
        const captchaInput = document.getElementById('captcha');
        const captchaError = captchaInput.nextElementSibling;

        let currentCaptcha = '';

        // 生成验证码
        function generateCaptcha() {
            const chars = '0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZ';
            currentCaptcha = '';
            for (let i = 0; i < 6; i++) {
                currentCaptcha += chars.charAt(Math.floor(Math.random() * chars.length));
            }

            // 绘制验证码
            const width = captchaCanvas.width;
            const height = captchaCanvas.height;

            // 清空画布
            captchaContext.clearRect(0, 0, width, height);

            // 绘制背景
            const bgColor = `rgb(${Math.floor(Math.random() * 200 + 50)}, ${Math.floor(Math.random() * 200 + 50)}, ${Math.floor(Math.random() * 200 + 50)})`;
            captchaContext.fillStyle = bgColor;
            captchaContext.fillRect(0, 0, width, height);

            // 绘制文字
            for (let i = 0; i < currentCaptcha.length; i++) {
                const char = currentCaptcha.charAt(i);
                captchaContext.font = `bold ${Math.floor(Math.random() * 10 + 20)}px Arial`;
                captchaContext.fillStyle = `rgb(${Math.floor(Math.random() * 100)}, ${Math.floor(Math.random() * 100)}, ${Math.floor(Math.random() * 100)})`;
                captchaContext.textBaseline = 'middle';

                // 随机位置和旋转
                const x = 10 + i * (width / currentCaptcha.length) + Math.random() * 10;
                const y = height / 2 + Math.random() * 10 - 5;
                const rotate = (Math.random() - 0.5) * 0.5; // -0.25 到 0.25 弧度

                captchaContext.save();
                captchaContext.translate(x, y);
                captchaContext.rotate(rotate);
                captchaContext.fillText(char, 0, 0);
                captchaContext.restore();
            }

            // 绘制干扰线
            for (let i = 0; i < 3; i++) {
                captchaContext.strokeStyle = `rgb(${Math.floor(Math.random() * 150)}, ${Math.floor(Math.random() * 150)}, ${Math.floor(Math.random() * 150)})`;
                captchaContext.beginPath();
                captchaContext.moveTo(Math.random() * width, Math.random() * height);
                captchaContext.lineTo(Math.random() * width, Math.random() * height);
                captchaContext.stroke();
            }

            // 绘制干扰点
            for (let i = 0; i < 30; i++) {
                captchaContext.fillStyle = `rgb(${Math.floor(Math.random() * 150)}, ${Math.floor(Math.random() * 150)}, ${Math.floor(Math.random() * 150)})`;
                captchaContext.beginPath();
                captchaContext.arc(Math.random() * width, Math.random() * height, 1, 0, 2 * Math.PI);
                captchaContext.fill();
            }
        }

        // 初始化验证码
        generateCaptcha();

        // 点击刷新验证码
        captchaContainer.addEventListener('click', generateCaptcha);

        // 切换密码可见性
        const togglePassword = document.querySelector('.toggle-password');
        const passwordInput = document.getElementById('password');

        togglePassword.addEventListener('click', function() {
            const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
            passwordInput.setAttribute('type', type);

            // 切换图标
            this.querySelector('i').classList.toggle('fa-eye-slash');
            this.querySelector('i').classList.toggle('fa-eye');
        });

        // 表单提交处理
        const loginForm = document.getElementById('login-form');

        loginForm.addEventListener('submit', function(e) {
            e.preventDefault();

            // 验证用户名
            const usernameInput = document.getElementById('username');
            const usernameError = usernameInput.nextElementSibling;
            if (!usernameInput.value.trim()) {
                usernameInput.classList.add('error');
                usernameError.style.display = 'block';
                usernameInput.focus();
                return;
            } else {
                usernameInput.classList.remove('error');
                usernameError.style.display = 'none';
            }

            // 验证密码
            const passwordError = passwordInput.nextElementSibling;
            if (passwordInput.value.length < 6) {
                passwordInput.classList.add('error');
                passwordError.style.display = 'block';
                passwordInput.focus();
                return;
            } else {
                passwordInput.classList.remove('error');
                passwordError.style.display = 'none';
            }

            // 验证验证码
            if (captchaInput.value.toUpperCase() !== currentCaptcha) {
                captchaInput.classList.add('error', 'animate-shake');
                captchaError.style.display = 'block';

                // 移除动画类，以便下次可以重新触发
                setTimeout(() => {
                    captchaInput.classList.remove('animate-shake');
                }, 500);

                // 刷新验证码
                setTimeout(generateCaptcha, 500);
                return;
            } else {
                captchaInput.classList.remove('error');
                captchaError.style.display = 'none';
            }

            // 显示加载状态
            const submitBtn = this.querySelector('.btn-submit');
            const originalText = submitBtn.innerHTML;
            submitBtn.disabled = true;
            submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> 登录中...';

            // 模拟表单提交
            fetch('<%= request.getContextPath() %>/app/login', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded',
                },
                body: new URLSearchParams({
                    username: usernameInput.value,
                    password: passwordInput.value,
                    captcha: captchaInput.value
                }).toString()
            })
            .then(response => {
                if (response.ok) {
                    return response.text();
                } else {
                    throw new Error('登录失败，请稍后再试');
                }
            })
            .then(data => {
                // 假设返回success表示登录成功
                if (data === 'success' || data === 'admin') {
                    alert('登录成功！');
                    // 如果是管理员，跳转到管理页面
                    if (data === 'admin') {
                        window.location.href = '<%= request.getContextPath() %>/admin/dashboard';
                    } else {
                        window.location.href = '<%= request.getContextPath() %>/app?action=index';
                    }
                } else {
                    throw new Error(data || '用户名或密码错误');
                }
            })
            .catch(error => {
                alert(error.message);
                // 刷新验证码
                generateCaptcha();
            })
            .finally(() => {
                // 恢复按钮状态
                submitBtn.disabled = false;
                submitBtn.innerHTML = originalText;
            });
        });

        // 输入框焦点事件，移除错误状态
        document.querySelectorAll('input').forEach(input => {
            input.addEventListener('focus', function() {
                this.classList.remove('error');
                const errorElement = this.nextElementSibling;
                if (errorElement && errorElement.tagName === 'SMALL') {
                    errorElement.style.display = 'none';
                }
            });
        });
    </script>
</body>
</html>
