<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <!DOCTYPE html>
    <html lang="en">

    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>User Manual - Ocean View Resort</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <link href="https://fonts.googleapis.com/css2?family=Outfit:wght@300;400;600;700&display=swap" rel="stylesheet">
        <style>
            :root {
                --primary: #4318FF;
                --primary-light: #F4F7FE;
                --secondary: #2B3674;
                --accent: #FFCE20;
                --white: #FFFFFF;
                --gray-100: #F7FAFC;
                --gray-200: #EDF2F7;
                --gray-400: #A3AED0;
                --gray-600: #4A5568;
                --glass: rgba(255, 255, 255, 0.85);
                --shadow: 0 10px 30px rgba(43, 54, 116, 0.08);
                --transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
            }

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                scroll-behavior: smooth;
            }

            body {
                background-color: var(--primary-light);
                font-family: 'Outfit', sans-serif;
                color: var(--secondary);
                overflow-x: hidden;
                line-height: 1.6;
            }

            /* --- Custom Scrollbar --- */
            ::-webkit-scrollbar {
                width: 8px;
            }

            ::-webkit-scrollbar-track {
                background: var(--primary-light);
            }

            ::-webkit-scrollbar-thumb {
                background: var(--gray-400);
                border-radius: 10px;
            }

            ::-webkit-scrollbar-thumb:hover {
                background: var(--primary);
            }

            /* --- Layout --- */
            .wrapper {
                display: grid;
                grid-template-columns: 280px 1fr;
                min-height: 100vh;
            }

            /* --- Sidebar Navigation --- */
            .sidebar-nav {
                background: var(--white);
                padding: 40px 20px;
                height: 100vh;
                position: sticky;
                top: 0;
                border-right: 1px solid var(--gray-200);
                display: flex;
                flex-direction: column;
                gap: 30px;
                z-index: 100;
            }

            .brand-section {
                display: flex;
                align-items: center;
                gap: 12px;
                padding: 0 15px;
                margin-bottom: 20px;
            }

            .brand-icon {
                font-size: 24px;
                color: var(--primary);
                background: var(--primary-light);
                padding: 10px;
                border-radius: 12px;
            }

            .brand-name {
                font-weight: 700;
                font-size: 20px;
            }

            .nav-list {
                list-style: none;
                display: flex;
                flex-direction: column;
                gap: 8px;
            }

            .nav-link {
                display: flex;
                align-items: center;
                gap: 12px;
                padding: 12px 15px;
                border-radius: 12px;
                text-decoration: none;
                color: var(--gray-400);
                font-weight: 600;
                transition: var(--transition);
            }

            .nav-link:hover,
            .nav-link.active {
                background: var(--primary-light);
                color: var(--primary);
            }

            .nav-link i {
                font-size: 18px;
            }

            .btn-back-main {
                margin-top: auto;
                background: var(--secondary);
                color: white !important;
            }

            /* --- Main Content --- */
            .main-container {
                padding: 40px 60px;
                max-width: 1100px;
            }

            /* --- Header / Search --- */
            .header {
                display: flex;
                justify-content: space-between;
                align-items: center;
                margin-bottom: 50px;
                animation: fadeInDown 0.8s ease;
            }

            .header-title h1 {
                font-size: 36px;
                font-weight: 700;
                margin-bottom: 5px;
            }

            .header-title p {
                color: var(--gray-400);
                font-size: 16px;
            }

            .search-box {
                position: relative;
                width: 350px;
            }

            .search-box input {
                width: 100%;
                padding: 14px 20px 14px 45px;
                border: none;
                border-radius: 15px;
                background: var(--white);
                box-shadow: var(--shadow);
                font-family: inherit;
                font-size: 15px;
                outline: none;
                transition: var(--transition);
            }

            .search-box input:focus {
                box-shadow: 0 15px 35px rgba(67, 24, 255, 0.12);
            }

            .search-box i {
                position: absolute;
                left: 18px;
                top: 50%;
                transform: translateY(-50%);
                color: var(--gray-400);
            }

            /* --- Section Styling --- */
            .section {
                margin-bottom: 60px;
                scroll-margin-top: 40px;
                animation: fadeInUp 0.8s ease backwards;
            }

            .section-header {
                display: flex;
                align-items: center;
                gap: 15px;
                margin-bottom: 25px;
            }

            .section-header i {
                background: var(--primary);
                color: white;
                padding: 12px;
                border-radius: 12px;
                font-size: 20px;
            }

            .section-header h2 {
                font-size: 28px;
                font-weight: 700;
            }

            /* --- Interactive Cards --- */
            .grid {
                display: grid;
                grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
                gap: 25px;
            }

            .card {
                background: var(--glass);
                backdrop-filter: blur(10px);
                padding: 30px;
                border-radius: 20px;
                box-shadow: var(--shadow);
                border: 1px solid var(--white);
                transition: var(--transition);
                position: relative;
                overflow: hidden;
            }

            .card::before {
                content: '';
                position: absolute;
                top: 0;
                left: 0;
                width: 4px;
                height: 0;
                background: var(--primary);
                transition: var(--transition);
            }

            .card:hover {
                transform: translateY(-5px);
                box-shadow: 0 20px 40px rgba(43, 54, 116, 0.12);
            }

            .card:hover::before {
                height: 100%;
            }

            .card h3 {
                font-size: 20px;
                margin-bottom: 15px;
                color: var(--secondary);
                display: flex;
                align-items: center;
                gap: 10px;
            }

            .card p,
            .card li {
                color: var(--gray-600);
                font-size: 15px;
                margin-bottom: 10px;
            }

            .card ul {
                padding-left: 20px;
                margin-top: 10px;
            }

            /* --- Floating Button --- */
            .back-to-top {
                position: fixed;
                bottom: 30px;
                right: 30px;
                background: var(--primary);
                color: white;
                width: 50px;
                height: 50px;
                border-radius: 50%;
                display: flex;
                align-items: center;
                justify-content: center;
                cursor: pointer;
                box-shadow: 0 5px 15px rgba(67, 24, 255, 0.4);
                opacity: 0;
                visibility: hidden;
                transition: var(--transition);
                z-index: 1000;
            }

            .back-to-top.show {
                opacity: 1;
                visibility: visible;
            }

            /* --- Animations --- */
            @keyframes fadeInDown {
                from {
                    opacity: 0;
                    transform: translateY(-20px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            @keyframes fadeInUp {
                from {
                    opacity: 0;
                    transform: translateY(20px);
                }

                to {
                    opacity: 1;
                    transform: translateY(0);
                }
            }

            /* --- Responsive --- */
            @media (max-width: 992px) {
                .wrapper {
                    grid-template-columns: 1fr;
                }

                .sidebar-nav {
                    display: none;
                }

                .main-container {
                    padding: 30px;
                }

                .header {
                    flex-direction: column;
                    gap: 20px;
                    text-align: center;
                }

                .search-box {
                    width: 100%;
                }
            }
        </style>
    </head>

    <body>

        <div class="wrapper">
            <!-- Sidebar Navigation -->
            <aside class="sidebar-nav">
                <div class="brand-section">
                    <i class="fa-solid fa-hotel brand-icon"></i>
                    <span class="brand-name">Ocean View</span>
                </div>

                <nav>
                    <ul class="nav-list">
                        <li><a href="#getting-started" class="nav-link active" data-section="getting-started"><i
                                    class="fa-solid fa-rocket"></i> Getting Started</a></li>
                        <li><a href="#reservations" class="nav-link" data-section="reservations"><i
                                    class="fa-solid fa-calendar-check"></i> Reservations</a></li>
                        <li><a href="#guests" class="nav-link" data-section="guests"><i class="fa-solid fa-users"></i>
                                Guest Records</a></li>
                        <li><a href="#billing" class="nav-link" data-section="billing"><i
                                    class="fa-solid fa-file-invoice-dollar"></i> Billing</a></li>
                        <li><a href="#reports" class="nav-link" data-section="reports"><i
                                    class="fa-solid fa-chart-pie"></i> Analytics</a></li>
                    </ul>
                </nav>

                <a href="<%= request.getContextPath() %>/DashboardServlet" class="nav-link btn-back-main">
                    <i class="fa-solid fa-arrow-left-long"></i> Back to System
                </a>
            </aside>

            <!-- Main Content -->
            <main class="main-container">
                <header class="header">
                    <div class="header-title">
                        <h1>Resource Center</h1>
                        <p>Welcome to Ocean View Resort technical documentation.</p>
                    </div>
                    <div class="search-box">
                        <i class="fa-solid fa-magnifying-glass"></i>
                        <input type="text" id="manualSearch" placeholder="Search functionality, tips, or guides..."
                            onkeyup="filterContent()">
                    </div>
                </header>

                <!-- Getting Started -->
                <section class="section" id="getting-started">
                    <div class="section-header">
                        <i class="fa-solid fa-rocket"></i>
                        <h2>Getting Started</h2>
                    </div>
                    <div class="grid">
                        <div class="card">
                            <h3><i class="fa-solid fa-compass"></i> Navigation</h3>
                            <p>The sidebar provides quick access to all core modules. Use the dashboard for a bird's-eye
                                view of your property's daily operations.</p>
                        </div>
                        <div class="card">
                            <h3><i class="fa-solid fa-lightbulb"></i> Pro Tip</h3>
                            <p>Use the search bar on top of the dashboard to quickly locate specific guests by name or
                                reservation IDs.</p>
                        </div>
                    </div>
                </section>

                <!-- Reservations -->
                <section class="section" id="reservations">
                    <div class="section-header">
                        <i class="fa-solid fa-calendar-check"></i>
                        <h2>Reservations Management</h2>
                    </div>
                    <div class="grid">
                        <div class="card">
                            <h3><i class="fa-solid fa-plus-circle"></i> New Bookings</h3>
                            <p>Creating reservations is handled through the "New Reservation" page. You'll need:</p>
                            <ul>
                                <li>Accurate guest contact details.</li>
                                <li>Selected Room Type (Suites vs. Standard).</li>
                                <li>Check-in and Check-out dates.</li>
                            </ul>
                        </div>
                        <div class="card">
                            <h3><i class="fa-solid fa-right-to-bracket"></i> Check-in Flow</h3>
                            <p>When guests arrive, locate them in the dashboard list and click the **Check-in** action
                                button. This activates the room and updates the cleaning status.</p>
                        </div>
                        <div class="card">
                            <h3><i class="fa-solid fa-right-from-bracket"></i> Check-out Flow</h3>
                            <p>On departure, trigger the check-out from the dashboard. This will automatically redirect
                                you to the **Billing** module to finalize payment.</p>
                        </div>
                    </div>
                </section>

                <!-- Guests -->
                <section class="section" id="guests">
                    <div class="section-header">
                        <i class="fa-solid fa-users"></i>
                        <h2>Guest Relationship Management</h2>
                    </div>
                    <div class="grid">
                        <div class="card">
                            <h3><i class="fa-solid fa-address-book"></i> Guest Profiles</h3>
                            <p>View historical data for every guest. Access their past stays, total spending, and
                                specific preferences recorded by staff.</p>
                        </div>
                        <div class="card">
                            <h3><i class="fa-solid fa-medal"></i> Loyalty & VIP</h3>
                            <p>Identify VIP guests by the special badge in the Guest Records. These are high-value
                                customers who have stayed more than 3 times.</p>
                        </div>
                    </div>
                </section>

                <!-- Billing -->
                <section class="section" id="billing">
                    <div class="section-header">
                        <i class="fa-solid fa-file-invoice-dollar"></i>
                        <h2>Billing & Financials</h2>
                    </div>
                    <div class="grid">
                        <div class="card">
                            <h3><i class="fa-solid fa-calculator"></i> Invoice Generation</h3>
                            <p>The system calculates nights stayed, taxes (12%), and service fees automatically. Review
                                strictly before marking as paid.</p>
                        </div>
                        <div class="card">
                            <h3><i class="fa-solid fa-print"></i> PDF Export</h3>
                            <p>Professional PDF receipts can be generated for guests upon request. Ensure the
                                reservation is marked as "Checked Out" first.</p>
                        </div>
                    </div>
                </section>

                <!-- Analytics -->
                <section class="section" id="reports">
                    <div class="section-header">
                        <i class="fa-solid fa-chart-pie"></i>
                        <h2>System Analytics</h2>
                    </div>
                    <div class="grid">
                        <div class="card">
                            <h3><i class="fa-solid fa-arrow-trend-up"></i> Occupancy Metrics</h3>
                            <p>Monitor real-time room availability. A healthy resort target is above 85% occupancy
                                during peak seasons.</p>
                        </div>
                        <div class="card">
                            <h3><i class="fa-solid fa-vault"></i> Revenue Tracking</h3>
                            <p>View detailed month-over-month revenue growth. Reports are filtered by settled invoices
                                only.</p>
                        </div>
                    </div>
                </section>

                <footer
                    style="margin-top: 100px; text-align: center; color: var(--gray-400); font-size: 14px; padding-bottom: 40px;">
                    <p>&copy; 2026 Ocean View Resort Management System. Designed for Excellence.</p>
                </footer>
            </main>
        </div>

        <!-- Floating Back to Top -->
        <div class="back-to-top" id="backToTop" onclick="scrollToTop()">
            <i class="fa-solid fa-arrow-up"></i>
        </div>

        <script>
            // --- content search/filter ---
            function filterContent() {
                let input = document.getElementById('manualSearch').value.toLowerCase();
                let cards = document.getElementsByClassName('card');
                let sections = document.getElementsByClassName('section');

                for (let card of cards) {
                    let text = card.textContent.toLowerCase();
                    if (text.includes(input)) {
                        card.style.display = "";
                        card.closest('.section').style.display = "";
                    } else {
                        card.style.display = "none";
                    }
                }

                // Hide empty sections
                for (let section of sections) {
                    let visibleCards = section.querySelectorAll('.card[style="display: \'\';"], .card[style="display: \"\";"]');
                    let hasVisible = false;
                    section.querySelectorAll('.card').forEach(c => {
                        if (c.style.display !== 'none') hasVisible = true;
                    });
                    section.style.display = hasVisible ? "" : "none";
                }
            }

            // --- Active Nav Highlighting ---
            const sections = document.querySelectorAll('.section');
            const navLinks = document.querySelectorAll('.nav-link');

            window.addEventListener('scroll', () => {
                let current = "";
                sections.forEach(section => {
                    const sectionTop = section.offsetTop;
                    const sectionHeight = section.clientHeight;
                    if (pageYOffset >= (sectionTop - 100)) {
                        current = section.getAttribute('id');
                    }
                });

                navLinks.forEach(link => {
                    link.classList.remove('active');
                    if (link.getAttribute('data-section') === current) {
                        link.classList.add('active');
                    }
                });

                // Floating button visibility
                const btt = document.getElementById('backToTop');
                if (window.pageYOffset > 300) {
                    btt.classList.add('show');
                } else {
                    btt.classList.remove('show');
                }
            });

            function scrollToTop() {
                window.scrollTo({ top: 0, behavior: 'smooth' });
            }
        </script>

    </body>

    </html>