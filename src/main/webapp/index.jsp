<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <!-- 替换成支持 fab 的新版 CDN -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>濒危动物保护网站 - 首页</title>
    <style>
        :root {
            --primary-color: #4CAF50;
            --secondary-color: #2E7D32;
            --accent-color: #81C784;
            --text-color: #333;
            --light-bg: #f9f9f9;
            --dark-bg: #333;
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

        .hero-section {
            height: 70vh;
            background: linear-gradient(rgba(0, 0, 0, 0.5), rgba(0, 0, 0, 0.7)),
                        url('<%= request.getContextPath() %>/images/hero-banner.png');
            background-size: cover;
            background-position: center;
            background-attachment: fixed;
            display: flex;
            align-items: center;
            justify-content: center;
            text-align: center;
            color: white;
            position: relative;
        }

        .hero-content {
            max-width: 800px;
            padding: 0 20px;
        }

        .hero-title {
            font-size: 3.5rem;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0, 0, 0, 0.5);
        }

        .hero-subtitle {
            font-size: 1.5rem;
            margin-bottom: 40px;
            text-shadow: 1px 1px 3px rgba(0, 0, 0, 0.5);
        }

        .btn-hero {
            background-color: var(--primary-color);
            color: white;
            border: none;
            padding: 15px 30px;
            border-radius: 5px;
            font-size: 1.1rem;
            font-weight: bold;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.3s;
            text-decoration: none;
            display: inline-block;
            margin: 0 10px;
        }

        .btn-hero:hover {
            background-color: var(--secondary-color);
            transform: translateY(-2px);
        }

        .btn-hero-outline {
            background-color: transparent;
            border: 2px solid white;
        }

        .btn-hero-outline:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }

        section {
            padding: 80px 20px;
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

        .stats-section {
            background: linear-gradient(135deg, var(--primary-color), var(--secondary-color));
            color: white;
            text-align: center;
            padding: 60px 0;
        }

        .stats-container {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 40px;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 20px;
        }

        .stat-item {
            padding: 20px;
        }

        .stat-number {
            font-size: 3rem;
            font-weight: bold;
            margin-bottom: 10px;
        }

        .stat-label {
            font-size: 1.2rem;
        }

        .about-section {
            display: flex;
            flex-wrap: wrap;
            gap: 40px;
            align-items: center;
        }

        .about-image {
            flex: 1 1 400px;
        }

        .about-image img {
            width: 100%;
            border-radius: 10px;
            box-shadow: var(--card-shadow);
        }

        .about-content {
            flex: 1 1 400px;
        }

        .about-title {
            color: var(--secondary-color);
            font-size: 2rem;
            margin-bottom: 20px;
        }

        .featured-animals {
            margin-bottom: 80px;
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
            font-size: 1.5rem;
        }

        .animal-description {
            margin-bottom: 20px;
            flex-grow: 1;
        }

        .btn-learn-more {
            background-color: var(--primary-color);
            color: white;
            border: none;
            padding: 10px 15px;
            border-radius: 5px;
            font-size: 1rem;
            cursor: pointer;
            transition: background-color 0.3s;
            text-decoration: none;
            text-align: center;
        }

        .btn-learn-more:hover {
            background-color: var(--secondary-color);
        }

        .news-section {
            background-color: #f5f5f5;
            padding: 80px 20px;
        }

        .news-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 30px;
        }

        .news-card {
            background: white;
            border-radius: 10px;
            overflow: hidden;
            box-shadow: var(--card-shadow);
            transition: transform 0.3s, box-shadow 0.3s;
            display: flex;
            flex-direction: column;
            height: 100%;
        }

        .news-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--card-hover);
        }

        .news-image {
            height: 200px;
            overflow: hidden;
        }

        .news-image img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        .news-info {
            padding: 20px;
            flex-grow: 1;
            display: flex;
            flex-direction: column;
        }

        .news-date {
            color: #666;
            font-size: 0.9rem;
            margin-bottom: 10px;
        }

        .news-title {
            color: var(--secondary-color);
            margin-top: 0;
            margin-bottom: 10px;
            font-size: 1.3rem;
        }

        .news-description {
            margin-bottom: 20px;
            flex-grow: 1;
        }

        .btn-read-more {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: bold;
            transition: color 0.3s;
        }

        .btn-read-more:hover {
            color: var(--secondary-color);
        }

        .cta-section {
            background: linear-gradient(rgba(46, 125, 50, 0.8), rgba(76, 175, 80, 0.9)),
                        url('<%= request.getContextPath() %>/images/cta-banner.jpg');
            background-size: cover;
            background-position: center;
            color: white;
            text-align: center;
            padding: 100px 20px;
        }

        .cta-title {
            font-size: 2.5rem;
            margin-bottom: 20px;
        }

        .cta-subtitle {
            font-size: 1.2rem;
            max-width: 600px;
            margin: 0 auto 40px;
        }

        footer {
            background: linear-gradient(135deg, var(--secondary-color), var(--primary-color));
            color: white;
            text-align: center;
            padding: 40px 0;
        }

        .footer-content {
            max-width: 800px;
            margin: 0 auto;
        }

        .footer-links {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-bottom: 20px;
        }

        .footer-links a {
            color: white;
            text-decoration: none;
            transition: color 0.3s;
        }

        .footer-links a:hover {
            color: #ddd;
        }

        .social-media {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 20px;
        }

        .social-icon {
            width: 40px;
            height: 40px;
            background-color: rgba(255, 255, 255, 0.2);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: background-color 0.3s;
        }

        .social-icon:hover {
            background-color: rgba(255, 255, 255, 0.4);
        }

        @media (max-width: 768px) {
            .hero-title {
                font-size: 2.5rem;
            }

            .hero-subtitle {
                font-size: 1.2rem;
            }

            .btn-hero {
                padding: 12px 20px;
                font-size: 1rem;
            }

            h2 {
                font-size: 2rem;
            }

            .about-section {
                flex-direction: column;
            }

            .stats-container {
                grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            }

            .stat-number {
                font-size: 2rem;
            }

            .stat-label {
                font-size: 1rem;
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

    <section class="hero-section">
        <div class="hero-content">
            <h1 class="hero-title">保护濒危动物，守护共同家园</h1>
            <p class="hero-subtitle">每一个物种都有生存的权利，让我们一起为濒危动物创造更美好的未来</p>
            <a href="app?action=animal-introduction" class="btn-hero">了解更多</a>
            <a href="app?action=participate-action" class="btn-hero btn-hero-outline">参与保护</a>
        </div>
    </section>

    <section class="stats-section">
        <div class="stats-container">
            <div class="stat-item">
                <div class="stat-number" id="counter-species">1,200+</div>
                <div class="stat-label">濒危物种</div>
            </div>
            <div class="stat-item">
                <div class="stat-number" id="counter-projects">50+</div>
                <div class="stat-label">保护项目</div>
            </div>
            <div class="stat-item">
                <div class="stat-number" id="counter-donors">10,000+</div>
                <div class="stat-label">爱心捐赠者</div>
            </div>
            <div class="stat-item">
                <div class="stat-number" id="counter-volunteers">5,000+</div>
                <div class="stat-label">志愿者</div>
            </div>
        </div>
    </section>

    <section class="about-section">
        <div class="about-image">
            <img src="<%= request.getContextPath() %>/images/about.png" alt="濒危动物保护">
        </div>
        <div class="about-content">
            <h2 class="about-title">关于我们</h2>
            <p>濒危动物保护网站致力于提高公众对濒危物种的认识，促进全球生物多样性的保护。我们与世界各地的保护组织合作，支持实地保护项目、科学研究和教育宣传活动。</p>
            <p>我们的使命是通过教育、宣传和行动，减少人类活动对野生动物的威胁，保护濒危物种及其栖息地，确保它们能够在自然环境中生存和繁衍。</p>
            <p>自2010年成立以来，我们已经成功支持了50多个保护项目，帮助超过100种濒危物种改善了生存状况。我们相信，通过共同努力，我们可以为后代创造一个更加美好的世界。</p>
            <a href="app?action=about-us" class="btn-hero" style="margin-top: 20px;">了解更多</a>
        </div>
    </section>

    <section class="featured-animals">
        <h2>重点保护动物</h2>
        <div class="animals-container">
            <div class="animal-card">
                <div class="animal-image">
                    <img src="<%= request.getContextPath() %>/images/panda.jpg" alt="大熊猫">
                </div>
                <div class="animal-info">
                    <h3 class="animal-name">大熊猫</h3>
                    <p class="animal-description">大熊猫是中国特有的珍稀动物，被誉为"活化石"和"中国国宝"。由于栖息地破坏和人类活动的影响，它们的生存面临着严重威胁。</p>
                    <a href="app?action=animal-detail&animal=panda" class="btn-learn-more">了解详情</a>
                </div>
            </div>

            <div class="animal-card">
                <div class="animal-image">
                    <img src="<%= request.getContextPath() %>/images/polar_bear.jpg" alt="北极熊">
                </div>
                <div class="animal-info">
                    <h3 class="animal-name">北极熊</h3>
                    <p class="animal-description">北极熊生活在北极地区，是世界上最大的陆地食肉动物之一。随着全球气候变暖，北极冰盖融化，北极熊的生存空间不断缩小。</p>
                    <a href="app?action=animal-detail&animal=polar-bear" class="btn-learn-more">了解详情</a>
                </div>
            </div>

            <div class="animal-card">
                <div class="animal-image">
                    <img src="<%= request.getContextPath() %>/images/pangolin.jpg" alt="穿山甲">
                </div>
                <div class="animal-info">
                    <h3 class="animal-name">穿山甲</h3>
                    <p class="animal-description">穿山甲是一种古老的哺乳动物，因其鳞片被认为具有药用价值而遭到大量捕杀。目前，穿山甲已成为极度濒危的物种。</p>
                    <a href="app?action=animal-detail&animal=pangolin" class="btn-learn-more">了解详情</a>
                </div>
            </div>
        </div>
        <div style="text-align: center; margin-top: 40px;">
            <a href="app?action=animal-introduction" class="btn-hero">查看全部濒危动物</a>
        </div>
    </section>

    <section class="news-section">
        <h2>最新动态</h2>
        <div class="news-container">
            <div class="news-card">
                <div class="news-image">
                    <img src="<%= request.getContextPath() %>/images/news1.png" alt="保护项目进展">
                </div>
                <div class="news-info">
                    <div class="news-date">2025年6月10日</div>
                    <h3 class="news-title">云南亚洲象保护项目取得重要进展</h3>
                    <p class="news-description">经过五年的努力，云南亚洲象保护项目成功扩大了亚洲象的栖息地，监测显示亚洲象种群数量有所增加...</p>
                    <a href="app?action=news-detail&id=1" class="btn-read-more">阅读全文</a>
                </div>
            </div>

            <div class="news-card">
                <div class="news-image">
                    <img src="<%= request.getContextPath() %>/images/news2.png" alt="志愿者活动">
                </div>
                <div class="news-info">
                    <div class="news-date">2025年5月28日</div>
                    <h3 class="news-title">全球志愿者日：数千人参与濒危动物保护活动</h3>
                    <p class="news-description">在全球志愿者日当天，超过5000名志愿者参与了我们组织的各项保护活动，包括栖息地清理、植树造林...</p>
                    <a href="app?action=news-detail&id=2" class="btn-read-more">阅读全文</a>
                </div>
            </div>

            <div class="news-card">
                <div class="news-image">
                    <img src="<%= request.getContextPath() %>/images/news3.png" alt="科研成果">
                </div>
                <div class="news-info">
                    <div class="news-date">2025年5月15日</div>
                    <h3 class="news-title">科学家成功繁殖濒危中华鲟</h3>
                    <p class="news-description">在我们的科研团队和合作伙伴的共同努力下，成功繁殖了200尾中华鲟幼鱼，这对保护这一濒危物种具有重要意义...</p>
                    <a href="app?action=news-detail&id=3" class="btn-read-more">阅读全文</a>
                </div>
            </div>
        </div>
        <div style="text-align: center; margin-top: 40px;">
            <a href="app?action=news" class="btn-hero">查看所有新闻</a>
        </div>
    </section>

    <section class="cta-section">
        <h2 class="cta-title">加入我们的保护行动</h2>
        <p class="cta-subtitle">每一个小小的行动都能带来巨大的改变。无论您是捐赠资金、成为志愿者还是传播保护意识，您都在为濒危动物的未来贡献力量。</p>
        <a href="app?action=participate-action" class="btn-hero" style="background-color: white; color: var(--secondary-color);">立即参与</a>
    </section>

    <footer>
        <div class="footer-content">
            <div class="social-media">
                <a href="#" class="social-icon"><i class="fab fa-weibo"></i></a>
                <a href="#" class="social-icon"><i class="fab fa-weixin"></i></a>
                <a href="#" class="social-icon"><i class="fab fa-instagram"></i></a>
                <a href="#" class="social-icon"><i class="fab fa-twitter"></i></a>
            </div>
            <div class="footer-links">
                <a href="app?action=about-us">关于我们</a>
                <a href="app?action=contact-us">联系方式</a>
                <a href="app?action=news">新闻动态</a>
                <a href="app?action=projects">保护项目</a>
                <a href="app?action=faq">常见问题</a>
            </div>
            <p>&copy; 2025 濒危动物保护网站. 保留所有权利.</p>
            <p>携手保护濒危动物，共建美好家园</p>
        </div>
    </footer>

    <script>
        // 页面滚动时导航栏样式变化
        window.addEventListener('scroll', function() {
            const nav = document.querySelector('nav');
            if (window.scrollY > 50) {
                nav.classList.add('shadow-lg');
            } else {
                nav.classList.remove('shadow-lg');
            }
        });

        // 平滑滚动
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                document.querySelector(this.getAttribute('href')).scrollIntoView({
                    behavior: 'smooth'
                });
            });
        });

        // 模拟数字增长动画
        function animateCounter(elementId, target, duration = 2000) {
            const element = document.getElementById(elementId);
            const start = 0;
            const increment = target / (duration / 16);
            let current = start;

            const timer = setInterval(() => {
                current += increment;
                if (current >= target) {
                    clearInterval(timer);
                    current = target;
                }
                element.textContent = Math.floor(current) + (elementId === 'counter-species' ? '+' : '');
            }, 16);
        }

        // 检测元素是否在视口中
        function isInViewport(element) {
            const rect = element.getBoundingClientRect();
            return (
                rect.top >= 0 &&
                rect.left >= 0 &&
                rect.bottom <= (window.innerHeight || document.documentElement.clientHeight) &&
                rect.right <= (window.innerWidth || document.documentElement.clientWidth)
            );
        }

        // 当统计区域进入视口时启动动画
        const statsSection = document.querySelector('.stats-section');
        let animationTriggered = false;

        window.addEventListener('scroll', function() {
            if (!animationTriggered && isInViewport(statsSection)) {
                animationTriggered = true;
                animateCounter('counter-species', 1200);
                animateCounter('counter-projects', 50);
                animateCounter('counter-donors', 10000);
                animateCounter('counter-volunteers', 5000);
            }
        });
    </script>
</body>
</html>
