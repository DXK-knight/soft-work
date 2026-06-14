-- 重置管理员账号（用户名 admin，密码 123456）
USE performance_db;
UPDATE t_user SET password_hash = '123456', status = 1, role_id = 3 WHERE username = 'admin';
