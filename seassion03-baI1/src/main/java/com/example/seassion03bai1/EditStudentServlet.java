package com.example.seassion03bai1;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = "/edit-student")
public class EditStudentServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int studentId = Integer.parseInt(req.getParameter("id"));
        List<Student> studentList = (List<Student>) getServletContext().getAttribute("studentList");

        for (Student s : studentList) {
            if (s.getId() == studentId) {
                req.setAttribute("student", s);
                break;
            }
        }

        req.getRequestDispatcher("/view/editStudent.jsp").forward(req, resp);
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        String name = req.getParameter("name");
        int age = Integer.parseInt(req.getParameter("age"));
        String address = req.getParameter("address");

        List<Student> studentList = (List<Student>) getServletContext().getAttribute("studentList");

        for (Student s : studentList) {
            if (s.getId() == id) {
                s.setName(name);
                s.setAge(age);
                s.setAddress(address);
                break;
            }
        }

        resp.sendRedirect(req.getContextPath() + "/students");
    }
}
