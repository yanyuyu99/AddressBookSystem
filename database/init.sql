CREATE TABLE IF NOT EXISTS user (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(64) NOT NULL,
    phone VARCHAR(30),
    email VARCHAR(100),
    school VARCHAR(100)
);

CREATE TABLE IF NOT EXISTS contact (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(30),
    email VARCHAR(100),
    school VARCHAR(100),
    wechat VARCHAR(100),
    qq VARCHAR(30),
    birthday DATE,
    address VARCHAR(255),
    remark TEXT,
    tags VARCHAR(255),
    is_deleted TINYINT(1) NOT NULL DEFAULT 0,
    CONSTRAINT fk_contact_user
        FOREIGN KEY (user_id) REFERENCES user(id)
        ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS external_contact (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    phone VARCHAR(30),
    email VARCHAR(100),
    school VARCHAR(100),
    wechat VARCHAR(100),
    qq VARCHAR(30),
    birthday DATE,
    address VARCHAR(255),
    remark TEXT
);

CREATE TABLE IF NOT EXISTS remind (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    remind_date DATE NOT NULL,
    remind_time TIME,
    type VARCHAR(50),
    repeat_type VARCHAR(50),
    is_active TINYINT(1) NOT NULL DEFAULT 1,
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_remind_user
        FOREIGN KEY (user_id) REFERENCES user(id)
        ON DELETE CASCADE
);
