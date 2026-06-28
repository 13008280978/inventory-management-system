package com.inventory.dao;

import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.inventory.model.Product;
import com.inventory.util.DBUtil;

public class ProductDao {
    public List<Product> search(String keyword, String category, String status, boolean onlyLow) throws SQLException {
        List<Object> params = new ArrayList<Object>();
        StringBuilder sql = new StringBuilder("select * from products where 1=1");
        if (keyword != null && keyword.length() > 0) {
            sql.append(" and (product_no like ? or name like ?)");
            params.add("%" + keyword + "%");
            params.add("%" + keyword + "%");
        }
        if (category != null && category.length() > 0) {
            sql.append(" and category like ?");
            params.add("%" + category + "%");
        }
        if (status != null && status.length() > 0) {
            sql.append(" and status=?");
            params.add(status);
        }
        if (onlyLow) {
            sql.append(" and stock <= safety_stock");
        }
        sql.append(" order by update_time desc,id desc");
        return queryProducts(sql.toString(), params);
    }

    public List<Product> findActiveProducts() throws SQLException {
        List<Object> params = new ArrayList<Object>();
        params.add("在售");
        return queryProducts("select * from products where status=? order by name asc", params);
    }

    public List<Product> findLowStock(int limit) throws SQLException {
        List<Object> params = new ArrayList<Object>();
        String sql = "select * from products where status='在售' and stock <= safety_stock order by stock asc limit ?";
        params.add(Integer.valueOf(limit));
        return queryProducts(sql, params);
    }

