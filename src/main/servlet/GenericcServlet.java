package com.servlet;
import java.io.*;
import jakarta.servlet.*;
// Extend kiya to already ServletInterface ke methods internally implement ho gaye 
public class GenericcServlet extends GenericServlet {

    public void service(ServletRequest req,
                       ServletResponse res)
                       throws IOException, ServletException {

        res.setContentType("text/html");

        PrintWriter out = res.getWriter();

        out.print("<html><body>");
        out.print("<b>Hello Generic Servlet</b>");
        out.print("</body></html>");
    }
}