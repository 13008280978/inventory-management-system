package com.inventory.servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.inventory.dao.ProductDao;

public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductDao productDao = new ProductDao();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("productCount", Integer.valueOf(productDao.countAll()));
            request.setAttribute("activeCount", Integer.valueOf(productDao.countActive()));
            request.setAttribute("stockTotal", Integer.valueOf(productDao.sumStock()));
            request.setAttribute("lowCount", Integer.valueOf(productDao.countLowStock()));
            request.setAttribute("lowProducts", productDao.findLowStock(5));
            request.getRequestDispatcher("/dashboard.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("javax.servlet.error.exception", e);
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}
