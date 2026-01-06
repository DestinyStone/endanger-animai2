-- ============================================
-- 濒危动物保护网站数据库完整初始化脚本 (MySQL版本)
-- 数据库名称: EndangeredAnimals
-- ============================================

-- 创建数据库（如果不存在）
CREATE DATABASE IF NOT EXISTS EndangeredAnimals
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_unicode_ci;

USE EndangeredAnimals;

-- ============================================
-- 1. 用户表 (T_User)
-- ============================================
CREATE TABLE IF NOT EXISTS T_User (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    UserName VARCHAR(50) NOT NULL UNIQUE,
    Password VARCHAR(100) NOT NULL,
    Role VARCHAR(20) DEFAULT 'user' COMMENT '用户角色: admin-管理员, user-普通用户',
    RealName VARCHAR(50) COMMENT '姓名',
    Phone VARCHAR(20) COMMENT '手机号',
    Email VARCHAR(100) COMMENT '电子邮箱',
    CreateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_username (UserName),
    INDEX idx_role (Role),
    INDEX idx_email (Email),
    INDEX idx_phone (Phone)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 2. 联系表单表 (Contact)
-- ============================================
CREATE TABLE IF NOT EXISTS Contact (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Subject VARCHAR(200),
    Message TEXT,
    CreateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (Email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 3. 捐赠表 (Donation)
-- ============================================
CREATE TABLE IF NOT EXISTS Donation (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Name VARCHAR(50) NOT NULL,
    Email VARCHAR(100) NOT NULL,
    Amount INT NOT NULL,
    Purpose VARCHAR(200),
    Frequency VARCHAR(20),
    CreateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_email (Email)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 4. 动物分类表 (AnimalCategory)
-- ============================================
CREATE TABLE IF NOT EXISTS AnimalCategory (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE COMMENT '分类名称',
    Description TEXT COMMENT '分类描述',
    CreateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_category_name (CategoryName)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 5. 濒危动物表 (Animal)
-- ============================================
CREATE TABLE IF NOT EXISTS Animal (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    CategoryId INT COMMENT '分类ID',
    AnimalName VARCHAR(100) NOT NULL COMMENT '动物名称',
    ScientificName VARCHAR(200) COMMENT '学名',
    Habitat VARCHAR(200) COMMENT '栖息地',
    Description TEXT COMMENT '描述',
    Status VARCHAR(50) COMMENT '濒危状态: 极危/濒危/易危',
    ImageUrl VARCHAR(500) COMMENT '图片路径',
    CreateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdateTime DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_category (CategoryId),
    INDEX idx_animal_name (AnimalName),
    FOREIGN KEY (CategoryId) REFERENCES AnimalCategory(Id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 6. 动物图库表 (AnimalGallery)
-- ============================================
CREATE TABLE IF NOT EXISTS AnimalGallery (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    AnimalId INT NOT NULL COMMENT '动物ID',
    ImageUrl VARCHAR(500) NOT NULL COMMENT '图片路径',
    ImageTitle VARCHAR(200) COMMENT '图片标题',
    ImageDescription TEXT COMMENT '图片描述',
    CreateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_animal (AnimalId),
    FOREIGN KEY (AnimalId) REFERENCES Animal(Id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 7. 专题活动表 (SpecialActivity)
-- ============================================
CREATE TABLE IF NOT EXISTS SpecialActivity (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    ActivityName VARCHAR(200) NOT NULL COMMENT '活动名称',
    ActivityType VARCHAR(50) COMMENT '活动类型',
    Description TEXT COMMENT '活动描述',
    StartDate DATETIME COMMENT '开始时间',
    EndDate DATETIME COMMENT '结束时间',
    Location VARCHAR(200) COMMENT '活动地点',
    ImageUrl VARCHAR(500) COMMENT '活动图片',
    Status VARCHAR(20) DEFAULT 'active' COMMENT '状态: active-进行中, completed-已完成, cancelled-已取消',
    CreateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdateTime DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_status (Status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 8. 公告与法制表 (Announcement)
-- ============================================
CREATE TABLE IF NOT EXISTS Announcement (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    Title VARCHAR(200) NOT NULL COMMENT '公告标题',
    Content TEXT NOT NULL COMMENT '公告内容',
    Type VARCHAR(50) DEFAULT 'announcement' COMMENT '类型: announcement-公告, law-法制',
    PublishTime DATETIME DEFAULT CURRENT_TIMESTAMP COMMENT '发布时间',
    Author VARCHAR(50) COMMENT '发布人',
    Status VARCHAR(20) DEFAULT 'published' COMMENT '状态: published-已发布, draft-草稿',
    CreateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdateTime DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_type (Type),
    INDEX idx_status (Status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 9. 募捐活动表 (FundraisingActivity)
-- ============================================
CREATE TABLE IF NOT EXISTS FundraisingActivity (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    ActivityName VARCHAR(200) NOT NULL COMMENT '活动名称',
    Description TEXT COMMENT '活动描述',
    TargetAmount DECIMAL(12,2) COMMENT '目标金额',
    CurrentAmount DECIMAL(12,2) DEFAULT 0 COMMENT '当前金额',
    StartDate DATETIME COMMENT '开始时间',
    EndDate DATETIME COMMENT '结束时间',
    ImageUrl VARCHAR(500) COMMENT '活动图片',
    Status VARCHAR(20) DEFAULT 'active' COMMENT '状态: active-进行中, completed-已完成, cancelled-已取消',
    CreateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdateTime DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_status (Status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 10. 募捐支持记录表 (FundraisingSupport)
-- ============================================
CREATE TABLE IF NOT EXISTS FundraisingSupport (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    ActivityId INT NOT NULL COMMENT '活动ID',
    SupporterName VARCHAR(50) NOT NULL COMMENT '支持者姓名',
    SupporterEmail VARCHAR(100) COMMENT '支持者邮箱',
    Amount DECIMAL(12,2) NOT NULL COMMENT '支持金额',
    Message TEXT COMMENT '留言',
    CreateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_activity (ActivityId),
    FOREIGN KEY (ActivityId) REFERENCES FundraisingActivity(Id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 11. 评论表 (Comment)
-- ============================================
CREATE TABLE IF NOT EXISTS Comment (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    UserId INT COMMENT '用户ID',
    ParentId INT DEFAULT NULL COMMENT '父评论ID，用于回复',
    Content TEXT NOT NULL COMMENT '评论内容',
    Status VARCHAR(20) DEFAULT 'pending' COMMENT '状态: pending-待审核, approved-已通过, rejected-已拒绝',
    CreateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    UpdateTime DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_user (UserId),
    INDEX idx_parent (ParentId),
    INDEX idx_status (Status),
    FOREIGN KEY (UserId) REFERENCES T_User(Id) ON DELETE CASCADE,
    FOREIGN KEY (ParentId) REFERENCES Comment(Id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 12. 活动报名表 (ActivityRegistration)
-- ============================================
CREATE TABLE IF NOT EXISTS ActivityRegistration (
    Id INT AUTO_INCREMENT PRIMARY KEY,
    ActivityId INT NOT NULL COMMENT '活动ID',
    UserId INT COMMENT '用户ID（如果已登录）',
    Name VARCHAR(50) NOT NULL COMMENT '姓名',
    Phone VARCHAR(20) NOT NULL COMMENT '手机号',
    Email VARCHAR(100) NOT NULL COMMENT '电子邮箱',
    CreateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_activity (ActivityId),
    INDEX idx_user (UserId),
    INDEX idx_email (Email),
    FOREIGN KEY (ActivityId) REFERENCES SpecialActivity(Id) ON DELETE CASCADE,
    FOREIGN KEY (UserId) REFERENCES T_User(Id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- ============================================
-- 插入测试数据
-- ============================================

-- 清空现有数据（可选，如果需要重置数据）
-- DELETE FROM ActivityRegistration;
-- DELETE FROM Comment;
-- DELETE FROM FundraisingSupport;
-- DELETE FROM FundraisingActivity;
-- DELETE FROM Announcement;
-- DELETE FROM SpecialActivity;
-- DELETE FROM Animal;
-- DELETE FROM AnimalCategory;
-- DELETE FROM Donation;
-- DELETE FROM Contact;
-- DELETE FROM T_User;
-- ALTER TABLE T_User AUTO_INCREMENT = 1;
-- ALTER TABLE Contact AUTO_INCREMENT = 1;
-- ALTER TABLE Donation AUTO_INCREMENT = 1;
-- ALTER TABLE AnimalCategory AUTO_INCREMENT = 1;
-- ALTER TABLE Animal AUTO_INCREMENT = 1;
-- ALTER TABLE SpecialActivity AUTO_INCREMENT = 1;
-- ALTER TABLE Announcement AUTO_INCREMENT = 1;
-- ALTER TABLE FundraisingActivity AUTO_INCREMENT = 1;
-- ALTER TABLE FundraisingSupport AUTO_INCREMENT = 1;
-- ALTER TABLE Comment AUTO_INCREMENT = 1;
-- ALTER TABLE ActivityRegistration AUTO_INCREMENT = 1;

-- ============================================
-- 插入用户测试数据
-- ============================================
INSERT INTO T_User (UserName, Password, Role, RealName, Phone, Email)
SELECT 'admin', '123456', 'admin', '管理员', '13800138000', 'admin@example.com'
WHERE NOT EXISTS (SELECT 1 FROM T_User WHERE UserName = 'admin');

INSERT INTO T_User (UserName, Password, Role, RealName, Phone, Email)
SELECT 'test', '123456', 'user', '测试用户', '13900139000', 'testuser@example.com'
WHERE NOT EXISTS (SELECT 1 FROM T_User WHERE UserName = 'testuser');

INSERT INTO T_User (UserName, Password, Role, RealName, Phone, Email)
SELECT 'zhangsan', '123456', 'user', '张三', '13800138001', 'zhangsan@example.com'
WHERE NOT EXISTS (SELECT 1 FROM T_User WHERE UserName = 'zhangsan');

INSERT INTO T_User (UserName, Password, Role, RealName, Phone, Email)
SELECT 'lisi', '123456', 'user', '李四', '13800138002', 'lisi@example.com'
WHERE NOT EXISTS (SELECT 1 FROM T_User WHERE UserName = 'lisi');

INSERT INTO T_User (UserName, Password, Role, RealName, Phone, Email)
SELECT 'wangwu', '123456', 'user', '王五', '13800138003', 'wangwu@example.com'
WHERE NOT EXISTS (SELECT 1 FROM T_User WHERE UserName = 'wangwu');

-- ============================================
-- 插入联系表单测试数据
-- ============================================
INSERT INTO Contact (Name, Email, Subject, Message)
SELECT '张三', 'contact1@example.com', '关于大熊猫保护', '我想了解更多关于大熊猫保护的信息，如何参与保护活动？'
WHERE NOT EXISTS (SELECT 1 FROM Contact WHERE Email = 'contact1@example.com');

INSERT INTO Contact (Name, Email, Subject, Message)
SELECT '李四', 'contact2@example.com', '志愿者申请', '我希望成为一名志愿者，为濒危动物保护贡献自己的力量。'
WHERE NOT EXISTS (SELECT 1 FROM Contact WHERE Email = 'contact2@example.com');

INSERT INTO Contact (Name, Email, Subject, Message)
SELECT '王五', 'contact3@example.com', '合作咨询', '我们公司希望与贵组织合作，共同开展动物保护项目。'
WHERE NOT EXISTS (SELECT 1 FROM Contact WHERE Email = 'contact3@example.com');

INSERT INTO Contact (Name, Email, Subject, Message)
SELECT '赵六', 'contact4@example.com', '教育项目', '我是学校的老师，希望组织学生参观学习濒危动物保护知识。'
WHERE NOT EXISTS (SELECT 1 FROM Contact WHERE Email = 'contact4@example.com');

INSERT INTO Contact (Name, Email, Subject, Message)
SELECT '钱七', 'contact5@example.com', '建议', '建议增加更多关于海洋动物保护的内容和活动。'
WHERE NOT EXISTS (SELECT 1 FROM Contact WHERE Email = 'contact5@example.com');

-- ============================================
-- 插入捐赠测试数据
-- ============================================
INSERT INTO Donation (Name, Email, Amount, Purpose, Frequency)
SELECT '张先生', 'donor1@example.com', 500, '大熊猫保护', '一次性'
WHERE NOT EXISTS (SELECT 1 FROM Donation WHERE Email = 'donor1@example.com' AND Amount = 500);

INSERT INTO Donation (Name, Email, Amount, Purpose, Frequency)
SELECT '李女士', 'donor2@example.com', 1000, '东北虎保护', '每月'
WHERE NOT EXISTS (SELECT 1 FROM Donation WHERE Email = 'donor2@example.com' AND Amount = 1000);

INSERT INTO Donation (Name, Email, Amount, Purpose, Frequency)
SELECT '王先生', 'donor3@example.com', 200, '海洋动物保护', '一次性'
WHERE NOT EXISTS (SELECT 1 FROM Donation WHERE Email = 'donor3@example.com' AND Amount = 200);

INSERT INTO Donation (Name, Email, Amount, Purpose, Frequency)
SELECT '赵女士', 'donor4@example.com', 3000, '综合保护项目', '每季度'
WHERE NOT EXISTS (SELECT 1 FROM Donation WHERE Email = 'donor4@example.com' AND Amount = 3000);

INSERT INTO Donation (Name, Email, Amount, Purpose, Frequency)
SELECT '钱先生', 'donor5@example.com', 100, '教育项目', '每月'
WHERE NOT EXISTS (SELECT 1 FROM Donation WHERE Email = 'donor5@example.com' AND Amount = 100);

INSERT INTO Donation (Name, Email, Amount, Purpose, Frequency)
SELECT '孙女士', 'donor6@example.com', 5000, '栖息地保护', '一次性'
WHERE NOT EXISTS (SELECT 1 FROM Donation WHERE Email = 'donor6@example.com' AND Amount = 5000);

-- ============================================
-- 插入动物分类测试数据
-- ============================================
INSERT INTO AnimalCategory (CategoryName, Description)
SELECT '哺乳动物', '包括大熊猫、北极熊等哺乳类濒危动物'
WHERE NOT EXISTS (SELECT 1 FROM AnimalCategory WHERE CategoryName = '哺乳动物');

INSERT INTO AnimalCategory (CategoryName, Description)
SELECT '鸟类', '包括各种濒危鸟类'
WHERE NOT EXISTS (SELECT 1 FROM AnimalCategory WHERE CategoryName = '鸟类');

INSERT INTO AnimalCategory (CategoryName, Description)
SELECT '爬行动物', '包括各种濒危爬行动物'
WHERE NOT EXISTS (SELECT 1 FROM AnimalCategory WHERE CategoryName = '爬行动物');

INSERT INTO AnimalCategory (CategoryName, Description)
SELECT '海洋动物', '包括各种濒危海洋生物'
WHERE NOT EXISTS (SELECT 1 FROM AnimalCategory WHERE CategoryName = '海洋动物');

-- ============================================
-- 插入濒危动物测试数据
-- ============================================
INSERT INTO Animal (CategoryId, AnimalName, ScientificName, Habitat, Description, Status, ImageUrl)
SELECT (SELECT Id FROM AnimalCategory WHERE CategoryName = '哺乳动物' LIMIT 1),
       '大熊猫', 'Ailuropoda melanoleuca', '中国四川、陕西和甘肃',
       '大熊猫是中国特有的珍稀动物，被誉为"活化石"和"中国国宝"。它们以竹子为主食，每天需要花费12-16小时进食。',
       '濒危', '/images/panda.jpg'
WHERE NOT EXISTS (SELECT 1 FROM Animal WHERE AnimalName = '大熊猫');

INSERT INTO Animal (CategoryId, AnimalName, ScientificName, Habitat, Description, Status, ImageUrl)
SELECT (SELECT Id FROM AnimalCategory WHERE CategoryName = '哺乳动物' LIMIT 1),
       '北极熊', 'Ursus maritimus', '北极圈附近',
       '北极熊是世界上最大的陆地食肉动物，它们依赖海冰进行捕猎、繁殖和休息。',
       '易危', '/images/polar_bear.jpg'
WHERE NOT EXISTS (SELECT 1 FROM Animal WHERE AnimalName = '北极熊');

INSERT INTO Animal (CategoryId, AnimalName, ScientificName, Habitat, Description, Status, ImageUrl)
SELECT (SELECT Id FROM AnimalCategory WHERE CategoryName = '哺乳动物' LIMIT 1),
       '穿山甲', 'Pholidota', '亚洲和非洲的热带地区',
       '穿山甲是世界上唯一覆盖鳞片的哺乳动物，因鳞片被认为具有药用价值而遭到大量捕杀。',
       '极危', '/images/pangolin.jpg'
WHERE NOT EXISTS (SELECT 1 FROM Animal WHERE AnimalName = '穿山甲');

INSERT INTO Animal (CategoryId, AnimalName, ScientificName, Habitat, Description, Status, ImageUrl)
SELECT (SELECT Id FROM AnimalCategory WHERE CategoryName = '海洋动物' LIMIT 1),
       '小头鼠海豚', 'Phocoena sinus', '墨西哥加利福尼亚湾北部',
       '小头鼠海豚是世界上最濒危的海洋哺乳动物，目前仅存约10只。',
       '极危', '/images/vaquita.jpg'
WHERE NOT EXISTS (SELECT 1 FROM Animal WHERE AnimalName = '小头鼠海豚');

-- ============================================
-- 插入专题活动测试数据
-- ============================================
INSERT INTO SpecialActivity (ActivityName, ActivityType, Description, StartDate, EndDate, Location, Status)
SELECT '城市公园清洁日', '环保活动', '一起清理城市公园垃圾，为野生动物创造更清洁的生存环境。',
       '2025-07-15 09:00:00', '2025-07-15 17:00:00', '北京奥林匹克森林公园', 'active'
WHERE NOT EXISTS (SELECT 1 FROM SpecialActivity WHERE ActivityName = '城市公园清洁日');

INSERT INTO SpecialActivity (ActivityName, ActivityType, Description, StartDate, EndDate, Location, Status)
SELECT '野生动物保护讲座', '教育活动', '由知名动物学家主讲，探讨当前濒危动物保护面临的挑战和解决方案。',
       '2025-08-05 14:00:00', '2025-08-05 17:00:00', '上海自然博物馆', 'active'
WHERE NOT EXISTS (SELECT 1 FROM SpecialActivity WHERE ActivityName = '野生动物保护讲座');

INSERT INTO SpecialActivity (ActivityName, ActivityType, Description, StartDate, EndDate, Location, Status)
SELECT '山区植树活动', '环保活动', '参与山区植树造林活动，为濒危动物恢复栖息地。提供交通、食宿和植树工具，欢迎家庭和团体报名。',
       '2025-09-20 08:00:00', '2025-09-20 18:00:00', '云南西双版纳自然保护区', 'active'
WHERE NOT EXISTS (SELECT 1 FROM SpecialActivity WHERE ActivityName = '山区植树活动');

-- ============================================
-- 插入公告测试数据
-- ============================================
INSERT INTO Announcement (Title, Content, Type, Author, Status)
SELECT '关于野生动物保护法修订的公告',
       '根据最新修订的《中华人民共和国野生动物保护法》，我们将加强对濒危动物的保护措施。新法规明确规定了禁止非法猎捕、杀害、收购、运输、出售国家重点保护野生动物及其制品的行为，并加大了处罚力度。我们呼吁广大市民积极参与野生动物保护工作，共同维护生态平衡。',
       'law', '管理员', 'published'
WHERE NOT EXISTS (SELECT 1 FROM Announcement WHERE Title = '关于野生动物保护法修订的公告');

INSERT INTO Announcement (Title, Content, Type, Author, Status)
SELECT '2025年度保护项目进展公告',
       '2025年度我们成功支持了多个保护项目，包括大熊猫栖息地恢复、东北虎保护等。截至目前，我们已经投入资金500万元，支持了20个保护项目，帮助超过50种濒危物种改善了生存状况。感谢所有支持者的贡献！',
       'announcement', '管理员', 'published'
WHERE NOT EXISTS (SELECT 1 FROM Announcement WHERE Title = '2025年度保护项目进展公告');

-- ============================================
-- 插入募捐活动测试数据
-- ============================================
INSERT INTO FundraisingActivity (ActivityName, Description, TargetAmount, CurrentAmount, StartDate, EndDate, Status)
SELECT '大熊猫栖息地保护募捐', '为保护大熊猫栖息地，我们需要筹集资金用于栖息地恢复和保护工作。您的每一份捐赠都将直接用于大熊猫保护项目。',
       100000.00, 25000.00, '2025-01-01 00:00:00', '2025-12-31 23:59:59', 'active'
WHERE NOT EXISTS (SELECT 1 FROM FundraisingActivity WHERE ActivityName = '大熊猫栖息地保护募捐');

INSERT INTO FundraisingActivity (ActivityName, Description, TargetAmount, CurrentAmount, StartDate, EndDate, Status)
SELECT '海洋动物救援基金', '为保护海洋濒危动物，建立救援基金，支持海洋动物保护和研究工作。基金将用于海洋动物救助、栖息地保护和科学研究。',
       50000.00, 12000.00, '2025-01-01 00:00:00', '2025-12-31 23:59:59', 'active'
WHERE NOT EXISTS (SELECT 1 FROM FundraisingActivity WHERE ActivityName = '海洋动物救援基金');

-- ============================================
-- 查询验证数据
-- ============================================
SELECT '用户总数' AS 类型, COUNT(*) AS 数量 FROM T_User;
SELECT '管理员数量' AS 类型, COUNT(*) AS 数量 FROM T_User WHERE Role = 'admin';
SELECT '联系表单总数' AS 类型, COUNT(*) AS 数量 FROM Contact;
SELECT '捐赠记录总数' AS 类型, COUNT(*) AS 数量 FROM Donation;
SELECT '捐赠总金额' AS 类型, SUM(Amount) AS 金额 FROM Donation;
SELECT '动物分类总数' AS 类型, COUNT(*) AS 数量 FROM AnimalCategory;
SELECT '濒危动物总数' AS 类型, COUNT(*) AS 数量 FROM Animal;
SELECT '专题活动总数' AS 类型, COUNT(*) AS 数量 FROM SpecialActivity;
SELECT '公告总数' AS 类型, COUNT(*) AS 数量 FROM Announcement;
SELECT '募捐活动总数' AS 类型, COUNT(*) AS 数量 FROM FundraisingActivity;
SELECT '评论总数' AS 类型, COUNT(*) AS 数量 FROM Comment;
SELECT '活动报名总数' AS 类型, COUNT(*) AS 数量 FROM ActivityRegistration;

-- ============================================
-- 数据库初始化完成！
-- ============================================