    public Product findById(int id) throws SQLException {
        String sql = "select * from products where id=?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            rs = ps.executeQuery();
            if (rs.next()) {
                return mapProduct(rs);
            }
            return null;
        } finally {
            DBUtil.close(rs, ps, conn);
        }
    }

    public boolean existsProductNo(String productNo, int excludeId) throws SQLException {
        String sql = "select count(*) from products where product_no=? and id<>?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setString(1, productNo);
            ps.setInt(2, excludeId);
            rs = ps.executeQuery();
            return rs.next() && rs.getInt(1) > 0;
        } finally {
            DBUtil.close(rs, ps, conn);
        }
    }

    public void add(Product product) throws SQLException {
        String sql = "insert into products(product_no,name,category,spec,unit,price,stock,safety_stock,supplier,remark,status,create_time,update_time) values(?,?,?,?,?,?,?,?,?,?,?,now(),now())";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            fillProduct(ps, product);
            ps.executeUpdate();
        } finally {
            DBUtil.close(null, ps, conn);
        }
    }

    public void update(Product product) throws SQLException {
        String sql = "update products set product_no=?,name=?,category=?,spec=?,unit=?,price=?,stock=?,safety_stock=?,supplier=?,remark=?,status=?,update_time=now() where id=?";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            fillProduct(ps, product);
            ps.setInt(12, product.getId());
            ps.executeUpdate();
        } finally {
            DBUtil.close(null, ps, conn);
        }
    }

    public void delete(int id) throws SQLException {
        String sql = "update products set status='下架',update_time=now() where id=?";
        Connection conn = null;
        PreparedStatement ps = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, id);
            ps.executeUpdate();
        } finally {
            DBUtil.close(null, ps, conn);
        }
    }

    public void changeStock(int productId, String type, int quantity, String operator, String note) throws SQLException {
        Connection conn = null;
        PreparedStatement selectPs = null;
        PreparedStatement updatePs = null;
        PreparedStatement recordPs = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            conn.setAutoCommit(false);
            selectPs = conn.prepareStatement("select stock from products where id=? and status='在售' for update");
            selectPs.setInt(1, productId);
            rs = selectPs.executeQuery();
            if (!rs.next()) {
                throw new SQLException("商品不存在或已下架");
            }
            int currentStock = rs.getInt("stock");
            int newStock;
            if ("入库".equals(type)) {
                newStock = currentStock + quantity;
            } else if ("出库".equals(type)) {
                if (currentStock < quantity) {
                    throw new SQLException("库存不足，当前库存为 " + currentStock);
                }
                newStock = currentStock - quantity;
            } else {
                newStock = quantity;
            }

            updatePs = conn.prepareStatement("update products set stock=?,update_time=now() where id=?");
            updatePs.setInt(1, newStock);
            updatePs.setInt(2, productId);
            updatePs.executeUpdate();

            recordPs = conn.prepareStatement("insert into stock_records(product_id,type,quantity,operator,note,create_time) values(?,?,?,?,?,now())");
            recordPs.setInt(1, productId);
            recordPs.setString(2, type);
            recordPs.setInt(3, quantity);
            recordPs.setString(4, operator);
            recordPs.setString(5, note);
            recordPs.executeUpdate();
            conn.commit();
        } catch (SQLException e) {
            if (conn != null) {
                try {
                    conn.rollback();
                } catch (SQLException rollbackException) {
                    rollbackException.printStackTrace();
                }
            }
            throw e;
        } finally {
            DBUtil.close(rs, selectPs, null);
            DBUtil.close(null, updatePs, null);
            DBUtil.close(null, recordPs, conn);
        }
    }

    public int countAll() throws SQLException {
        return queryCount("select count(*) from products", null);
    }

    public int countActive() throws SQLException {
        return queryCount("select count(*) from products where status='在售'", null);
    }

    public int countLowStock() throws SQLException {
        return queryCount("select count(*) from products where status='在售' and stock <= safety_stock", null);
    }

    public int sumStock() throws SQLException {
        return queryCount("select ifnull(sum(stock),0) from products where status='在售'", null);
    }

    private List<Product> queryProducts(String sql, List<Object> params) throws SQLException {
        List<Product> list = new ArrayList<Product>();
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            if (params != null) {
                for (int i = 0; i < params.size(); i++) {
                    ps.setObject(i + 1, params.get(i));
                }
            }
            rs = ps.executeQuery();
            while (rs.next()) {
                list.add(mapProduct(rs));
            }
            return list;
        } finally {
            DBUtil.close(rs, ps, conn);
        }
    }

    private int queryCount(String sql, List<Object> params) throws SQLException {
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            if (params != null) {
                for (int i = 0; i < params.size(); i++) {
                    ps.setObject(i + 1, params.get(i));
                }
            }
            rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
            return 0;
        } finally {
            DBUtil.close(rs, ps, conn);
        }
    }

    private void fillProduct(PreparedStatement ps, Product product) throws SQLException {
        ps.setString(1, product.getProductNo());
        ps.setString(2, product.getName());
        ps.setString(3, product.getCategory());
        ps.setString(4, product.getSpec());
        ps.setString(5, product.getUnit());
        ps.setBigDecimal(6, product.getPrice() == null ? BigDecimal.ZERO : product.getPrice());
        ps.setInt(7, product.getStock());
        ps.setInt(8, product.getSafetyStock());
        ps.setString(9, product.getSupplier());
        ps.setString(10, product.getRemark());
        ps.setString(11, product.getStatus());
    }

    private Product mapProduct(ResultSet rs) throws SQLException {
        Product product = new Product();
        product.setId(rs.getInt("id"));
        product.setProductNo(rs.getString("product_no"));
        product.setName(rs.getString("name"));
        product.setCategory(rs.getString("category"));
        product.setSpec(rs.getString("spec"));
        product.setUnit(rs.getString("unit"));
        product.setPrice(rs.getBigDecimal("price"));
        product.setStock(rs.getInt("stock"));
        product.setSafetyStock(rs.getInt("safety_stock"));
        product.setSupplier(rs.getString("supplier"));
        product.setRemark(rs.getString("remark"));
        product.setStatus(rs.getString("status"));
        product.setCreateTime(rs.getString("create_time"));
        product.setUpdateTime(rs.getString("update_time"));
        return product;
    }
}
