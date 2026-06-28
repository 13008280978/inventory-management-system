package com.inventory.servlet;

import java.io.IOException;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.inventory.dao.UserDao;
import com.inventory.model.User;
import com.inventory.util.RequestUtil;

public class AuthServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDao userDao = new UserDao();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = RequestUtil.getString(request, "action");
        if ("logout".equals(action)) {
            request.getSession().invalidate();
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        } else {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = RequestUtil.getString(request, "username");
        String password = RequestUtil.getString(request, "password");
        try {
            User user = userDao.login(username, password);
            if (user == null) {
                request.setAttribute("error", "用户名或密码错误，或账号已停用。");
                request.getRequestDispatcher("/login.jsp").forward(request, response);
                return;
            }
            request.getSession().setAttribute("loginUser", user);
            response.sendRedirect(request.getContextPath() + "/dashboard");
        } catch (SQLException e) {
            request.setAttribute("error", "数据库连接失败：" + e.getMessage());
            request.getRequestDispatcher("/login.jsp").forward(request, response);
        }
    }
}
