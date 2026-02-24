<!DOCTYPE html>
<html lang="ru">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>DwS Client v1.2.1 - Premium Roblox Script</title>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap');
        
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, #050508 0%, #0a0a12 100%);
            color: #fff;
            min-height: 100vh;
            position: relative;
            overflow-x: hidden;
        }

        /* Анимированный фон */
        .background-animation {
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 0;
            pointer-events: none;
        }

        .ring {
            position: absolute;
            border-radius: 50%;
            border: 1px solid rgba(180, 180, 255, 0.1);
            box-shadow: 0 0 30px rgba(180, 180, 255, 0.2);
            animation: rotate 20s linear infinite;
        }

        .ring-1 {
            width: 600px;
            height: 600px;
            top: -200px;
            right: -200px;
            border-width: 2px;
        }

        .ring-2 {
            width: 400px;
            height: 400px;
            bottom: -100px;
            left: -100px;
            border-width: 1px;
            animation-duration: 15s;
            animation-direction: reverse;
        }

        .ring-3 {
            width: 300px;
            height: 300px;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            border-width: 1px;
            animation-duration: 25s;
            opacity: 0.3;
        }

        @keyframes rotate {
            from { transform: rotate(0deg); }
            to { transform: rotate(360deg); }
        }

        /* Частицы */
        .particle {
            position: absolute;
            width: 2px;
            height: 2px;
            background: rgba(180, 180, 255, 0.5);
            border-radius: 50%;
            pointer-events: none;
            animation: float 10s linear infinite;
        }

        @keyframes float {
            from {
                transform: translateY(100vh) translateX(0);
                opacity: 0;
            }
            50% {
                opacity: 0.8;
            }
            to {
                transform: translateY(-100px) translateX(100px);
                opacity: 0;
            }
        }

        /* Основной контент */
        .container {
            max-width: 1400px;
            margin: 0 auto;
            padding: 40px 20px;
            position: relative;
            z-index: 1;
        }

        /* Навигация */
        .navbar {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 30px;
            background: rgba(8, 8, 12, 0.8);
            backdrop-filter: blur(10px);
            border: 1px solid rgba(180, 180, 255, 0.1);
            border-radius: 50px;
            margin-bottom: 60px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
        }

        .logo {
            display: flex;
            align-items: center;
            gap: 15px;
        }

        .logo-icon {
            width: 45px;
            height: 45px;
            background: linear-gradient(135deg, #b4b4ff, #8a8aff);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 800;
            font-size: 20px;
            color: #050508;
            box-shadow: 0 5px 15px rgba(180, 180, 255, 0.3);
        }

        .logo-text {
            font-size: 24px;
            font-weight: 700;
        }

        .logo-text span {
            color: #b4b4ff;
        }

        .version {
            background: rgba(180, 180, 255, 0.1);
            padding: 8px 16px;
            border-radius: 30px;
            border: 1px solid rgba(180, 180, 255, 0.3);
            font-size: 14px;
            color: #b4b4ff;
        }

        .nav-links {
            display: flex;
            gap: 30px;
        }

        .nav-links a {
            color: #fff;
            text-decoration: none;
            font-weight: 500;
            transition: color 0.3s;
            position: relative;
        }

        .nav-links a::after {
            content: '';
            position: absolute;
            bottom: -5px;
            left: 0;
            width: 0;
            height: 2px;
            background: #b4b4ff;
            transition: width 0.3s;
        }

        .nav-links a:hover {
            color: #b4b4ff;
        }

        .nav-links a:hover::after {
            width: 100%;
        }

        .download-btn {
            background: linear-gradient(135deg, #b4b4ff, #8a8aff);
            color: #050508 !important;
            padding: 12px 30px;
            border-radius: 30px;
            font-weight: 700 !important;
            border: none;
            transition: transform 0.3s, box-shadow 0.3s !important;
        }

        .download-btn:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(180, 180, 255, 0.4);
        }

        .download-btn::after {
            display: none !important;
        }

        /* Герой секция */
        .hero {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            align-items: center;
            margin-bottom: 100px;
            padding: 0 20px;
        }

        .hero-title {
            font-size: 64px;
            font-weight: 800;
            line-height: 1.1;
            margin-bottom: 20px;
        }

        .hero-title span {
            color: #b4b4ff;
            position: relative;
            display: inline-block;
        }

        .hero-title span::after {
            content: '';
            position: absolute;
            bottom: 5px;
            left: 0;
            width: 100%;
            height: 10px;
            background: rgba(180, 180, 255, 0.2);
            z-index: -1;
        }

        .hero-description {
            font-size: 18px;
            color: #a0a0b0;
            margin-bottom: 40px;
            line-height: 1.6;
        }

        .hero-stats {
            display: flex;
            gap: 40px;
            margin-bottom: 40px;
        }

        .stat-item {
            display: flex;
            flex-direction: column;
        }

        .stat-number {
            font-size: 36px;
            font-weight: 800;
            color: #b4b4ff;
        }

        .stat-label {
            font-size: 14px;
            color: #808090;
        }

        .hero-buttons {
            display: flex;
            gap: 20px;
        }

        .btn-primary {
            background: linear-gradient(135deg, #b4b4ff, #8a8aff);
            color: #050508;
            padding: 16px 40px;
            border-radius: 40px;
            font-weight: 700;
            font-size: 16px;
            border: none;
            cursor: pointer;
            transition: transform 0.3s, box-shadow 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 10px 30px rgba(180, 180, 255, 0.4);
        }

        .btn-secondary {
            background: transparent;
            color: #fff;
            padding: 16px 40px;
            border-radius: 40px;
            font-weight: 600;
            font-size: 16px;
            border: 1px solid rgba(180, 180, 255, 0.3);
            cursor: pointer;
            transition: background 0.3s;
            text-decoration: none;
            display: inline-block;
        }

        .btn-secondary:hover {
            background: rgba(180, 180, 255, 0.1);
        }

        .hero-image {
            position: relative;
        }

        .gui-preview {
            background: rgba(10, 10, 15, 0.9);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            padding: 25px;
            border: 1px solid rgba(180, 180, 255, 0.2);
            box-shadow: 0 30px 60px rgba(0, 0, 0, 0.5);
            animation: float-gui 6s ease-in-out infinite;
        }

        @keyframes float-gui {
            0%, 100% { transform: translateY(0); }
            50% { transform: translateY(-20px); }
        }

        .gui-header {
            display: flex;
            align-items: center;
            gap: 15px;
            margin-bottom: 20px;
            padding-bottom: 20px;
            border-bottom: 1px solid rgba(180, 180, 255, 0.2);
        }

        .gui-logo {
            width: 40px;
            height: 40px;
            background: #b4b4ff;
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: 800;
            color: #050508;
        }

        .gui-title {
            font-size: 18px;
            font-weight: 600;
        }

        .gui-title span {
            color: #b4b4ff;
            margin-left: 10px;
            font-size: 14px;
        }

        .gui-tabs {
            display: flex;
            gap: 10px;
            margin-bottom: 20px;
            flex-wrap: wrap;
        }

        .gui-tab {
            background: rgba(20, 20, 28, 0.8);
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 13px;
            color: #b0b0c0;
            cursor: default;
        }

        .gui-tab.active {
            background: rgba(180, 180, 255, 0.2);
            color: #b4b4ff;
            border: 1px solid rgba(180, 180, 255, 0.3);
        }

        .gui-content {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 15px;
        }

        .gui-item {
            background: rgba(15, 15, 22, 0.8);
            border-radius: 12px;
            padding: 15px;
            border: 1px solid rgba(180, 180, 255, 0.1);
        }

        .gui-item-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 10px;
        }

        .gui-item-title {
            font-size: 14px;
            font-weight: 600;
        }

        .gui-item-desc {
            font-size: 11px;
            color: #808090;
        }

        .gui-toggle {
            width: 40px;
            height: 20px;
            background: #b4b4ff;
            border-radius: 10px;
            position: relative;
        }

        .gui-toggle::after {
            content: '';
            position: absolute;
            width: 16px;
            height: 16px;
            background: #fff;
            border-radius: 50%;
            top: 2px;
            right: 2px;
        }

        .gui-slider {
            width: 100%;
            height: 4px;
            background: rgba(180, 180, 255, 0.3);
            border-radius: 2px;
            margin: 10px 0;
            position: relative;
        }

        .gui-slider-fill {
            width: 70%;
            height: 100%;
            background: #b4b4ff;
            border-radius: 2px;
        }

        .gui-slider-button {
            width: 14px;
            height: 14px;
            background: #b4b4ff;
            border-radius: 50%;
            position: absolute;
            top: -5px;
            left: 68%;
        }

        /* Секция вкладок */
        .tabs-section {
            margin-bottom: 100px;
            background: rgba(8, 8, 12, 0.8);
            backdrop-filter: blur(10px);
            border-radius: 30px;
            padding: 40px;
            border: 1px solid rgba(180, 180, 255, 0.1);
        }

        .tabs-header {
            display: flex;
            gap: 15px;
            margin-bottom: 40px;
            flex-wrap: wrap;
            border-bottom: 1px solid rgba(180, 180, 255, 0.2);
            padding-bottom: 20px;
        }

        .tab-button {
            background: transparent;
            border: none;
            color: #a0a0b0;
            padding: 12px 24px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: color 0.3s;
            position: relative;
        }

        .tab-button:hover {
            color: #fff;
        }

        .tab-button.active {
            color: #b4b4ff;
        }

        .tab-button.active::after {
            content: '';
            position: absolute;
            bottom: -21px;
            left: 0;
            width: 100%;
            height: 3px;
            background: #b4b4ff;
        }

        .tab-content {
            display: none;
            animation: fadeIn 0.5s;
        }

        .tab-content.active {
            display: block;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .tab-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 20px;
        }

        .tab-item {
            background: rgba(15, 15, 22, 0.8);
            border-radius: 15px;
            padding: 20px;
            border: 1px solid rgba(180, 180, 255, 0.1);
        }

        .tab-item-title {
            font-size: 18px;
            font-weight: 700;
            color: #b4b4ff;
            margin-bottom: 15px;
        }

        .tab-item-desc {
            color: #c0c0d0;
            font-size: 14px;
            line-height: 1.6;
        }

        /* Секция анимаций */
        .animations-section {
            margin-bottom: 100px;
        }

        .animations-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 30px;
        }

        .animation-card {
            background: rgba(10, 10, 15, 0.8);
            border: 1px solid rgba(180, 180, 255, 0.1);
            border-radius: 20px;
            padding: 30px;
            text-align: center;
            cursor: pointer;
            transition: all 0.3s;
        }

        .animation-card:hover {
            transform: scale(1.05);
            border-color: rgba(180, 180, 255, 0.5);
            box-shadow: 0 10px 30px rgba(180, 180, 255, 0.2);
        }

        .animation-preview {
            width: 100px;
            height: 100px;
            background: rgba(180, 180, 255, 0.1);
            border-radius: 20px;
            margin: 0 auto 20px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 40px;
            color: #b4b4ff;
        }

        .animation-name {
            font-size: 20px;
            font-weight: 700;
            margin-bottom: 10px;
        }

        .animation-desc {
            color: #a0a0b0;
            font-size: 14px;
        }

        /* Секция тем */
        .themes-section {
            margin-bottom: 100px;
        }

        .themes-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(150px, 1fr));
            gap: 20px;
        }

        .theme-card {
            background: rgba(10, 10, 15, 0.8);
            border: 1px solid rgba(180, 180, 255, 0.1);
            border-radius: 15px;
            padding: 20px;
            text-align: center;
            transition: transform 0.3s;
        }

        .theme-card:hover {
            transform: translateY(-5px);
        }

        .theme-color {
            width: 50px;
            height: 50px;
            border-radius: 50%;
            margin: 0 auto 15px;
        }

        .theme-name {
            font-weight: 600;
        }

        /* Секция скачивания */
        .download-section {
            text-align: center;
            padding: 80px 40px;
            background: linear-gradient(135deg, rgba(180, 180, 255, 0.1), rgba(138, 138, 255, 0.1));
            border-radius: 50px;
            margin-bottom: 60px;
            border: 1px solid rgba(180, 180, 255, 0.2);
        }

        .download-title {
            font-size: 48px;
            font-weight: 800;
            margin-bottom: 20px;
        }

        .download-subtitle {
            font-size: 18px;
            color: #a0a0b0;
            margin-bottom: 40px;
        }

        .download-options {
            display: flex;
            gap: 20px;
            justify-content: center;
            flex-wrap: wrap;
        }

        .download-option {
            background: rgba(15, 15, 22, 0.8);
            border: 1px solid rgba(180, 180, 255, 0.2);
            border-radius: 20px;
            padding: 30px;
            min-width: 250px;
        }

        .download-option-title {
            font-size: 24px;
            font-weight: 700;
            color: #b4b4ff;
            margin-bottom: 15px;
        }

        .download-option-desc {
            color: #a0a0b0;
            margin-bottom: 20px;
        }

        .download-option-btn {
            background: #b4b4ff;
            color: #050508;
            border: none;
            padding: 12px 30px;
            border-radius: 30px;
            font-weight: 700;
            cursor: pointer;
            transition: transform 0.3s;
            text-decoration: none;
            display: inline-block;
            opacity: 0.5;
            pointer-events: none;
        }

        .download-option-btn.free {
            opacity: 0.3;
            pointer-events: none;
            cursor: not-allowed;
        }

        .download-option-btn.premium {
            opacity: 1;
            pointer-events: auto;
            cursor: pointer;
        }

        .download-option-btn.premium:hover {
            transform: translateY(-2px);
        }

        /* Футер */
        .footer {
            padding: 40px 0;
            border-top: 1px solid rgba(180, 180, 255, 0.1);
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 20px;
        }

        .footer-links {
            display: flex;
            gap: 30px;
        }

        .footer-links a {
            color: #a0a0b0;
            text-decoration: none;
            transition: color 0.3s;
        }

        .footer-links a:hover {
            color: #b4b4ff;
        }

        .copyright {
            color: #606070;
            font-size: 14px;
        }

        /* Адаптивность */
        @media (max-width: 1024px) {
            .hero {
                grid-template-columns: 1fr;
                text-align: center;
            }

            .hero-stats {
                justify-content: center;
            }

            .hero-buttons {
                justify-content: center;
            }

            .navbar {
                flex-direction: column;
                gap: 20px;
                border-radius: 30px;
            }

            .nav-links {
                flex-wrap: wrap;
                justify-content: center;
            }
        }

        @media (max-width: 768px) {
            .hero-title {
                font-size: 48px;
            }

            .section-title {
                font-size: 36px;
            }

            .footer {
                flex-direction: column;
                text-align: center;
            }

            .footer-links {
                justify-content: center;
            }
        }
    </style>
