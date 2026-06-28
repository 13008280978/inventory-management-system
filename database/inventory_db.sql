DROP DATABASE IF EXISTS inventory_db;
CREATE DATABASE inventory_db DEFAULT CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE inventory_db;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(50) NOT NULL,
    real_name VARCHAR(50) NOT NULL,
    role VARCHAR(20) NOT NULL COMMENT 'admin 管理员，staff 仓库人员',
    status TINYINT NOT NULL DEFAULT 1,
    create_time DATETIME NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_no VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    spec VARCHAR(100),
    unit VARCHAR(20),
    price DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    stock INT NOT NULL DEFAULT 0,
    safety_stock INT NOT NULL DEFAULT 0,
    supplier VARCHAR(100),
    remark VARCHAR(255),
    status VARCHAR(20) NOT NULL DEFAULT '在售',
    create_time DATETIME NOT NULL,
    update_time DATETIME NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE stock_records (
    id INT PRIMARY KEY AUTO_INCREMENT,
    product_id INT NOT NULL,
    type VARCHAR(20) NOT NULL COMMENT '入库/出库/盘点',
    quantity INT NOT NULL,
    operator VARCHAR(50) NOT NULL,
    note VARCHAR(255),
    create_time DATETIME NOT NULL,
    CONSTRAINT fk_stock_product FOREIGN KEY (product_id) REFERENCES products(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT INTO users(username, password, real_name, role, status, create_time) VALUES
('admin', 'admin123', '系统管理员', 'admin', 1, NOW()),
('staff', 'staff123', '仓库人员', 'staff', 1, NOW()),
('wuliu01', 'staff123', '李明', 'staff', 1, NOW()),
('caigou01', 'staff123', '王芳', 'staff', 1, NOW()),
('keeper02', 'staff123', '赵强', 'staff', 1, NOW()),
('admin02', 'admin123', '库存主管', 'admin', 1, NOW());

INSERT INTO products(product_no, name, category, spec, unit, price, stock, safety_stock, supplier, remark, status, create_time, update_time) VALUES
('SP2026001', '无线鼠标', '办公用品', '2.4G 静音版', '个', 49.90, 36, 10, '晨光办公供货中心', '常用办公耗材', '在售', NOW(), NOW()),
('SP2026002', '机械键盘', '办公用品', '87键 茶轴', '把', 169.00, 8, 10, '星云数码', '低库存预警示例', '在售', NOW(), NOW()),
('SP2026003', 'A4打印纸', '耗材', '70g 500张/包', '包', 23.50, 120, 30, '华文纸业', '批量采购', '在售', NOW(), NOW()),
('SP2026004', '扫码枪', '仓储设备', 'USB有线', '台', 219.00, 12, 5, '迅捷设备', '出库扫码使用', '在售', NOW(), NOW()),
('SP2026005', '标签纸', '耗材', '40mm*30mm', '卷', 15.00, 6, 20, '华文纸业', '低库存预警示例', '在售', NOW(), NOW()),
('SP2026006', '透明胶带', '包装材料', '48mm*100y', '卷', 8.50, 82, 25, '恒达包装', '打包封箱使用', '在售', NOW(), NOW()),
('SP2026007', '气泡膜', '包装材料', '宽50cm', '卷', 58.00, 14, 12, '恒达包装', '易碎品包装', '在售', NOW(), NOW()),
('SP2026008', '纸箱小号', '包装材料', '300*200*180mm', '个', 2.60, 260, 80, '安捷纸品', '电商发货常用', '在售', NOW(), NOW()),
('SP2026009', '纸箱中号', '包装材料', '400*300*250mm', '个', 4.20, 150, 60, '安捷纸品', '标准发货箱', '在售', NOW(), NOW()),
('SP2026010', '纸箱大号', '包装材料', '600*400*350mm', '个', 7.80, 28, 40, '安捷纸品', '低库存预警示例', '在售', NOW(), NOW()),
('SP2026011', '货架标签夹', '仓储设备', '80mm透明款', '个', 1.20, 430, 100, '迅捷设备', '库位标识', '在售', NOW(), NOW()),
('SP2026012', '手持盘点机', '仓储设备', '安卓PDA', '台', 1580.00, 5, 3, '迅捷设备', '盘点扫码', '在售', NOW(), NOW()),
('SP2026013', '蓝牙打印机', '仓储设备', '标签热敏', '台', 489.00, 4, 5, '星云数码', '低库存预警示例', '在售', NOW(), NOW()),
('SP2026014', '硒鼓', '耗材', '适配HP 12A', '个', 89.00, 18, 10, '华文纸业', '办公打印耗材', '在售', NOW(), NOW()),
('SP2026015', '签字笔', '办公用品', '0.5mm黑色 12支/盒', '盒', 18.00, 66, 20, '晨光办公供货中心', '办公领用', '在售', NOW(), NOW()),
('SP2026016', '文件夹', '办公用品', 'A4双强力夹', '个', 6.80, 54, 15, '晨光办公供货中心', '资料归档', '在售', NOW(), NOW()),
('SP2026017', '防静电手套', '劳保用品', '均码', '双', 3.60, 32, 30, '安盾劳保', '仓库拣货使用', '在售', NOW(), NOW()),
('SP2026018', '一次性口罩', '劳保用品', '50只/盒', '盒', 19.90, 24, 25, '安盾劳保', '低库存预警示例', '在售', NOW(), NOW()),
('SP2026019', '安全帽', '劳保用品', 'ABS黄色', '顶', 32.00, 16, 8, '安盾劳保', '入库作业防护', '在售', NOW(), NOW()),
('SP2026020', '美工刀', '工具', '18mm', '把', 5.50, 42, 15, '百工工具', '拆箱工具', '在售', NOW(), NOW()),
('SP2026021', '卷尺', '工具', '5米', '把', 12.00, 19, 10, '百工工具', '测量包裹尺寸', '在售', NOW(), NOW()),
('SP2026022', '电子秤', '工具', '150kg台秤', '台', 328.00, 3, 4, '百工工具', '低库存预警示例', '在售', NOW(), NOW()),
('SP2026023', '封口机', '仓储设备', '手压式', '台', 139.00, 7, 5, '迅捷设备', '包装封口', '在售', NOW(), NOW()),
('SP2026024', '旧款扫码枪', '仓储设备', '停用型号', '台', 180.00, 0, 0, '迅捷设备', '已停用设备', '下架', NOW(), NOW()),
('SP2026025', '防水记号笔', '办公用品', '黑色 10支/盒', '盒', 22.00, 11, 12, '晨光办公供货中心', '低库存预警示例', '在售', NOW(), NOW());

INSERT INTO stock_records(product_id, type, quantity, operator, note, create_time) VALUES
(1, '入库', 30, '系统管理员', '期初入库', NOW()),
(2, '入库', 8, '系统管理员', '期初入库', NOW()),
(3, '入库', 120, '系统管理员', '期初入库', NOW()),
(4, '入库', 12, '系统管理员', '期初入库', NOW()),
(5, '入库', 6, '系统管理员', '期初入库', NOW()),
(6, '入库', 100, '王芳', '采购单 CG2026060101', DATE_SUB(NOW(), INTERVAL 20 DAY)),
(6, '出库', 18, '李明', '电商打包领用', DATE_SUB(NOW(), INTERVAL 18 DAY)),
(7, '入库', 20, '王芳', '采购单 CG2026060304', DATE_SUB(NOW(), INTERVAL 17 DAY)),
(8, '入库', 300, '王芳', '纸箱补货', DATE_SUB(NOW(), INTERVAL 15 DAY)),
(8, '出库', 40, '赵强', '618活动备货', DATE_SUB(NOW(), INTERVAL 13 DAY)),
(9, '入库', 180, '王芳', '纸箱补货', DATE_SUB(NOW(), INTERVAL 12 DAY)),
(9, '出库', 30, '李明', '仓库发货领用', DATE_SUB(NOW(), INTERVAL 11 DAY)),
(10, '入库', 60, '王芳', '大号纸箱补货', DATE_SUB(NOW(), INTERVAL 10 DAY)),
(10, '出库', 32, '李明', '大件商品发货', DATE_SUB(NOW(), INTERVAL 8 DAY)),
(11, '入库', 500, '王芳', '库位改造采购', DATE_SUB(NOW(), INTERVAL 8 DAY)),
(11, '出库', 70, '赵强', '新货架标识', DATE_SUB(NOW(), INTERVAL 7 DAY)),
(12, '入库', 5, '库存主管', '设备采购入库', DATE_SUB(NOW(), INTERVAL 7 DAY)),
(13, '入库', 6, '库存主管', '设备采购入库', DATE_SUB(NOW(), INTERVAL 6 DAY)),
(13, '出库', 2, '赵强', '发货台领用', DATE_SUB(NOW(), INTERVAL 5 DAY)),
(14, '入库', 20, '王芳', '打印耗材补货', DATE_SUB(NOW(), INTERVAL 5 DAY)),
(14, '出库', 2, '李明', '办公室领用', DATE_SUB(NOW(), INTERVAL 4 DAY)),
(15, '入库', 80, '王芳', '办公用品补货', DATE_SUB(NOW(), INTERVAL 4 DAY)),
(15, '出库', 14, '李明', '部门领用', DATE_SUB(NOW(), INTERVAL 3 DAY)),
(16, '入库', 60, '王芳', '办公用品补货', DATE_SUB(NOW(), INTERVAL 3 DAY)),
(16, '出库', 6, '赵强', '档案室领用', DATE_SUB(NOW(), INTERVAL 2 DAY)),
(17, '入库', 50, '王芳', '劳保用品采购', DATE_SUB(NOW(), INTERVAL 2 DAY)),
(17, '出库', 18, '李明', '分拣区领用', DATE_SUB(NOW(), INTERVAL 1 DAY)),
(18, '入库', 30, '王芳', '劳保用品采购', DATE_SUB(NOW(), INTERVAL 1 DAY)),
(18, '出库', 6, '李明', '仓库值班领用', NOW()),
(19, '入库', 16, '王芳', '安全防护采购', NOW()),
(20, '入库', 50, '王芳', '工具补充', NOW()),
(20, '出库', 8, '赵强', '拆箱台领用', NOW()),
(21, '入库', 22, '王芳', '工具补充', NOW()),
(21, '出库', 3, '李明', '质检区领用', NOW()),
(22, '入库', 4, '库存主管', '称重设备采购', NOW()),
(22, '出库', 1, '赵强', '发货称重台', NOW()),
(23, '入库', 8, '王芳', '包装设备补货', NOW()),
(23, '出库', 1, '李明', '包装台领用', NOW()),
(25, '入库', 20, '王芳', '标记用品补货', NOW()),
(25, '出库', 9, '李明', '分拣标记领用', NOW());
