package com;

import java.io.IOException;
import java.io.PrintWriter;

import jakarta.servlet.Servlet;
import jakarta.servlet.ServletConfig;
import jakarta.servlet.ServletException;
import jakarta.servlet.ServletRequest;
import jakarta.servlet.ServletResponse;

public class ServletInterface implements Servlet {

    private ServletConfig config;

    
    public void init(ServletConfig config) {
        this.config = config;
        System.out.println("Servlet is initialized");
    }

    
    public void service(ServletRequest req, ServletResponse res)
            throws IOException, ServletException {

        res.setContentType("text/html");
        PrintWriter out = res.getWriter();

        out.print("<html><body>");
        out.print("<b>Hello Simple Servlet</b>");
        out.print("</body></html>");
    } 

    
    public void destroy() {
        System.out.println("Servlet is destroyed");
    }

    @Override
    public ServletConfig getServletConfig() {
        return config;
    }

    @Override
    public String getServletInfo() {
        return "Simple Servlet";
    }
}