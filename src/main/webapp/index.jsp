<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Weather App - Bhushan Desale</title>
    
    <!-- Google Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com">
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;700;800;900&display=swap" rel="stylesheet">
    
    <!-- Font Awesome -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    
    <style>
        /* Base Reset & Backgrounds */
        * { margin: 0; padding: 0; box-sizing: border-box; font-family: 'Inter', sans-serif; }

        body {
            min-height: 100vh; width: 100%;
            background: linear-gradient(-45deg, #0f2027, #203a43, #2c5364, #1a2a6c);
            background-size: 400% 400%; animation: skyGradient 15s ease infinite;
            color: #ffffff; display: flex; flex-direction: column; align-items: center;
            overflow-x: hidden; position: relative; transition: background 0.8s ease;
        }
        body.day-mode { background: linear-gradient(-45deg, #00f2fe, #4facfe, #56CCF2, #2F80ED); background-size: 400% 400%; }

        @keyframes skyGradient { 0% { background-position: 0% 50%; } 50% { background-position: 100% 50%; } 100% { background-position: 0% 50%; } }

        /* Top Right Controls */
        .top-right-controls { position: absolute; top: 25px; right: 30px; display: flex; align-items: center; gap: 15px; z-index: 100; }
        .theme-btn { background: rgba(255, 255, 255, 0.15); backdrop-filter: blur(10px); border: 1px solid rgba(255, 255, 255, 0.3); color: white; width: 45px; height: 45px; border-radius: 50%; font-size: 1.2rem; cursor: pointer; display: flex; justify-content: center; align-items: center; box-shadow: 0 4px 15px rgba(0,0,0,0.2); transition: all 0.3s ease; }
        .theme-btn:hover { background: rgba(255, 255, 255, 0.3); transform: scale(1.1) rotate(15deg); }
        .top-logo { width: 50px; height: 50px; border-radius: 50%; border: 2px solid rgba(255, 255, 255, 0.6); box-shadow: 0 4px 15px rgba(0,0,0,0.3); object-fit: cover; cursor: pointer; transition: transform 0.3s ease; }
        .top-logo:hover { transform: scale(1.1); }

        /* Weather Icons Background */
        .weather-bg-icons { position: fixed; top: 0; left: 0; width: 100%; height: 100%; pointer-events: none; z-index: 1; }
        .weather-bg-icons i { position: absolute; color: rgba(0, 0, 0, 0.25); filter: blur(2px); transition: color 0.8s ease; }
        body.day-mode .weather-bg-icons i { color: rgba(255, 255, 255, 0.3); }

        @keyframes drift { 0% { transform: translateX(-150px) translateY(0px); opacity: 0; } 10% { opacity: 1; } 90% { opacity: 1; } 100% { transform: translateX(110vw) translateY(20px); opacity: 0; } }
        @keyframes gust { 0% { transform: translateX(110vw) scale(1); opacity: 0; } 10% { opacity: 0.8; } 90% { opacity: 0.8; } 100% { transform: translateX(-150px) scale(1.2); opacity: 0; } }
        .cloud-1 { top: 15%; font-size: 5rem; animation: drift 35s linear infinite; }
        .cloud-2 { top: 60%; font-size: 8rem; animation: drift 45s linear infinite 15s; } 
        .cloud-3 { top: 30%; font-size: 3rem; animation: drift 25s linear infinite 5s; }
        .wind-1 { top: 25%; font-size: 4rem; animation: gust 15s ease-in-out infinite 2s; }
        .wind-2 { top: 75%; font-size: 6rem; animation: gust 20s ease-in-out infinite 8s; }

        /* WEATHER EFFECTS CSS */
        .rain-drop { position: fixed; top: -50px; background: linear-gradient(to bottom, rgba(255,255,255,0), rgba(255,255,255,0.7)); width: 2px; height: 25px; pointer-events: none; z-index: 9999; animation: rainFall linear forwards; }
        @keyframes rainFall { 0% { transform: translateY(0) translateX(0); } 100% { transform: translateY(110vh) translateX(15px); } }

        .snowflake-item { position: fixed; top: -20px; background: #ffffff; border-radius: 50%; pointer-events: none; z-index: 9999; box-shadow: 0 0 10px rgba(255, 255, 255, 0.8); animation: snowFall linear forwards; }
        @keyframes snowFall { 0% { transform: translateY(0) translateX(0); } 100% { transform: translateY(110vh) translateX(30px); } }

        .lightning-overlay { position: fixed; top: 0; left: 0; width: 100%; height: 100%; background: #ffffff; pointer-events: none; z-index: 9998; opacity: 0; }
        .flash { animation: lightningStrike 0.5s ease-out; }
        @keyframes lightningStrike { 0%, 100% { opacity: 0; } 10%, 30% { opacity: 0.8; } 20% { opacity: 0; } }

        /* Main Container & Headers */
        .mainContainer { width: 100%; max-width: 900px; display: flex; flex-direction: column; align-items: center; padding: 3rem 2rem; z-index: 10; }
        @keyframes slideUpFade { from { opacity: 0; transform: translateY(40px); } to { opacity: 1; transform: translateY(0); } }
        .animate-item { opacity: 0; animation: slideUpFade 0.8s cubic-bezier(0.175, 0.885, 0.32, 1.275) forwards; }
        .delay-1 { animation-delay: 0.1s; } .delay-2 { animation-delay: 0.3s; } .delay-3 { animation-delay: 0.5s; }

        .header { text-align: center; margin-bottom: 2.5rem; margin-top: 1rem; }
        .center-logo { width: 140px; height: 140px; border-radius: 50%; margin-bottom: 1.5rem; box-shadow: 0 10px 40px rgba(0,0,0,0.3); border: 4px solid rgba(255, 255, 255, 0.7); object-fit: cover; backdrop-filter: blur(5px); }
        .header h1 { font-size: 3.5rem; font-weight: 900; margin-bottom: 0.5rem; letter-spacing: -1px; text-shadow: 0 4px 20px rgba(0, 0, 0, 0.4); }
        .header p { font-size: 1.2rem; color: rgba(255, 255, 255, 0.95); font-weight: 500; letter-spacing: 1px; text-transform: uppercase; }

        /* Search Bar & Buttons */
        .searchInput { display: flex; align-items: center; background: #ffffff; border-radius: 60px; padding: 0.8rem 0.8rem 0.8rem 2.5rem; width: 100%; max-width: 750px; position: relative; z-index: 20; box-shadow: 0 15px 35px rgba(0,0,0,0.4); transition: all 0.4s ease; margin-bottom: 2rem; }
        @keyframes aiGradientMove { 0% { background-position: 200% 0; } 100% { background-position: 0% 0; } }
        .searchInput::before { content: ""; position: absolute; inset: 0; border-radius: 60px; padding: 3px; background: linear-gradient(90deg, #4285f4, #a15bdf, #f272a1, #fbbc05, #4285f4); background-size: 200% 100%; animation: aiGradientMove 3s linear infinite; -webkit-mask: linear-gradient(#fff 0 0) content-box, linear-gradient(#fff 0 0); -webkit-mask-composite: xor; mask-composite: exclude; pointer-events: none; }
        .searchInput:focus-within { box-shadow: 0 25px 50px rgba(0,0,0,0.5); transform: translateY(-3px) scale(1.01); }
        .searchInput input { background: transparent; border: none; outline: none; color: #333333; font-size: 1.5rem; width: 100%; font-weight: 600; }
        .searchInput input::placeholder { color: #777777; font-weight: 400; }

        .voice-btn { background: transparent; border: none; outline: none; color: #999; font-size: 1.4rem; cursor: pointer; padding: 0 15px; transition: all 0.3s ease; }
        .voice-btn:hover { color: #a15bdf; transform: scale(1.1); }
        .voice-btn.listening { color: #ff4d4d; animation: micPulse 1s infinite; }
        @keyframes micPulse { 0% { transform: scale(1); } 50% { transform: scale(1.2); text-shadow: 0 0 10px rgba(255, 77, 77, 0.5); } 100% { transform: scale(1); } }

        @keyframes radarPing { 0% { box-shadow: 0 0 0 0 rgba(255, 255, 255, 0.6); } 70% { box-shadow: 0 0 0 20px rgba(255, 255, 255, 0); } 100% { box-shadow: 0 0 0 0 rgba(255, 255, 255, 0); } }
        .search-submit { background: #f0f0f0; border: none; outline: none; color: #a15bdf; width: 65px; height: 65px; border-radius: 50%; font-size: 1.8rem; cursor: pointer; display: flex; align-items: center; justify-content: center; transition: all 0.3s ease; flex-shrink: 0; animation: radarPing 2.5s infinite; position: relative; z-index: 2; margin-left: 5px;}
        .search-submit:hover { color: #4285f4; background: #e4e4e4; animation: none; box-shadow: 0 10px 25px rgba(0, 0, 0, 0.15); transform: scale(1.1) rotate(10deg); }

        /* Glassmorphism Weather Cards & Tilt */
        .weatherDetails { width: 100%; max-width: 750px; display: flex; flex-direction: column; gap: 1.5rem; }
        
        .tilt-card {
            background: rgba(255, 255, 255, 0.15);
            backdrop-filter: blur(25px); -webkit-backdrop-filter: blur(25px);
            border: 2px solid rgba(255, 255, 255, 0.25);
            border-radius: 30px; padding: 2rem;
            box-shadow: 0 15px 35px rgba(0,0,0,0.3), inset 0 0 15px rgba(255,255,255,0.05);
            color: white; text-shadow: 0 2px 5px rgba(0,0,0,0.4);
            transition: transform 0.5s cubic-bezier(0.25, 1, 0.5, 1);
            transform-style: preserve-3d;
        }

        body.day-mode .tilt-card { background: rgba(0, 0, 0, 0.15); }
        
        /* Non-tilting footer */
        .weather-footer { background: rgba(255, 255, 255, 0.15); backdrop-filter: blur(25px); -webkit-backdrop-filter: blur(25px); border: 2px solid rgba(255, 255, 255, 0.25); border-radius: 30px; padding: 2rem; box-shadow: 0 15px 35px rgba(0,0,0,0.3), inset 0 0 15px rgba(255,255,255,0.05); color: white; text-shadow: 0 2px 5px rgba(0,0,0,0.4); }
        body.day-mode .weather-footer { background: rgba(0, 0, 0, 0.15); }

        /* --- NEW: AI RECOMMENDATION CARD CSS --- */
        .ai-recommendation {
            display: flex;
            align-items: center;
            gap: 1.5rem;
            padding: 1.2rem 2rem;
        }
        .ai-icon i {
            font-size: 2.2rem;
            color: #fbbc05; /* A bright, smart yellow/gold color */
            text-shadow: 0 0 15px rgba(251, 188, 5, 0.5);
            animation: pulseIcon 2s infinite;
        }
        @keyframes pulseIcon {
            0% { transform: scale(1); } 50% { transform: scale(1.1); } 100% { transform: scale(1); }
        }
        .ai-text span {
            font-size: 0.8rem;
            letter-spacing: 2px;
            color: #e0e0e0;
            text-transform: uppercase;
            font-weight: 700;
        }
        .ai-text p {
            font-size: 1.1rem;
            font-weight: 500;
            margin-top: 0.2rem;
            line-height: 1.4;
        }

        .weather-top { display: flex; justify-content: space-between; align-items: flex-start; margin-bottom: 2rem; }
        .weather-label { font-size: 0.9rem; letter-spacing: 2px; text-transform: uppercase; opacity: 0.9; }
        .city-name { font-size: 3rem; font-weight: 800; margin: 0.5rem 0; }
        .location-badge { background: rgba(255,255,255,0.2); padding: 0.5rem 1rem; border-radius: 20px; font-weight: 600; display: flex; align-items: center; gap: 0.5rem; border: 1px solid rgba(255,255,255,0.4); }
        .temperature-section { display: flex; align-items: center; gap: 2rem; }
        .temperature h3 { font-size: 5.5rem; font-weight: 900; line-height: 1; margin-bottom: 0.2rem; }
        .temperature span { font-size: 2.5rem; vertical-align: super; }
        .mini-clouds { display: flex; gap: 0.5rem; margin-bottom: 0.5rem; margin-left: 0.5rem; opacity: 0.85; font-size: 1.2rem; }
        .mini-clouds i:nth-child(2) { transform: translateY(-3px); }
        .mini-clouds i:nth-child(3) { transform: translateY(2px); font-size: 1rem; }
        .temperature p { font-size: 1.5rem; text-transform: capitalize; margin-top: 0.2rem; margin-left: 0.5rem; color: #e0f7fa; }
        body.day-mode .temperature p { color: #ffffff; }
        .weather-stats { display: flex; gap: 1.5rem; }
        
        .stat-icon i { font-size: 2.5rem; color: rgba(255,255,255,0.9); }
        .stat-info span { font-size: 1rem; opacity: 0.9; }
        .stat-info h3 { font-size: 1.8rem; font-weight: 700; }
        
        .weather-footer { display: flex; justify-content: space-around; align-items: center; padding: 1.5rem; border-radius: 20px; }
        .footer-item { display: flex; align-items: center; gap: 1rem; font-size: 1.2rem; }
        .footer-item i { font-size: 2rem; }
        .footer-divider { width: 2px; height: 40px; background: rgba(255,255,255,0.3); }
        footer { margin-top: 3rem; color: rgba(255,255,255,0.7); font-size: 0.9rem; text-shadow: none; }

        @media (max-width: 768px) {
            .top-right-controls { top: 15px; right: 15px; }
            .top-logo { width: 40px; height: 40px; }
            .theme-btn { width: 35px; height: 35px; font-size: 1rem; }
            .header { margin-top: 4rem; }
            .center-logo { width: 110px; height: 110px; }
            .header h1 { font-size: 2.8rem; }
            .city-name { font-size: 2.2rem; }
            .temperature h3 { font-size: 4rem; }
            .weather-stats { flex-direction: column; }
            .searchInput { padding: 0.5rem 0.5rem 0.5rem 1.5rem; }
            .searchInput input { font-size: 1.2rem; }
            .search-submit { width: 55px; height: 55px; font-size: 1.4rem; }
            .voice-btn { font-size: 1.2rem; padding: 0 8px;}
            .weather-bg-icons { display: none; }
            .tilt-card { transform: none !important; }
            .ai-recommendation { flex-direction: column; text-align: center; gap: 0.5rem; }
        }
    </style>
</head>
<body>

    <div id="lightningOverlay" class="lightning-overlay"></div>

    <div class="top-right-controls animate-item delay-1">
        <button id="themeToggle" class="theme-btn" onclick="toggleTheme()" title="Toggle Day/Night Mode">
            <i id="themeIcon" class="fa-solid fa-sun"></i>
        </button>
        <img src="images/weather-logo.jpg" alt="Weather Logo Small" class="top-logo" onclick="toggleRain()" title="Make it rain!">
    </div>

    <div class="weather-bg-icons">
        <i class="fa-solid fa-cloud cloud-1"></i>
        <i class="fa-solid fa-cloud cloud-2"></i>
        <i class="fa-solid fa-cloud cloud-3"></i>
        <i class="fa-solid fa-wind wind-1"></i>
        <i class="fa-solid fa-wind wind-2"></i>
    </div>

    <main class="mainContainer">
        <header class="header animate-item delay-1">
            <img src="images/weather-logo.jpg" alt="Weather Logo" class="center-logo">
            <h1>Welcome to WeatherNow</h1>
            <p>Live Weather Information</p>
        </header>

        <form action="MyServlet" method="post" class="searchInput animate-item delay-2" id="weatherForm">
            <input type="text" placeholder="Search city..." id="searchInput" value="${city}" name="city" autocomplete="off">
            <button type="button" id="voiceBtn" class="voice-btn" title="Search by Voice">
                <i class="fa-solid fa-microphone"></i>
            </button>
            <button class="search-submit" type="submit">
                <i class="fa-solid fa-magnifying-glass"></i>
            </button>
        </form>

        <c:choose>
            <c:when test="${not empty errorMessage}">
                <div class="animate-item delay-3 tilt-card" style="text-align: center; margin-top: 1rem; color: #ff4d4d; background: rgba(255,255,255,0.9); padding: 2rem; border-radius: 20px; box-shadow: 0 10px 30px rgba(0,0,0,0.3);">
                    <i class="fa-solid fa-triangle-exclamation" style="font-size: 3rem; margin-bottom: 10px;"></i>
                    <h2 style="color: #333;">Oops!</h2>
                    <p style="font-weight: 500;">${errorMessage}</p>
                </div>
            </c:when>

            <c:when test="${not empty city}">
                <section class="weatherDetails animate-item delay-3">
                    
                    <div class="mainWeatherCard tilt-card">
                        <div class="weather-top">
                            <div>
                                <p class="weather-label">CURRENT WEATHER</p>
                                <h2 class="city-name">${city}</h2>
                                <div style="display: flex; flex-direction: column; gap: 0.3rem; margin-top: 0.5rem;">
                                    <p class="date" style="margin: 0;"><i class="fa-regular fa-calendar"></i> ${date}</p>
                                    <p class="time" style="margin: 0; font-size: 0.85rem; opacity: 0.8; letter-spacing: 1px;"><i class="fa-regular fa-clock"></i> ${time}</p>
                                </div>
                            </div>
                            <div class="location-badge"><i class="fa-solid fa-location-dot"></i> Live</div>
                        </div>

                        <div class="temperature-section">
                            <div class="weatherIcon">
                                <img src="" alt="Weather" id="weather-icon">
                                
                                <!-- HIDDEN INPUTS FOR OUR AI ENGINE TO READ -->
                                <input type="hidden" id="wc" value="${weatherCondition}">
                                <input type="hidden" id="tempVal" value="${temperature}">
                                
                            </div>
                            
                            <div class="temperature">
                                <h3>${temperature}<span>°C</span></h3>
                                <div class="mini-clouds">
                                    <i class="fa-solid fa-cloud"></i>
                                    <i class="fa-solid fa-cloud"></i>
                                    <i class="fa-solid fa-cloud"></i>
                                </div>
                                <p>${weatherCondition}</p>
                            </div>
                        </div>
                    </div>

                    <!-- --- NEW: SMART AI RECOMMENDATION PANEL --- -->
                    <div class="tilt-card ai-recommendation">
                        <div class="ai-icon">
                            <i id="aiSuggestIcon" class="fa-solid fa-robot"></i>
                        </div>
                        <div class="ai-text">
                            <span>Smart AI Suggestion</span>
                            <p id="aiSuggestText">Analyzing weather patterns...</p>
                        </div>
                    </div>

                    <div class="weather-stats">
                        <div class="weather-card tilt-card" style="display:flex; flex:1; align-items:center; gap:1.5rem; padding:1.5rem; border-radius:25px;">
                            <div class="stat-icon"><i class="fa-solid fa-droplet"></i></div>
                            <div class="stat-info"><span>Humidity</span><h3>${humidity}<small>%</small></h3></div>
                        </div>
                        <div class="weather-card tilt-card" style="display:flex; flex:1; align-items:center; gap:1.5rem; padding:1.5rem; border-radius:25px;">
                            <div class="stat-icon"><i class="fa-solid fa-wind"></i></div>
                            <div class="stat-info"><span>Wind Speed</span><h3>${windSpeed}<small> km/h</small></h3></div>
                        </div>
                    </div>

                    <div class="weather-footer">
                        <div class="footer-item">
                            <i class="fa-solid fa-cloud"></i>
                            <div><span>Condition</span><br><strong>${weatherCondition}</strong></div>
                        </div>
                        <div class="footer-divider"></div>
                        <div class="footer-item">
                            <i class="fa-solid fa-temperature-half"></i>
                            <div><span>Temp</span><br><strong>${temperature} °C</strong></div>
                        </div>
                    </div>
                </section>
            </c:when>
        </c:choose>

        <footer class="animate-item delay-3">
            <p>WeatherNow <span>•</span> Built by <strong>Bhushan Desale</strong></p>
        </footer>
    </main>

    <script src="myScript.js"></script>
    
    <script>
        /* --- 1. 3D CARD TILT PHYSICS ENGINE --- */
        const tiltCards = document.querySelectorAll('.tilt-card');
        tiltCards.forEach(card => {
            card.addEventListener('mouseenter', () => card.style.transition = 'none');
            card.addEventListener('mousemove', (e) => {
                const rect = card.getBoundingClientRect();
                const x = e.clientX - rect.left; const y = e.clientY - rect.top;
                const centerX = rect.width / 2; const centerY = rect.height / 2;
                const rotateX = ((y - centerY) / centerY) * -10; 
                const rotateY = ((x - centerX) / centerX) * 10;
                card.style.transform = `perspective(1000px) rotateX(${rotateX}deg) rotateY(${rotateY}deg) scale3d(1.02, 1.02, 1.02)`;
            });
            card.addEventListener('mouseleave', () => {
                card.style.transition = 'transform 0.5s cubic-bezier(0.25, 1, 0.5, 1)';
                card.style.transform = `perspective(1000px) rotateX(0deg) rotateY(0deg) scale3d(1, 1, 1)`;
            });
        });

        /* --- 2. THEME TOGGLE LOGIC --- */
        function toggleTheme() {
            const body = document.body;
            const themeIcon = document.getElementById('themeIcon');
            body.classList.toggle('day-mode');
            if (body.classList.contains('day-mode')) {
                themeIcon.classList.remove('fa-sun'); themeIcon.classList.add('fa-moon');
            } else {
                themeIcon.classList.remove('fa-moon'); themeIcon.classList.add('fa-sun');
            }
        }

        /* --- 3. WEATHER ANIMATIONS ENGINE --- */
        let effectInterval; let lightningInterval;
        function startRain() {
            clearInterval(effectInterval);
            effectInterval = setInterval(() => {
                const drop = document.createElement('div');
                drop.classList.add('rain-drop');
                drop.style.left = Math.random() * 100 + 'vw';
                const duration = Math.random() * 0.4 + 0.4; 
                drop.style.animationDuration = duration + 's';
                document.body.appendChild(drop);
                setTimeout(() => drop.remove(), duration * 1000);
            }, 20); 
        }
        function startSnow() {
            clearInterval(effectInterval);
            effectInterval = setInterval(() => {
                const flake = document.createElement('div');
                flake.classList.add('snowflake-item');
                const size = Math.random() * 8 + 4; 
                flake.style.width = size + 'px'; flake.style.height = size + 'px';
                flake.style.left = Math.random() * 100 + 'vw';
                const duration = Math.random() * 5 + 5; 
                flake.style.animationDuration = duration + 's';
                flake.style.opacity = Math.random() * 0.5 + 0.3;
                document.body.appendChild(flake);
                setTimeout(() => flake.remove(), duration * 1000);
            }, 100); 
        }
        function startLightning() {
            const overlay = document.getElementById('lightningOverlay');
            lightningInterval = setInterval(() => {
                overlay.classList.add('flash');
                setTimeout(() => overlay.classList.remove('flash'), 500);
            }, Math.random() * 10000 + 5000); 
        }

        let isManualRaining = false;
        function toggleRain() {
            if (isManualRaining) { clearInterval(effectInterval); isManualRaining = false; } 
            else { startRain(); isManualRaining = true; }
        }

        /* --- 4. SMART AUTO-BACKGROUND & AI RECOMMENDATION SYSTEM --- */
        window.addEventListener('load', () => {
            const wcInput = document.getElementById('wc');
            const tempInput = document.getElementById('tempVal');
            
            if (wcInput && tempInput) {
                const condition = wcInput.value.toLowerCase();
                const temp = parseInt(tempInput.value);
                
                // 1. Auto-Background Logic
                if (condition.includes('clear')) {
                    document.body.classList.add('day-mode');
                    document.getElementById('themeIcon').classList.replace('fa-sun', 'fa-moon');
                } 
                else if (condition.includes('rain') || condition.includes('drizzle')) { startRain(); } 
                else if (condition.includes('snow')) { startSnow(); } 
                else if (condition.includes('thunderstorm')) { startRain(); startLightning(); }

                // 2. AI Recommendation Logic
                const aiText = document.getElementById('aiSuggestText');
                const aiIcon = document.getElementById('aiSuggestIcon');
                
                if (condition.includes('rain') || condition.includes('drizzle') || condition.includes('thunderstorm')) {
                    aiText.innerText = "Don't forget your umbrella and raincoat today! It's going to be wet.";
                    aiIcon.className = "fa-solid fa-umbrella";
                } else if (condition.includes('snow')) {
                    aiText.innerText = "Freezing out there! Bundle up with a heavy winter coat and gloves.";
                    aiIcon.className = "fa-solid fa-mitten";
                } else if (temp > 30 && (condition.includes('clear') || condition.includes('sun'))) {
                    aiText.innerText = "Hot and sunny! Perfect weather, but don't forget your sunglasses and sunscreen.";
                    aiIcon.className = "fa-solid fa-sun-plant-wilt";
                } else if (temp < 15) {
                    aiText.innerText = "It's quite chilly. A warm jacket or sweater is a very good idea.";
                    aiIcon.className = "fa-solid fa-temperature-arrow-down";
                } else if (condition.includes('cloud') || condition.includes('haze') || condition.includes('mist')) {
                    aiText.innerText = "A bit gloomy and overcast outside. Great day for a cozy cup of coffee.";
                    aiIcon.className = "fa-solid fa-mug-hot";
                } else {
                    aiText.innerText = "Looks like a beautiful, pleasant day out there. Enjoy the weather!";
                    aiIcon.className = "fa-solid fa-face-smile-wink";
                }
            }
        });

        /* --- 5. THE "JARVIS" VOICE SEARCH --- */
        const voiceBtn = document.getElementById('voiceBtn');
        const searchInput = document.getElementById('searchInput');
        const weatherForm = document.getElementById('weatherForm');
        const SpeechRecognition = window.SpeechRecognition || window.webkitSpeechRecognition;

        if (SpeechRecognition) {
            const recognition = new SpeechRecognition();
            recognition.continuous = false; recognition.lang = 'en-US';

            voiceBtn.addEventListener('click', () => {
                recognition.start(); voiceBtn.classList.add('listening'); 
                searchInput.placeholder = "Listening... Speak now!"; searchInput.value = ""; 
            });

            recognition.onresult = (event) => {
                searchInput.value = event.results[0][0].transcript.replace(/[.]/g, ''); 
                weatherForm.submit(); 
            };

            recognition.onspeechend = () => {
                recognition.stop(); voiceBtn.classList.remove('listening');
                searchInput.placeholder = "Search city...";
            };

            recognition.onerror = () => {
                voiceBtn.classList.remove('listening'); searchInput.placeholder = "Search city...";
            };
        } else {
            voiceBtn.style.display = 'none'; 
        }
    </script>
</body>
</html>