</head>
<body>
    <!-- Анимированный фон -->
    <div class="background-animation">
        <div class="ring ring-1"></div>
        <div class="ring ring-2"></div>
        <div class="ring ring-3"></div>
    </div>

    <!-- Создание частиц -->
    <script>
        for (let i = 0; i < 50; i++) {
            const particle = document.createElement('div');
            particle.className = 'particle';
            particle.style.left = Math.random() * 100 + '%';
            particle.style.animationDelay = Math.random() * 10 + 's';
            particle.style.animationDuration = 10 + Math.random() * 10 + 's';
            document.querySelector('.background-animation').appendChild(particle);
        }
    </script>

    <div class="container">
        <!-- Навигация -->
        <nav class="navbar">
            <div class="logo">
                <div class="logo-icon">DwS</div>
                <div class="logo-text">DwS <span>Client</span></div>
                <div class="version">v1.2.1</div>
            </div>
            <div class="nav-links">
                <a href="#tabs">Вкладки</a>
                <a href="#animations">Анимации</a>
                <a href="#themes">Темы</a>
                <a href="#download" class="download-btn">Купить</a>
            </div>
        </nav>

        <!-- Герой секция -->
        <section class="hero">
            <div class="hero-content">
                <h1 class="hero-title">
                    DwS <span>Client</span> v1.2.1
                </h1>
                <p class="hero-description">
                    Премиум скрипт для Roblox с более чем 50+ функциями, 
                    7 темами, 5 видами анимаций и полной системой конфигов.
                </p>
                <div class="hero-stats">
                    <div class="stat-item">
                        <span class="stat-number">50+</span>
                        <span class="stat-label">функций</span>
                    </div>
                    <div class="stat-item">
                        <span class="stat-number">7</span>
                        <span class="stat-label">тем</span>
                    </div>
                    <div class="stat-item">
                        <span class="stat-number">5</span>
                        <span class="stat-label">анимаций</span>
                    </div>
                </div>
                <div class="hero-buttons">
                    <a href="#download" class="btn-primary">Купить</a>
                    <a href="#tabs" class="btn-secondary">Подробнее</a>
                </div>
            </div>
            <div class="hero-image">
                <div class="gui-preview">
                    <div class="gui-header">
                        <div class="gui-logo">DwS</div>
                        <div class="gui-title">DwS Client <span>v1.2.1</span></div>
                    </div>
                    <div class="gui-tabs">
                        <span class="gui-tab active">VISUALS</span>
                        <span class="gui-tab">PLAYER</span>
                        <span class="gui-tab">ESP</span>
                        <span class="gui-tab">HUD</span>
                        <span class="gui-tab">MOVEMENT</span>
                    </div>
                    <div class="gui-content">
                        <div class="gui-item">
                            <div class="gui-item-header">
                                <span class="gui-item-title">FPS Boost</span>
                                <div class="gui-toggle"></div>
                            </div>
                            <div class="gui-item-desc">Оптимизация игры</div>
                        </div>
                        <div class="gui-item">
                            <div class="gui-item-header">
                                <span class="gui-item-title">FullBright</span>
                                <div class="gui-toggle"></div>
                            </div>
                            <div class="gui-item-desc">Максимальная яркость</div>
                        </div>
                        <div class="gui-item">
                            <div class="gui-item-header">
                                <span class="gui-item-title">Flight Speed</span>
                            </div>
                            <div class="gui-slider">
                                <div class="gui-slider-fill"></div>
                                <div class="gui-slider-button"></div>
                            </div>
                            <div class="gui-item-desc">50</div>
                        </div>
                        <div class="gui-item">
                            <div class="gui-item-header">
                                <span class="gui-item-title">Rings</span>
                                <div class="gui-toggle"></div>
                            </div>
                            <div class="gui-item-desc">Кольца вокруг игрока</div>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Секция вкладок -->
        <section id="tabs" class="tabs-section">
            <h2 class="section-title">Все <span>вкладки</span></h2>
            <p class="section-subtitle">13 вкладок с настройками</p>

            <div class="tabs-header">
                <button class="tab-button active" onclick="showTab('visuals')">VISUALS</button>
                <button class="tab-button" onclick="showTab('player')">PLAYER</button>
                <button class="tab-button" onclick="showTab('esp')">ESP</button>
                <button class="tab-button" onclick="showTab('hud')">HUD</button>
                <button class="tab-button" onclick="showTab('movement')">MOVEMENT</button>
                <button class="tab-button" onclick="showTab('trails')">TRAILS</button>
                <button class="tab-button" onclick="showTab('rings')">RINGS</button>
                <button class="tab-button" onclick="showTab('aimbot')">AIMBOT</button>
                <button class="tab-button" onclick="showTab('speed')">SPEED</button>
                <button class="tab-button" onclick="showTab('particles')">PARTICLES</button>
                <button class="tab-button" onclick="showTab('sky')">SKY</button>
                <button class="tab-button" onclick="showTab('config')">CONFIG</button>
                <button class="tab-button" onclick="showTab('settings')">SETTINGS</button>
            </div>

            <div id="visuals" class="tab-content active">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">FPS Boost</div>
                        <div class="tab-item-desc">Оптимизация игры для лучшей производительности. Снижает качество графики, отключает тени.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">FullBright</div>
                        <div class="tab-item-desc">Максимальная яркость везде. Устанавливает яркость на 3, время на 12:00.</div>
                    </div>
                </div>
            </div>

            <div id="player" class="tab-content">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">Shadow Mode</div>
                        <div class="tab-item-desc">Делает вашего персонажа полупрозрачным (прозрачность 0.85).</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Shiny Mode</div>
                        <div class="tab-item-desc">Делает вашего персонажа блестящим (Neon материал, Reflectance 0.5).</div>
                    </div>
                </div>
            </div>

            <div id="esp" class="tab-content">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">ESP</div>
                        <div class="tab-item-desc">Подсветка игроков (чамсы) с настраиваемыми цветами для своих и врагов.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Team Check</div>
                        <div class="tab-item-desc">Использовать разные цвета для своей команды и врагов.</div>
                    </div>
                </div>
            </div>

            <div id="hud" class="tab-content">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">Watermark</div>
                        <div class="tab-item-desc">Водяной знак с ником игрока, FPS и временем.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Target Hud</div>
                        <div class="tab-item-desc">Информация о цели: имя, здоровье, дистанция, координаты.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">GUI Visible</div>
                        <div class="tab-item-desc">Показать/скрыть главное меню.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Animation Style</div>
                        <div class="tab-item-desc">5 видов анимаций для появления/исчезновения окон.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Target FOV</div>
                        <div class="tab-item-desc">Радиус обнаружения цели (10-200 пикселей).</div>
                    </div>
                </div>
            </div>

            <div id="movement" class="tab-content">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">Flight</div>
                        <div class="tab-item-desc">Полёт с настраиваемой клавишей, 4 режимами и регулировкой скорости.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Infinite Jump</div>
                        <div class="tab-item-desc">Бесконечные прыжки с настраиваемой клавишей, силой и задержкой.</div>
                    </div>
                </div>
            </div>

            <div id="trails" class="tab-content">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">Trails</div>
                        <div class="tab-item-desc">14 типов следов за персонажем: Line, Dots, Wave, Spiral, Double, Glow, Rainbow, Fire, Ice, Lightning, Shadow, Plasma, Magic, Crystal.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Настройки трейлов</div>
                        <div class="tab-item-desc">Цвет, длина (5-30), ширина (0.1-3), прозрачность (0-0.8).</div>
                    </div>
                </div>
            </div>

            <div id="rings" class="tab-content">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">Rings</div>
                        <div class="tab-item-desc">Более 50 видов колец вокруг персонажа. Полный список: Circle, Spiral, Double, Triple, Quad, Wave, Helix, Cube, Pyramid, Star, Heart, Infinity, Torus, Cone, Sphere, Diamond, Cross, X, Plus, Ring of Fire, Ice Ring, Lightning Ring, Magic Circle, Portal, Black Hole, Galaxy, Aura, Halo, Shield, Barrier, Crystal, Flower, Butterfly, Dragon, Phoenix, Angel, Demon, Skull, Bat, Spider, Web, Rainbow Ring, Neon Pulse, Energy Field, Plasma, Vortex, Quantum, Mystic, Ethereal, Cosmic, Starlight, Moonlight, Sunlight, Aurora Borealis, Nebula Ring, Supernova, Pulsar, Blacklight, UV Ring, Laser Ring, Hologram, Emerald, Emerald Crown, Emerald Spiral, Emerald Wave, Emerald Heart, Crystal Grid, Dodecahedron, Icosahedron, Octahedron, Tetrahedron, Fibonacci, Golden Ratio, Mandala, Yin Yang, Tree of Life, Pentagram, Hexagram, Septagram, Octagram, Nonagram, Flower of Life, Sri Yantra, Metatron's Cube, Platonic Solids, Rainbow Spiral, Neon Grid, Laser Grid, Holographic, Prism, Emerald Tablet, Emerald Flame, Emerald Storm, Emerald Dream, Emerald Night, Blood Ring, Soul Ring, Death Ring, Life Ring, Time Ring, Space Ring, Reality Ring, Mind Ring, Power Ring, Speed Ring, Magic Ring, Chaos Ring, Order Ring, Light Ring, Dark Ring, Holy Ring, Unholy Ring, Nature Ring, Technology Ring.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Настройки колец</div>
                        <div class="tab-item-desc">23 цветовых режима: Single, Rainbow, Pulse, Wave, Random, Neon, Pastel, Fire, Ice, Electric, Cosmic, Mystic, Emerald, Aurora, Sunset, Midnight, Blood, Royal, Ocean, Forest, Desert, Arctic, Volcano, Storm. Настройки: количество (1-10), радиус (2-30), ширина (0.1-3), скорость (0-20), высота (-15-15), прозрачность (0-0.9), свечение (1-30), скорость радуги (0.01-2).</div>
                    </div>
                </div>
            </div>

            <div id="aimbot" class="tab-content">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">Aimbot</div>
                        <div class="tab-item-desc">Продвинутый аимбот с настройками: FOV (30-300), Smoothness (1-100), Prediction (0.01-0.5), 2 режима предсказания (Basic/Advanced).</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Auto Fire</div>
                        <div class="tab-item-desc">3 режима стрельбы: Normal, Rapid, Burst. Настройки задержек и количества выстрелов в очереди.</div>
                    </div>
                </div>
            </div>

            <div id="speed" class="tab-content">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">Speed Boost</div>
                        <div class="tab-item-desc">3 режима ускорения: Hold, Toggle, Timed. Настройка базовой скорости (10-30) и скорости буста (20-120).</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Дополнительно</div>
                        <div class="tab-item-desc">Длительность буста (0.1-5с), перезарядка (0-5с), настраиваемая клавиша.</div>
                    </div>
                </div>
            </div>

            <div id="particles" class="tab-content">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">Particles</div>
                        <div class="tab-item-desc">6 типов частиц: Sparkles, Fire, Ice, Magic, Stars, Hearts. 6 форм: Sphere, Block, Cylinder, Ball, Ring, Star, Heart, Crystal, Pyramid, Cube.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Настройки</div>
                        <div class="tab-item-desc">Цвет, размер (0.1-3), количество (5-30), скорость появления (0.05-0.5), время жизни (0.5-5), радиус (1-15), высота (0.5-6), свечение (1-10).</div>
                    </div>
                </div>
            </div>

            <div id="sky" class="tab-content">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">Sky Particles</div>
                        <div class="tab-item-desc">4 типа небесных эффектов: Stars, Aurora, Comets, Clouds. Настройка цвета.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Настройки</div>
                        <div class="tab-item-desc">Размер (0.3-5), количество (10-100), скорость (0.1-1), время жизни (2-10), радиус (20-500), высота (30-800), свечение (1-20).</div>
                    </div>
                </div>
            </div>

            <div id="config" class="tab-content">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">Config System</div>
                        <div class="tab-item-desc">Сохранение и загрузка всех настроек. Автоматическое обновление интерфейса после загрузки.</div>
                    </div>
                </div>
            </div>

            <div id="settings" class="tab-content">
                <div class="tab-grid">
                    <div class="tab-item">
                        <div class="tab-item-title">Optimizer</div>
                        <div class="tab-item-desc">Оптимизация Roblox для максимальной производительности.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Themes</div>
                        <div class="tab-item-desc">7 тем интерфейса: Default, Dark, Light, Purple, Blue, Red, Green.</div>
                    </div>
                    <div class="tab-item">
                        <div class="tab-item-title">Destroy GUI</div>
                        <div class="tab-item-desc">Закрытие и удаление всех функций.</div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Секция анимаций -->
        <section id="animations" class="animations-section">
            <h2 class="section-title">5 видов <span>анимаций</span></h2>
            <p class="section-subtitle">Плавные анимации для появления и исчезновения окон</p>

            <div class="animations-grid">
                <div class="animation-card" onclick="previewAnimation('fade')">
                    <div class="animation-preview" style="animation: fadePreview 2s infinite;">✨</div>
                    <div class="animation-name">Fade</div>
                    <div class="animation-desc">Плавное появление и исчезновение</div>
                </div>

                <div class="animation-card" onclick="previewAnimation('slide')">
                    <div class="animation-preview" style="animation: slidePreview 2s infinite;">🔄</div>
                    <div class="animation-name">Slide</div>
                    <div class="animation-desc">Скольжение влево/вправо</div>
                </div>

                <div class="animation-card" onclick="previewAnimation('scale')">
                    <div class="animation-preview" style="animation: scalePreview 2s infinite;">📏</div>
                    <div class="animation-name">Scale</div>
                    <div class="animation-desc">Масштабирование</div>
                </div>

                <div class="animation-card" onclick="previewAnimation('bounce')">
                    <div class="animation-preview" style="animation: bouncePreview 2s infinite;">🏀</div>
                    <div class="animation-name">Bounce</div>
                    <div class="animation-desc">Подпрыгивание</div>
                </div>

                <div class="animation-card" onclick="previewAnimation('rotate')">
                    <div class="animation-preview" style="animation: rotatePreview 2s infinite;">🔄</div>
                    <div class="animation-name">Rotate</div>
                    <div class="animation-desc">Вращение</div>
                </div>
            </div>

            <style>
                @keyframes fadePreview {
                    0%, 100% { opacity: 1; transform: scale(1); }
                    50% { opacity: 0.3; transform: scale(0.9); }
                }
                @keyframes slidePreview {
                    0%, 100% { transform: translateX(0); }
                    50% { transform: translateX(20px); }
                }
                @keyframes scalePreview {
                    0%, 100% { transform: scale(1); }
                    50% { transform: scale(0.8); }
                }
                @keyframes bouncePreview {
                    0%, 100% { transform: translateY(0); }
                    50% { transform: translateY(-20px); }
                }
                @keyframes rotatePreview {
                    0% { transform: rotate(0deg); }
                    100% { transform: rotate(360deg); }
                }
            </style>
        </section>

        <!-- Секция тем -->
        <section id="themes" class="themes-section">
            <h2 class="section-title">7 <span>тем</span></h2>
            <p class="section-subtitle">Различные цветовые схемы для интерфейса</p>

            <div class="themes-grid">
                <div class="theme-card">
                    <div class="theme-color" style="background: linear-gradient(135deg, #050508, #0a0a12);"></div>
                    <div class="theme-name">Default</div>
                </div>
                <div class="theme-card">
                    <div class="theme-color" style="background: linear-gradient(135deg, #000000, #0a0a0a);"></div>
                    <div class="theme-name">Dark</div>
                </div>
                <div class="theme-card">
                    <div class="theme-color" style="background: linear-gradient(135deg, #f0f0f0, #e0e0e0);"></div>
                    <div class="theme-name">Light</div>
                </div>
                <div class="theme-card">
                    <div class="theme-color" style="background: linear-gradient(135deg, #140a1e, #1e1428);"></div>
                    <div class="theme-name">Purple</div>
                </div>
                <div class="theme-card">
                    <div class="theme-color" style="background: linear-gradient(135deg, #001428, #001e32);"></div>
                    <div class="theme-name">Blue</div>
                </div>
                <div class="theme-card">
                    <div class="theme-color" style="background: linear-gradient(135deg, #280000, #320a0a);"></div>
                    <div class="theme-name">Red</div>
                </div>
                <div class="theme-card">
                    <div class="theme-color" style="background: linear-gradient(135deg, #001400, #0a1e0a);"></div>
                    <div class="theme-name">Green</div>
                </div>
            </div>
        </section>

        <!-- Секция скачивания -->
        <section id="download" class="download-section">
            <h2 class="download-title">Готовы начать?</h2>
            <p class="download-subtitle">Приобретите DwS Client v1.2.1 прямо сейчас</p>
            <div class="download-options">
                <div class="download-option">
                    <div class="download-option-title">Free</div>
                    <div class="download-option-desc">Базовые функции<br>50+ функций<br>Сохранение конфигов</div>
                    <span class="download-option-btn free">Скачать (недоступно)</span>
                </div>
                <div class="download-option">
                    <div class="download-option-title">Premium</div>
                    <div class="download-option-desc">Все функции<br>Приоритетная поддержка<br>Ранние обновления</div>
                    <a href="https://discord.com/channels/1471819863898198258/1471826786156413050/1473328673724563507" class="download-option-btn premium" target="_blank">Купить</a>
                </div>
            </div>
        </section>

        <!-- Футер -->
        <footer class="footer">
            <div class="footer-links">
                <a href="#">Документация</a>
                <a href="#">Поддержка</a>
                <a href="#">Discord</a>
                <a href="#">Telegram</a>
            </div>
            <div class="copyright">
                © 2025 DwS Client. Все права защищены.
            </div>
        </footer>
    </div>

    <script>
        function showTab(tabId) {
            // Скрыть все табы
            document.querySelectorAll('.tab-content').forEach(tab => {
                tab.classList.remove('active');
            });
            
            // Убрать активный класс со всех кнопок
            document.querySelectorAll('.tab-button').forEach(btn => {
                btn.classList.remove('active');
            });
            
            // Показать выбранный таб
            document.getElementById(tabId).classList.add('active');
            
            // Добавить активный класс нажатой кнопке
            event.target.classList.add('active');
        }

        function previewAnimation(type) {
            const preview = event.currentTarget.querySelector('.animation-preview');
            
            // Убрать все анимации
            preview.style.animation = 'none';
            preview.offsetHeight; // Форсировать перерисовку
            
            // Добавить новую анимацию
            if (type === 'fade') {
                preview.style.animation = 'fadePreview 1s';
            } else if (type === 'slide') {
                preview.style.animation = 'slidePreview 1s';
            } else if (type === 'scale') {
                preview.style.animation = 'scalePreview 1s';
            } else if (type === 'bounce') {
                preview.style.animation = 'bouncePreview 1s';
            } else if (type === 'rotate') {
                preview.style.animation = 'rotatePreview 1s';
            }
        }

        // Плавный скролл к якорям
        document.querySelectorAll('a[href^="#"]').forEach(anchor => {
            anchor.addEventListener('click', function (e) {
                e.preventDefault();
                const target = document.querySelector(this.getAttribute('href'));
                if (target) {
                    target.scrollIntoView({
                        behavior: 'smooth',
                        block: 'start'
                    });
                }
            });
        });

        // Эффект параллакса для колец
        window.addEventListener('mousemove', (e) => {
            const rings = document.querySelectorAll('.ring');
            const x = e.clientX / window.innerWidth;
            const y = e.clientY / window.innerHeight;

            rings.forEach((ring, index) => {
                const speed = (index + 1) * 20;
                const moveX = (x - 0.5) * speed;
                const moveY = (y - 0.5) * speed;
                ring.style.transform = `translate(${moveX}px, ${moveY}px) rotate(${moveX * 0.1}deg)`;
            });
        });
    </script>
</body>
</html>
