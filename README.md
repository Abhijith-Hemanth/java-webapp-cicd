# Java Web Application · CI/CD Pipeline Demo

A small, dependency-free Java web application packaged as a WAR for Apache Tomcat 10. Its responsive landing page highlights a typical beginner DevOps toolchain.

## Prerequisites

- JDK 21
- Apache Maven 3.8+
- Apache Tomcat 10 (Jakarta EE 9 or later)

## Build

```bash
mvn clean package
```

The deployable artifact is `target/java-webapp-cicd.war`. Copy it to Tomcat's `webapps` directory and start Tomcat. The page will be available at `http://localhost:8080/java-webapp-cicd/`.

## Project layout

```text
src/main/webapp/
├── css/style.css     # Responsive page styling (plain CSS)
└── index.jsp         # Landing page
pom.xml               # Maven coordinates and WAR build configuration
```

The app uses JSP only as the web entry page and requires no Java libraries at runtime. Tomcat 10 supplies the JSP engine.
