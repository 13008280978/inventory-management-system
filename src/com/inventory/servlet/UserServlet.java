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

public class UserServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private UserDao userDao = new UserDao();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        loadPage(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        if (!isAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/dashboard");
            return;
        }
        User user = new User();
        user.setUsername(RequestUtil.getString(request, "username"));
        user.setPassword(RequestUtil.getString(request, "password"));
        user.setRealName(RequestUtil.getString(request, "realName"));
        user.setRole(RequestUtil.getString(request, "role"));
        try {
            if (user.getUsername().length() == 0 || user.getPassword().length() < 6 || user.getRealName().length() == 0) {
                throw new IllegalArgumentException("用户名、姓名不能为空，密码至少 6 位。");
            }
            if (userDao.existsUsername(user.getUsername())) {
                throw new IllegalArgumentException("用户名已存在。");
            }
            if (!"admin".equals(user.getRole())) {
                user.setRole("staff");
            }
            userDao.add(user);
            response.sendRedirect(request.getContextPath() + "/users?msg=" + RequestUtil.encode("新增用户成功"));
        } catch (IllegalArgumentException e) {
            request.setAttribute("error", e.getMessage());
            loadPage(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "保存失败：" + e.getMessage());
            loadPage(request, response);
        }
    }

    private void loadPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            request.setAttribute("users", userDao.findAll());
            request.getRequestDispatcher("/users.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("javax.servlet.error.exception", e);
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private boolean isAdmin(HttpServletRequest request) {
        User user = (User) request.getSession().getAttribute("loginUser");
        return user != null && "admin".equals(user.getRole());
    }
}
