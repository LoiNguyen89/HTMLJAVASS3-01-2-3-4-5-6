package com.example.seassion03bai1;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.List;

@WebServlet(urlPatterns = "/delete-student")
public class DeleteStudentServlet extends HttpServlet {
    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        int id = Integer.parseInt(req.getParameter("id"));
        List<Student> studentList = (List<Student>) getServletContext().getAttribute("studentList");

        studentList.removeIf(s -> s.getId() == id);

        resp.sendRedirect(req.getContextPath() + "/students");
    }
}
