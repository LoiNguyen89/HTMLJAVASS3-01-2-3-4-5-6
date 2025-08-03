package com.example.seassion03bai1;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet(urlPatterns = "/students")
public class HelloServlet extends HttpServlet {

    @Override
    public void init() {

        if (getServletContext().getAttribute("studentList") == null) {
            getServletContext().setAttribute("studentList", new ArrayList<Student>());
        }
    }




    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        String name = req.getParameter("name");
        int age = Integer.parseInt(req.getParameter("age"));
        String address = req.getParameter("address");
        Student s = new Student( name, age, address);


        List<Student> studentList = (List<Student>) getServletContext().getAttribute("studentList");

        studentList.add(s);


        req.setAttribute("studentList", studentList);
        req.getRequestDispatcher("/view/studentList.jsp").forward(req, resp);
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {

        List<Student> studentList = (List<Student>) getServletContext().getAttribute("studentList");
        req.setAttribute("studentList", studentList);
        req.getRequestDispatcher("/view/studentList.jsp").forward(req, resp);
    }


}
