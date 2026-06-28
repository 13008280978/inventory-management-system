package com.inventory.servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.inventory.dao.ProductDao;
import com.inventory.dao.StockRecordDao;
import com.inventory.model.User;
import com.inventory.util.RequestUtil;

public class StockServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductDao productDao = new ProductDao();
    private StockRecordDao stockRecordDao = new StockRecordDao();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        loadPage(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int productId = RequestUtil.getInt(request, "productId", 0);
        int quantity = RequestUtil.getInt(request, "quantity", 0);
        String type = RequestUtil.getString(request, "type");
        String note = RequestUtil.getString(request, "note");
        User user = (User) request.getSession().getAttribute("loginUser");
        if (productId <= 0 || quantity <= 0) {
            request.setAttribute("error", "请选择商品并输入正确的数量。");
            loadPage(request, response);
            return;
        }
        try {
            productDao.changeStock(productId, type, quantity, user.getRealName(), note);
            response.sendRedirect(request.getContextPath() + "/stock?msg=" + RequestUtil.encode("库存记录已保存"));
        } catch (SQLException e) {
            request.setAttribute("error", e.getMessage());
            loadPage(request, response);
        }
    }

    private void loadPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("products", productDao.findActiveProducts());
            request.setAttribute("records", stockRecordDao.findRecent(30));
            request.getRequestDispatcher("/stock.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("javax.servlet.error.exception", e);
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }
}
