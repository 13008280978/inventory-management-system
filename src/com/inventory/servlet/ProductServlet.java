package com.inventory.servlet;

import java.io.IOException;
import java.math.BigDecimal;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.inventory.dao.ProductDao;
import com.inventory.model.Product;
import com.inventory.model.User;
import com.inventory.util.RequestUtil;

public class ProductServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private ProductDao productDao = new ProductDao();

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String action = RequestUtil.getString(request, "action");
        try {
            if ("toAdd".equals(action)) {
                if (!ensureAdmin(request, response)) {
                    return;
                }
                request.getRequestDispatcher("/product-form.jsp").forward(request, response);
            } else if ("toEdit".equals(action)) {
                if (!ensureAdmin(request, response)) {
                    return;
                }
                Product product = productDao.findById(RequestUtil.getInt(request, "id", 0));
                request.setAttribute("product", product);
                request.getRequestDispatcher("/product-form.jsp").forward(request, response);
            } else if ("delete".equals(action)) {
                if (!ensureAdmin(request, response)) {
                    return;
                }
                productDao.delete(RequestUtil.getInt(request, "id", 0));
                response.sendRedirect(request.getContextPath() + "/products?msg=" + RequestUtil.encode("商品已下架"));
            } else {
                list(request, response);
            }
        } catch (SQLException e) {
            request.setAttribute("error", e.getMessage());
            listQuietly(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            if (!ensureAdmin(request, response)) {
                return;
            }
            String action = RequestUtil.getString(request, "action");
            Product product = buildProduct(request);
            validateProduct(product);
            if ("add".equals(action)) {
                if (productDao.existsProductNo(product.getProductNo(), 0)) {
                    throw new IllegalArgumentException("商品编号已存在。");
                }
                productDao.add(product);
                response.sendRedirect(request.getContextPath() + "/products?msg=" + RequestUtil.encode("新增商品成功"));
            } else if ("edit".equals(action)) {
                product.setId(RequestUtil.getInt(request, "id", 0));
                if (productDao.existsProductNo(product.getProductNo(), product.getId())) {
                    throw new IllegalArgumentException("商品编号已存在。");
                }
                productDao.update(product);
                response.sendRedirect(request.getContextPath() + "/products?msg=" + RequestUtil.encode("商品保存成功"));
            } else {
                response.sendRedirect(request.getContextPath() + "/products");
            }
        } catch (IllegalArgumentException e) {
            request.setAttribute("error", e.getMessage());
            request.setAttribute("product", buildProduct(request));
            request.getRequestDispatcher("/product-form.jsp").forward(request, response);
        } catch (SQLException e) {
            request.setAttribute("error", "保存失败：" + e.getMessage());
            request.setAttribute("product", buildProduct(request));
            request.getRequestDispatcher("/product-form.jsp").forward(request, response);
        }
    }

    private void list(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {
        String keyword = RequestUtil.getString(request, "keyword");
        String category = RequestUtil.getString(request, "category");
        String status = RequestUtil.getString(request, "status");
        boolean onlyLow = "1".equals(RequestUtil.getString(request, "onlyLow"));
        request.setAttribute("products", productDao.search(keyword, category, status, onlyLow));
        request.getRequestDispatcher("/products.jsp").forward(request, response);
    }

    private void listQuietly(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            list(request, response);
        } catch (SQLException e) {
            request.setAttribute("javax.servlet.error.exception", e);
            request.getRequestDispatcher("/error.jsp").forward(request, response);
        }
    }

    private Product buildProduct(HttpServletRequest request) {
        Product product = new Product();
        product.setId(RequestUtil.getInt(request, "id", 0));
        product.setProductNo(RequestUtil.getString(request, "productNo"));
        product.setName(RequestUtil.getString(request, "name"));
        product.setCategory(RequestUtil.getString(request, "category"));
        product.setSpec(RequestUtil.getString(request, "spec"));
        product.setUnit(RequestUtil.getString(request, "unit"));
        product.setPrice(parsePrice(RequestUtil.getString(request, "price")));
        product.setStock(RequestUtil.getInt(request, "stock", 0));
        product.setSafetyStock(RequestUtil.getInt(request, "safetyStock", 0));
        product.setSupplier(RequestUtil.getString(request, "supplier"));
        product.setRemark(RequestUtil.getString(request, "remark"));
        product.setStatus(RequestUtil.getString(request, "status").length() == 0 ? "在售" : RequestUtil.getString(request, "status"));
        return product;
    }

    private void validateProduct(Product product) {
        if (product.getProductNo().length() == 0 || product.getName().length() == 0 || product.getCategory().length() == 0) {
            throw new IllegalArgumentException("商品编号、名称和类别不能为空。");
        }
        if (product.getPrice().compareTo(BigDecimal.ZERO) < 0 || product.getStock() < 0 || product.getSafetyStock() < 0) {
            throw new IllegalArgumentException("单价、库存和安全库存不能小于 0。");
        }
    }

    private BigDecimal parsePrice(String value) {
        if (value == null || value.length() == 0) {
            return BigDecimal.ZERO;
        }
        try {
            return new BigDecimal(value);
        } catch (NumberFormatException e) {
            return new BigDecimal("-1");
        }
    }

    private boolean ensureAdmin(HttpServletRequest request, HttpServletResponse response) throws IOException {
        User user = (User) request.getSession().getAttribute("loginUser");
        if (user == null || !"admin".equals(user.getRole())) {
            response.sendRedirect(request.getContextPath() + "/products?msg=" + RequestUtil.encode("当前用户没有该操作权限"));
            return false;
        }
        return true;
    }
}
