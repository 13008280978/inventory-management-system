package com.inventory.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import com.inventory.model.StockRecord;
import com.inventory.util.DBUtil;

public class StockRecordDao {
    public List<StockRecord> findRecent(int limit) throws SQLException {
        List<StockRecord> list = new ArrayList<StockRecord>();
        String sql = "select r.*,p.name product_name from stock_records r left join products p on r.product_id=p.id order by r.create_time desc,r.id desc limit ?";
        Connection conn = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        try {
            conn = DBUtil.getConnection();
            ps = conn.prepareStatement(sql);
            ps.setInt(1, limit);
            rs = ps.executeQuery();
            while (rs.next()) {
                StockRecord record = new StockRecord();
                record.setId(rs.getInt("id"));
                record.setProductId(rs.getInt("product_id"));
                record.setProductName(rs.getString("product_name"));
                record.setType(rs.getString("type"));
                record.setQuantity(rs.getInt("quantity"));
                record.setOperator(rs.getString("operator"));
                record.setNote(rs.getString("note"));
                record.setCreateTime(rs.getString("create_time"));
                list.add(record);
            }
            return list;
        } finally {
            DBUtil.close(rs, ps, conn);
        }
    }
}
