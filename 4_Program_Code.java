/*
 * Experiment 3: Google App Engine Java Servlet
 * File: HelloWorldServlet.java
 * Course: CS4V51 Cloud Computing Laboratory
 */

package com.mkyong;

import java.io.IOException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class HelloWorldServlet extends HttpServlet {
    
    private static final long serialVersionUID = 1L;

    @Override
    public void doGet(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        resp.setContentType("text/plain");
        resp.setCharacterEncoding("UTF-8");
        resp.getWriter().println("Hello, world");
    }

    @Override
    public void doPost(HttpServletRequest req, HttpServletResponse resp) 
            throws IOException {
        doGet(req, resp);
    }
}
