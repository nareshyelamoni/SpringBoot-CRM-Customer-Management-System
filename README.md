# Spring Boot CRM – Customer Management System

A full-stack Customer Relationship Management (CRM) web application developed using Java, Spring Boot, Spring MVC, Spring Data JPA, Hibernate, JSP, JSTL, CSS, and MySQL.

The application allows users to register, view, update, and delete customer records through a user-friendly web interface. It follows MVC and layered architecture to ensure maintainability and separation of concerns.

## Project Overview

The main objective of this project is to demonstrate full-stack Java web application development with database integration, server-side rendering, dependency injection, and complete CRUD functionality.

## Features

- Register new customers.
- View all customer records.
- Retrieve customers by ID.
- Update existing customer information.
- Delete customer records.
- Automatic customer ID generation.
- Dynamic customer dashboard using JSP and JSTL.
- Automatic form data binding.
- MySQL database integration.
- CSS-based user interface.
- Post-Redirect-Get (PRG) design pattern.
- Layered application architecture.

## Technologies Used

| Technology | Purpose |
|---|---|
| Java | Programming language |
| Spring Boot | Application development |
| Spring MVC | Web application architecture |
| Spring Data JPA | Database operations |
| Hibernate | Object Relational Mapping |
| JSP | Server-side view rendering |
| JSTL | Dynamic content rendering |
| HTML | Web page structure |
| CSS | User interface styling |
| MySQL | Relational database |
| Maven | Dependency and build management |
| Apache Tomcat | Web server |
| Git and GitHub | Version control |
| Eclipse IDE | Development environment |

## System Architecture

```text
Client / Browser
       |
       v
DispatcherServlet
       |
       v
Controller Layer
(CustomerController)
       |
       v
Service Layer
(ICustomerService, CustomerService)
       |
       v
Repository Layer
(ICustomerRepo)
       |
       v
Spring Data JPA / Hibernate
       |
       v
MySQL Database
```

The controller retrieves data through the service and repository layers, adds the data to the Spring MVC Model, and returns a logical view name. The View Resolver locates the JSP page, which generates the HTML response.

## Project Structure

```text
SpringCRMWebApp/
|
|-- src/main/java/
|   |-- com.naresh.controller/
|   |   |-- CustomerController.java
|   |
|   |-- com.naresh.model/
|   |   |-- Customer.java
|   |
|   |-- com.naresh.repo/
|   |   |-- ICustomerRepo.java
|   |
|   |-- com.naresh.service/
|       |-- ICustomerService.java
|       |-- CustomerService.java
|
|-- src/main/resources/
|   |-- static/
|   |   |-- style.css
|   |-- application.properties
|
|-- src/main/webapp/
|   |-- view/
|       |-- customerinfo.jsp
|       |-- showform.jsp
|       |-- updateForm.jsp
|
|-- docs/
|   |-- CRM_Project_Report_Final.pdf
|
|-- .gitignore
|-- pom.xml
|-- README.md
```

## Application Modules

### 1. Customer Registration

Users can register new customers by entering their first name, last name, and city.

Spring MVC binds the submitted form data to a Customer object, and Spring Data JPA persists the record in MySQL.

### 2. Customer Dashboard

Displays all customer records retrieved from the database using the `findAll()` repository method.

JSP and JSTL are used to dynamically display the records in an HTML table.

### 3. Customer Update

Retrieves an existing customer using their unique ID and displays the current information in a pre-populated form.

A hidden ID field preserves the customer identity during form submission.

### 4. Customer Deletion

Deletes a customer record using the `deleteById()` repository method and redirects the user to the updated customer dashboard.

## CRUD Operations

| Operation | Repository Method | Database Operation |
|---|---|---|
| Create | `save()` | INSERT |
| Read All | `findAll()` | SELECT |
| Read by ID | `findById()` | SELECT |
| Update | `save()` | UPDATE |
| Delete | `deleteById()` | DELETE |

## Application Endpoints

| HTTP Method | Endpoint | Description |
|---|---|---|
| GET | `/cxinfo` | Display all customers |
| GET | `/showForm` | Display registration form |
| POST | `/registerCustomer` | Register or update customer |
| GET | `/updateForm?cxid=1` | Retrieve customer and display update form |
| GET* | `/deleteForm?cxid=1` | Delete customer in the original implementation |

*The original implementation uses GET for deletion. For improved HTTP semantics and safety, deletion should use POST for JSP forms or DELETE for REST APIs.*

## Database Design

**Database Name:** `naresh_data`

