# Bookizon - JSP Servlet MySQL Java Library Management System by Suparna Das

Bookizon is a Library Management System developed using **Java, JSP, Servlets, JDBC, and MySQL**. The application provides a simple and efficient platform for managing library operations such as book management, user registration, book issuing, and returning. It follows the **MVC architecture** to maintain a clean separation between the presentation layer, business logic, and database operations.

---

## Features

### Admin

- Secure admin login
- Add, update, and delete books
- Manage book inventory
- View registered users
- Track issued and returned books

### User

- User registration and login
- Browse available books
- Search books by title or author
- Issue and return books
- View borrowing history
- Update profile information

---

## Tech Stack

- Java
- JSP
- Servlets
- JDBC
- MySQL
- HTML5
- CSS3
- Bootstrap
- JavaScript
- Apache Tomcat

---

## Project Structure

```text
Bookizon/
├── src/
│   ├── controller/
│   ├── dao/
│   ├── model/
│   └── utility/
├── WebContent/
│   ├── css/
│   ├── js/
│   ├── images/
│   ├── admin/
│   ├── user/
│   └── WEB-INF/
├── database/
│   └── library.sql
└── README.md
```

---

## Installation

1. Clone the repository.

```bash
git clone https://github.com/Das-Suparna/Bookizon---JSP-Servlet-MYSQL-Java-Library-Management-System---Suparna_Das.git
```

2. Import the project into Eclipse as a **Dynamic Web Project**.

3. Create a MySQL database.

```sql
CREATE DATABASE bookizon;
```

4. Import the provided SQL file into the newly created database.

5. Update the database credentials in the JDBC configuration.

```java
String url = "jdbc:mysql://localhost:3306/bookizon";
String username = "root";
String password = "";
```

6. Add the **MySQL JDBC Driver** to the project's build path.

7. Deploy the project on **Apache Tomcat**.

8. Open the application in your browser.

```text
http://localhost:8080/Bookizon
```

---

## Key Features

- MVC Architecture
- CRUD Operations
- User Authentication
- Session Management
- JDBC Database Connectivity
- Responsive User Interface

---

## Future Enhancements

- Fine calculation for overdue books
- Book reservation system
- Email notifications
- PDF report generation
- Dashboard analytics
- Role-based access control

---

## Author

**Suparna Das**

---

## License

This project is intended for educational and learning purposes. Feel free to modify and use it according to your requirements.
