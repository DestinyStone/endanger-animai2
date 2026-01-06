<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>密码找回 - 濒危动物保护网站</title>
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

        .forgot-form {
            background: white;
            border-radius: 10px;
            padding: 40px;
            box-shadow: var(--card-shadow);
            max-width: 400px;
            width: 100%;
        }

        .forgot-form h2 {
            color: var(--secondary-color);
            margin-top: 0;
            font-size: 2rem;
            position: relative;
            padding-bottom: 15px;
            text-align: center;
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

        .form-group input {
            width: 100%;
            padding: 12px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1rem;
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
            width: 100%;
        }

        .btn-submit:hover {
            background-color: var(--secondary-color);
        }

        .back-link {
            text-align: center;
            margin-top: 20px;
        }

        .back-link a {
            color: var(--primary-color);
            text-decoration: none;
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

        .form-group.hidden {
            display: none;
        }

        .form-group.password {
            position: relative;
        }

        .form-group.password .toggle-password {
            position: absolute;
            right: 15px;
            top: 42px;
            background: none;
            border: none;
            color: #666;
            cursor: pointer;
            font-size: 1.2rem;
        }

        .step-indicator {
            text-align: center;
            margin-bottom: 20px;
            color: #666;
            font-size: 0.9rem;
        }
    </style>
</head>
<body>
    <header>
        <h1>濒危动物保护网站</h1>
        <p>守护自然，共筑未来</p>
    </header>

    <main>
        <div class="forgot-form">
            <h2>密码找回</h2>
            <div id="message" class="message"></div>
            <div class="step-indicator" id="stepIndicator">步骤 1/2：验证邮箱</div>
            <form id="forgot-form">
                <input type="hidden" id="step" value="1">
                <input type="hidden" id="userEmail" value="">

                <!-- 第一步：输入邮箱 -->
                <div class="form-group" id="emailGroup">
                    <label for="email">电子邮箱</label>
                    <input type="email" id="email" name="email" required placeholder="请输入注册时的邮箱">
                </div>

                <!-- 第二步：验证码和新密码（初始隐藏） -->
                <div class="form-group hidden" id="verifyCodeGroup">
                    <label for="verifyCode">验证码</label>
                    <input type="text" id="verifyCode" name="verifyCode" placeholder="请输入验证码（固定验证码：123456）">
                </div>

                <div class="form-group password hidden" id="newPasswordGroup">
                    <label for="newPassword">新密码</label>
                    <input type="password" id="newPassword" name="newPassword" placeholder="请输入新密码（至少6位）">
                    <button type="button" class="toggle-password" aria-label="切换密码可见性">
                        <i class="fas fa-eye-slash"></i>
                    </button>
                </div>

                <div class="form-group password hidden" id="confirmPasswordGroup">
                    <label for="confirmPassword">确认新密码</label>
                    <input type="password" id="confirmPassword" name="confirmPassword" placeholder="请再次输入新密码">
                    <button type="button" class="toggle-password" aria-label="切换密码可见性">
                        <i class="fas fa-eye-slash"></i>
                    </button>
                </div>

                <button type="submit" class="btn-submit" id="submitBtn">发送验证码</button>

                <div class="back-link">
                    <a href="<%= request.getContextPath() %>/app?action=login">返回登录</a>
                </div>
            </form>
        </div>
    </main>

    <script>
        const form = document.getElementById('forgot-form');
        const stepInput = document.getElementById('step');
        const emailInput = document.getElementById('email');
        const userEmailInput = document.getElementById('userEmail');
        const verifyCodeInput = document.getElementById('verifyCode');
        const newPasswordInput = document.getElementById('newPassword');
        const confirmPasswordInput = document.getElementById('confirmPassword');
        const submitBtn = document.getElementById('submitBtn');
        const stepIndicator = document.getElementById('stepIndicator');
        const messageDiv = document.getElementById('message');

        const emailGroup = document.getElementById('emailGroup');
        const verifyCodeGroup = document.getElementById('verifyCodeGroup');
        const newPasswordGroup = document.getElementById('newPasswordGroup');
        const confirmPasswordGroup = document.getElementById('confirmPasswordGroup');

        // 密码可见性切换
        document.querySelectorAll('.toggle-password').forEach(btn => {
            btn.addEventListener('click', function() {
                const input = this.parentElement.querySelector('input[type="password"]');
                const type = input.getAttribute('type') === 'password' ? 'text' : 'password';
                input.setAttribute('type', type);
                this.querySelector('i').classList.toggle('fa-eye-slash');
                this.querySelector('i').classList.toggle('fa-eye');
            });
        });

        form.addEventListener('submit', function(e) {
            e.preventDefault();

            const step = parseInt(stepInput.value);

            if (step === 1) {
                // 第一步：验证邮箱
                const email = emailInput.value.trim();
                if (!email) {
                    showMessage('请输入邮箱地址', 'error');
                    return;
                }

                submitBtn.disabled = true;
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> 验证中...';

                fetch('<%= request.getContextPath() %>/app/forgot-password', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: new URLSearchParams({
                        step: '1',
                        email: email
                    }).toString()
                })
                .then(response => response.json())
                .then(data => {
                    submitBtn.disabled = false;
                    if (data.success) {
                        // 进入第二步
                        stepInput.value = '2';
                        userEmailInput.value = email;
                        emailInput.disabled = true;
                        emailGroup.classList.add('hidden');
                        verifyCodeGroup.classList.remove('hidden');
                        newPasswordGroup.classList.remove('hidden');
                        confirmPasswordGroup.classList.remove('hidden');
                        submitBtn.textContent = '重置密码';
                        stepIndicator.textContent = '步骤 2/2：设置新密码';
                        showMessage('请输入验证码和新密码', 'success');
                    } else {
                        showMessage(data.message, 'error');
                    }
                })
                .catch(error => {
                    submitBtn.disabled = false;
                    submitBtn.innerHTML = '发送验证码';
                    showMessage('操作失败，请稍后重试', 'error');
                });
            } else {
                // 第二步：验证验证码并重置密码
                const verifyCode = verifyCodeInput.value.trim();
                const newPassword = newPasswordInput.value;
                const confirmPassword = confirmPasswordInput.value;

                if (!verifyCode) {
                    showMessage('请输入验证码', 'error');
                    return;
                }

                if (verifyCode !== '123456') {
                    showMessage('验证码错误，请输入 123456', 'error');
                    return;
                }

                if (!newPassword || newPassword.length < 6) {
                    showMessage('新密码长度至少6位', 'error');
                    return;
                }

                if (newPassword !== confirmPassword) {
                    showMessage('两次输入的密码不一致', 'error');
                    return;
                }

                submitBtn.disabled = true;
                submitBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i> 重置中...';

                fetch('<%= request.getContextPath() %>/app/forgot-password', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded',
                    },
                    body: new URLSearchParams({
                        step: '2',
                        email: userEmailInput.value,
                        verifyCode: verifyCode,
                        newPassword: newPassword
                    }).toString()
                })
                .then(response => response.json())
                .then(data => {
                    submitBtn.disabled = false;
                    if (data.success) {
                        showMessage(data.message, 'success');
                        setTimeout(() => {
                            window.location.href = '<%= request.getContextPath() %>/app?action=login';
                        }, 2000);
                    } else {
                        showMessage(data.message, 'error');
                        submitBtn.innerHTML = '重置密码';
                    }
                })
                .catch(error => {
                    submitBtn.disabled = false;
                    submitBtn.innerHTML = '重置密码';
                    showMessage('操作失败，请稍后重试', 'error');
                });
            }
        });

        function showMessage(message, type) {
            messageDiv.textContent = message;
            messageDiv.className = 'message ' + type;
            messageDiv.style.display = 'block';
        }
    </script>
</body>
</html>