**Table Name:** `customer`

| Column | Data Type | Description |
|---|---|---|
| id | INT | Primary key, generated ID |
| first_name | VARCHAR | Customer first name |
| last_name | VARCHAR | Customer last name |
| city | VARCHAR | Customer city |

Hibernate manages the database schema using the JPA entity configuration.

## Installation and Setup

### Prerequisites

- JDK compatible with the project's Spring Boot version
- Maven
- MySQL Server
- Eclipse IDE or IntelliJ IDEA
- Git

### Step 1: Clone the Repository

```bash
git clone https://github.com/nareshyelamoni/SpringBoot-CRM-Customer-Management-System.git

cd SpringBoot-CRM-Customer-Management-System
```

### Step 2: Create the MySQL Database

```sql
CREATE DATABASE IF NOT EXISTS naresh_data;
```

### Step 3: Configure the Application

Update `src/main/resources/application.properties`:

```properties
spring.application.name=SpringCRMWebApp

spring.mvc.view.prefix=/view/
spring.mvc.view.suffix=.jsp

server.servlet.context-path=/CRMAPP
server.port=8484

spring.datasource.url=jdbc:mysql://localhost:3307/naresh_data
spring.datasource.username=root
spring.datasource.password=${DB_PASSWORD}

spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
```

Set the `DB_PASSWORD` environment variable with your local MySQL password.

Change the MySQL port if your database server uses a different port.

### Step 4: Build and Run the Application

```bash
mvn clean install
mvn spring-boot:run
```

Alternatively, import the project as an existing Maven project in Eclipse and run the Spring Boot main class.

### Step 5: Access the Application

Open the following URL in your browser:

http://localhost:8484/CRMAPP/cxinfo

## Application Workflow

```text
Browser Request
      |
      v
DispatcherServlet
      |
      v
CustomerController
      |
      v
CustomerService
      |
      v
ICustomerRepo
      |
      v
Hibernate / MySQL
      |
      v
Controller / Model
      |
      v
View Resolver
      |
      v
JSP Page
      |
      v
HTML Response
```

## Key Concepts Implemented

- Object-Oriented Programming (OOP)
- Spring IoC Container
- Dependency Injection
- Field Injection
- Setter Injection
- MVC Design Pattern
- Layered Architecture
- Spring Boot Auto-Configuration
- DispatcherServlet
- Spring MVC View Resolver
- Spring MVC Model
- Automatic Form Data Binding
- Request Parameter Handling
- Spring Data JPA Repository
- Hibernate ORM
- Entity Mapping
- JSP and JSTL
- CRUD Operations
- Post-Redirect-Get Pattern

## Testing Results

| Test Case | Status |
|---|---|
| Customer registration | Passed |
| Display all customers | Passed |
| Retrieve customer by ID | Passed |
| Update customer information | Passed |
| Delete customer | Passed |
| MySQL database connectivity | Passed |
| JSP view resolution | Passed |

Core CRUD functionality was manually tested successfully during development.

## Troubleshooting

### JSP View Not Found – HTTP 404

During development, the application encountered the following error:

```text
JSP file [/view/updateForm.jsp] not found
```

**Root Cause:** Capitalization mismatch between the controller's returned view name and the JSP filename.

**Solution:** Corrected the view name to match the actual JSP filename.

**Status:** Resolved.

## Project Documentation

The complete project report includes system architecture, database design, source code, UML diagrams, CRUD workflows, testing results, and interview preparation questions.

[Download Complete CRM Project Report (PDF)](docs/CRM_Project_Report_Final.pdf)

## Future Enhancements

- Spring Security authentication and authorization.
- Customer search and filtering.
- Pagination and sorting.
- Form validation using Jakarta Bean Validation.
- Global exception handling.
- REST API development.
- ReactJS frontend integration.
- Improved HTTP methods for customer deletion.
- JUnit and Mockito testing.
- Docker containerization.
- Cloud deployment.

## Learning Outcomes

Through this project, I gained practical experience in developing a full-stack Java web application, implementing layered architecture, integrating MySQL with Spring Data JPA, handling HTTP requests, and performing database CRUD operations using Hibernate.

## Author

**Yelamoni Naresh**

MCA Graduate | Java Full Stack Developer Aspirant

Skills: Java, Spring Boot, Spring MVC, Spring Data JPA, Hibernate, MySQL, HTML, CSS, JavaScript, Git and GitHub.

GitHub: [nareshyelamoni](https://github.com/nareshyelamoni)

---

Developed as part of my Java Full Stack Development learning journey.