# 🌊 Ocean View Resort Management System

A premium, full-stack resort management application built with Java, Jakarta EE, and JSP. This system provides a comprehensive solution for managing reservations, guests, room types, and financial reporting with a modern, responsive user interface.

## ✨ Key Features

- **🔐 Secure Authentication**: Role-based access control with secure login and signup functionality.
- **📊 Interactive Dashboard**: Real-time overview of resort operations, statistics, and quick actions.
- **📅 Reservation Management**: Seamlessly add, view, and manage room reservations.
- **👥 Guest Records**: Centralized guest database with detailed history and VIP tracking.
- **🏨 Room Type Management**: Manage different categories of rooms, pricing, and occupancy limits.
- **💰 Billing & Reports**: Generate detailed bills and view financial reports, including monthly revenue and daily occupancy rates.
- **📱 Responsive Design**: Fully optimized for mobile, tablet, and desktop viewing with modern CSS techniques.

## 🛠️ Technology Stack

- **Backend**: Java 21 (JDK), Jakarta EE 10 (Servlets & JSP)
- **Database**: MySQL / SQL (via JDBC)
- **Server**: Apache Tomcat 11.0
- **Frontend**: JSP, Vanilla CSS, JavaScript
- **Testing**: JUnit 5

## 📂 Project Structure

```text
ocean_view_resort/
├── src/main/java/
│   ├── controller/      # Servlet handlers for HTTP requests
│   ├── daos/            # Data Access Objects for DB operations
│   ├── models/          # POJOs representing system entities
│   ├── Utils/           # Utility classes (e.g., DBConnection)
│   └── testing/         # Unit and integration tests
├── src/main/webapp/
│   ├── MainPages/       # Main JSP views and CSS assets
│   ├── loginandsignup/  # Authentication related pages
│   └── WEB-INF/         # Configuration and web descriptors
└── README.md            # You are here!
```

## 🚀 Setup & Installation

### Prerequisites
- **JDK 21** or higher
- **Apache Tomcat 11.0**
- **MySQL Server**
- **Eclipse IDE** (recommended for Web Project Facets)

### Instructions
1. **Clone the repository**:
   ```bash
   git clone https://github.com/SantaLK/Oceanview.git
   ```
2. **Database Setup**:
   - Create a MySQL database named `ocean_view_resort`.
   - Run the provided SQL scripts (if available) to set up tables.
   - Configure your credentials in `src/main/java/Utils/DBConnection.java`.
3. **IDE Configuration**:
   - Import the project into Eclipse as an "Existing Project".
   - Ensure the project facet is set to **Dynamic Web Module 6.0/5.0**.
   - Add **Apache Tomcat v11.0** to the Targeted Runtimes.
4. **Run the App**:
   - Right-click on the project -> `Run As` -> `Run on Server`.
   - The application will be accessible at `http://localhost:8080/ocean_view_resort`.

## 📖 Usage

- **Login**: Access the system using your administrator credentials.
- **Dashboard**: Use the dashboard to see current occupancy and revenue at a glance.
- **Reservations**: Navigate to "Add Reservation" to check-in new guests.
- **Reports**: Visit the "Billing & Reports" section to download or view financial performance.

## 🏗️ System Architecture

The Ocean View Resort Management System follows a classic **Model-View-Controller (MVC)** architectural pattern:

- **View (JSP/CSS/JS)**: Dynamic web pages that handle user interaction and display data.
- **Controller (Jakarta Servlets)**: The logic layer that processes HTTP requests, communicates with DAOs, and routes to appropriate views.
- **Model (Plain Old Java Objects - POJOs)**: Representations of system entities (User, Reservation, Room, etc.).
- **Data Access Layer (DAOs)**: Handles all direct interactions with the MySQL database using JDBC.

```mermaid
graph TD
    A[User Browser] -->|HTTP Requests| B[Jakarta Servlets]
    B -->|Fetch/Update Data| C[DAOs]
    C -->|SQL Queries| D[(MySQL Database)]
    B -->|Forward Data| E[JSP Views]
    E -->|Rendered HTML| A
```

## ⚙️ Database Initialization

The system uses a MySQL database named `ocean_view_db`.

1. **Create Database**:
   ```sql
   CREATE DATABASE ocean_view_db;
   USE ocean_view_db;
   ```
2. **Setup Tables**: Run the initialization scripts found in the `resources/sql` (if provided) or manually create tables for `users`, `reservations`, `guests`, and `room_types`.
3. **Configure Connection**:
   - Open `src/main/java/Utils/DBConnection.java`.
   - Update the `URL`, `USERNAME`, and `PASSWORD` constants to match your local MySQL configuration.

## 📦 Deployment Instructions

### Option 1: Running via Eclipse (Development)
1. Right-click the project -> **Run As** -> **Run on Server**.
2. Select **Apache Tomcat v11.0**.
3. Finish to launch the application.

### Option 2: Deploying to Production (.WAR file)
1. **Generate WAR**: 
   - Right-click the project -> **Export** -> **WAR file**.
   - Select a destination (e.g., `ocean_view_resort.war`).
2. **Deploy to Tomcat**:
   - Copy the generated `.war` file.
   - Navigate to your Tomcat installation's `webapps/` directory.
   - Paste the `.war` file there.
   - Start/Restart Tomcat: `bin/startup.sh` (Linux/macOS) or `bin/startup.bat` (Windows).
3. **Access**: Navigate to `http://your-server-ip:8080/ocean_view_resort`.

## 🧪 Automated Testing

The project includes a JUnit 5 test suite to ensure system reliability and data integrity.

### Running Tests in Eclipse
1. Navigate to `src/main/java/testing/`.
2. Right-click on a test file (e.g., `UserTest.java`) or the `testing` package.
3. Select **Run As** -> **JUnit Test**.
4. View results in the JUnit window.

### Running Tests via Terminal (Maven)
If using Maven, run the following command from the project root:
```bash
mvn test
```

---
## 🤝 Contributing

Contributions are welcome! If you have suggestions for new features or improvements, please feel free to:
1. Fork the Project
2. Create your Feature Branch (`git checkout -b feature/AmazingFeature`)
3. Commit your Changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the Branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## 📄 License

Distributed under the MIT License. See `LICENSE` for more information.

---
*Developed with ❤️ for Ocean View Resort.*
