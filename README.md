# ServletDemo

A beginner-friendly Java Servlet and JSP web application built with Maven. It targets Apache Tomcat 10.1 and uses the Jakarta Servlet API.

## Requirements

- JDK 17 or later (this project is compiled with Java 17 compatibility; JDK 22 works)
- Maven 3.9 or later
- Apache Tomcat 10.1

## Project structure

```text
ServletDemo/
├── pom.xml
├── src/main/java/com/vipul/servlet/HelloServlet.java
└── src/main/webapp/
    ├── index.jsp
    ├── css/style.css
    └── WEB-INF/web.xml
```

## How it works

`index.jsp` is the welcome page. Its button opens the `HelloServlet`, which handles a GET request, returns a UTF-8 HTML page, and shows the current server date and time.

The servlet mapping is `/hello`, configured in `src/main/webapp/WEB-INF/web.xml`.

## Build

From the project root, run:

```powershell
mvn clean package
```

The WAR file is created at `target/ServletDemo-1.0-SNAPSHOT.war`.

## Run with VS Code Code Runner

Open the project root (`ServletDemo`) in VS Code and install the Code Runner extension. With any Java file open, choose **Run Code** or press `Ctrl+Alt+N`. The workspace configuration builds the Maven project, deploys the WAR to the configured Tomcat 10.1 installation, starts Tomcat if needed, and opens the application's `index.html` page in your browser.

The Tomcat installation path is configured in `.vscode/run-servlet.ps1`. Update `$tomcatHome` there if Tomcat is installed in a different location. Maven must be available on `PATH`.

## Deploy to Tomcat

Copy `target/ServletDemo-1.0-SNAPSHOT.war` into Tomcat's `webapps` folder, then start or restart Tomcat. Tomcat deploys the application using the WAR file name as its context path.

- Homepage: `http://localhost:8080/ServletDemo-1.0-SNAPSHOT/`
- Servlet: `http://localhost:8080/ServletDemo-1.0-SNAPSHOT/hello`

If you rename the WAR to `ServletDemo.war` before deployment, use `http://localhost:8080/ServletDemo/` and `http://localhost:8080/ServletDemo/hello` instead.
