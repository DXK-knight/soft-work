# -*- coding: utf-8 -*-
"""生成完整的 reseed_demo_data.sql（UTF-8）"""
import random

OUT = r"e:\下载的文件\EPMSystem\Mysql\reseed_demo_data.sql"

HEADER = """-- EPMSystem 演示数据重填脚本（30 名普通员工）
-- 密码均为 123456
SET NAMES utf8mb4;
USE performance_db;
SET FOREIGN_KEY_CHECKS = 0;

DELETE FROM t_review_indicator_score;
DELETE FROM t_approval_record;
DELETE FROM t_approval_flow;
DELETE FROM t_work_log;
DELETE FROM t_performance_summary;
DELETE FROM t_performance_review;
DELETE FROM t_performance_goal;
DELETE FROM t_performance_appeal;
DELETE FROM t_notification;
DELETE FROM t_user;
DELETE FROM t_role;
DELETE FROM t_department;
DELETE FROM t_indicator;
DELETE FROM t_performance_cycle;

INSERT INTO t_role (role_id, role_name, role_code) VALUES
(1, '普通员工', 'EMPLOYEE'),
(2, '部门领导', 'LEADER'),
(3, '系统管理员', 'ADMIN');

INSERT INTO t_department (dept_id, dept_name, create_time) VALUES
(1, '研发部', NOW()),
(2, '人事部', NOW()),
(3, '市场部', NOW());

INSERT INTO t_user (user_id, username, password_hash, real_name, dept_id, role_id, status) VALUES
(1, 'admin', '123456', '系统管理员', 2, 3, 1),
(2, 'lead1', '123456', '研发经理李四', 1, 2, 1),
(3, 'lead2', '123456', '人事经理王芳', 2, 2, 1),
(4, 'lead3', '123456', '市场经理赵强', 3, 2, 1);

INSERT INTO t_performance_cycle (cycle_id, cycle_name, start_date, end_date, status, create_time) VALUES
(1, '2026年第二季度考核', '2026-04-01', '2026-06-30', 'Running', NOW()),
(2, '2026年第三季度考核', '2026-07-01', '2026-09-30', 'NotStarted', NOW());

INSERT INTO t_indicator (indicator_id, indicator_name, indicator_type, score_standard, default_weight, status, create_time) VALUES
(1, '工作业绩完成度', 'Performance', '按目标完成比例评分，完成率越高得分越高', 40, 1, NOW()),
(2, '专业能力', 'Ability', '专业技能、学习与解决问题能力', 30, 1, NOW()),
(3, '工作态度', 'Attitude', '责任心、协作精神与主动性', 30, 1, NOW());

SET FOREIGN_KEY_CHECKS = 1;
"""

rd_names = ["张三", "李四", "王五", "赵六", "钱七", "孙八", "周九", "吴十", "郑十一", "冯十二"]
hr_names = ["刘一", "杨二", "黄三", "林四", "何五", "高六", "罗七", "梁八", "宋九", "唐十"]
mk_names = ["沈一", "姚二", "卢三", "魏四", "薛五", "叶六", "阎七", "余八", "潘九", "杜十"]

employees = []
uid = 5
for name in rd_names:
    employees.append((uid, f"user{uid + 96}", f"研发员工{name}", 1))
    uid += 1
for name in hr_names:
    employees.append((uid, f"user{uid + 96}", f"人事员工{name}", 2))
    uid += 1
for name in mk_names:
    employees.append((uid, f"user{uid + 96}", f"市场员工{name}", 3))
    uid += 1

lines = [HEADER.strip(), "", "-- 30 名普通员工"]
for e in employees:
    lines.append(
        f"INSERT INTO t_user (user_id, username, password_hash, real_name, dept_id, role_id, status) "
        f"VALUES ({e[0]}, '{e[1]}', '123456', '{e[2]}', {e[3]}, 1, 1);"
    )

# ... rest same as generate_reseed.py body
goal_id = 1001
lines.append("-- 绩效目标")
for e in employees[:20]:
    uid = e[0]
    status = "Active" if uid % 3 != 0 else "Draft"
    if uid % 7 == 0:
        status = "Completed"
    cur = random.randint(1, 4) if status == "Active" else 0
    lines.append(
        f"INSERT INTO t_performance_goal (goal_id, user_id, creator_id, title, description, "
        f"target_value, current_value, weight, period_month, cycle_id, status, create_time, update_time) "
        f"VALUES ({goal_id}, {uid}, {uid}, '完成本月核心工作任务', '季度重点工作目标', "
        f"5, {cur}, 100, '2026-06', 1, '{status}', NOW(), NOW());"
    )
    goal_id += 1

log_id = 1
flow_id = 10001
record_id = 20001
contents = [
    "完成需求分析与文档编写", "参与代码评审与缺陷修复", "接口开发与联调测试",
    "编写单元测试用例", "参加部门周会并整理纪要", "优化数据库查询性能",
    "前端页面开发与样式调整", "协助新人熟悉业务流程", "整理项目风险清单", "完成月度工作总结",
]
lines.append("-- 工作日志")
for e in employees:
    uid, _, _, dept = e
    n_logs = random.randint(2, 5)
    g_ref = 1001 + (uid - 5) if uid <= 24 else None
    for _ in range(n_logs):
        day = random.randint(1, 28)
        wd = f"2026-06-{day:02d}"
        r = random.random()
        status = "Final" if r < 0.55 else "Pending" if r < 0.70 else "Draft" if r < 0.90 else "Rejected"
        prog = random.randint(40, 100)
        hrs = round(random.uniform(4, 9), 1)
        content = random.choice(contents)
        gid_clause = "NULL"
        gap = 0
        if status != "Draft" and g_ref is not None:
            gid_clause = str(g_ref)
            if status == "Final":
                gap = 1
        lines.append(
            f"INSERT INTO t_work_log (log_id, user_id, goal_id, goal_progress_applied, content, "
            f"work_date, hours, progress, status, create_time, update_time) VALUES "
            f"({log_id}, {uid}, {gid_clause}, {gap}, '{content}', '{wd}', {hrs}, {prog}, "
            f"'{status}', NOW(), NOW());"
        )
        leader = 2 if dept == 1 else (3 if dept == 2 else 4)
        if status in ("Final", "Rejected", "Pending"):
            finished = 1 if status in ("Final", "Rejected") else 0
            lines.append(
                f"INSERT INTO t_approval_flow (flow_id, log_id, current_node_id, is_finished, create_time) "
                f"VALUES ({flow_id}, {log_id}, {leader}, {finished}, NOW());"
            )
            if status in ("Final", "Rejected"):
                action = "Approved" if status == "Final" else "Rejected"
                comment = "" if action == "Approved" else "内容不够详细，请补充"
                lines.append(
                    f"INSERT INTO t_approval_record (record_id, flow_id, approver_id, comment, action, action_time) "
                    f"VALUES ({record_id}, {flow_id}, {leader}, '{comment}', '{action}', NOW());"
                )
                record_id += 1
            flow_id += 1
        log_id += 1

lines.append("-- 绩效考核")
review_id = 3001
for e in employees:
    uid = e[0]
    mod = uid % 5
    if mod == 0:
        st, self_s, leader_s, final_s, grade = "Draft", None, None, None, None
    elif mod == 1:
        st, self_s, leader_s, final_s, grade = "SelfSubmitted", 82.0, None, None, None
    elif mod == 2:
        st, self_s, leader_s, final_s, grade = "Completed", 85.0, 88.0, 87.1, "A"
    else:
        st, self_s, leader_s, final_s, grade = "Completed", 78.0, 80.0, 79.4, "B"
    fs = str(final_s) if final_s is not None else "NULL"
    gs = f"'{grade}'" if grade else "NULL"
    ss = str(self_s) if self_s is not None else "NULL"
    ls = str(leader_s) if leader_s is not None else "NULL"
    lines.append(
        f"INSERT INTO t_performance_review (review_id, user_id, period_month, self_score, self_comment, "
        f"leader_score, leader_comment, final_score, grade, status, create_time, update_time) VALUES "
        f"({review_id}, {uid}, '2026-06', {ss}, '本月工作完成情况自评', {ls}, '继续努力', "
        f"{fs}, {gs}, '{st}', NOW(), NOW());"
    )
    if self_s is not None:
        for ind in (1, 2, 3):
            lines.append(
                f"INSERT INTO t_review_indicator_score (review_id, indicator_id, score_type, score) "
                f"VALUES ({review_id}, {ind}, 'Self', {self_s});"
            )
    if leader_s is not None:
        for ind in (1, 2, 3):
            lines.append(
                f"INSERT INTO t_review_indicator_score (review_id, indicator_id, score_type, score) "
                f"VALUES ({review_id}, {ind}, 'Leader', {leader_s});"
            )
    review_id += 1

lines.append("-- 月度绩效汇总")
summary_id = 4001
for e in employees:
    uid = e[0]
    total = random.randint(2, 6)
    approved = random.randint(0, total)
    rate = approved / total if total else 0
    score = round(rate * 60 + random.uniform(20, 40), 1)
    lines.append(
        f"INSERT INTO t_performance_summary (summary_id, user_id, summary_month, total_logs, "
        f"approved_logs, performance_score, calculate_time) VALUES "
        f"({summary_id}, {uid}, '2026-06', {total}, {approved}, {score}, NOW());"
    )
    summary_id += 1

lines.append("-- 申诉与通知")
lines.append(
    "INSERT INTO t_performance_appeal (appeal_id, user_id, ref_type, ref_id, reason, status, "
    "handler_id, handle_comment, create_time, handle_time) VALUES "
    "(5001, 5, 'LOG', 1, '驳回理由不充分，申请复核', 'Pending', NULL, NULL, NOW(), NULL);"
)
lines.append(
    "INSERT INTO t_notification (notification_id, user_id, type, title, content, is_read, create_time) "
    "VALUES (6001, 2, 'REVIEW', '待领导评分', '有员工已完成自评，请及时评分', 0, NOW());"
)
lines.append(
    "INSERT INTO t_notification (notification_id, user_id, type, title, content, is_read, create_time) "
    "VALUES (6002, 5, 'GOAL', '绩效目标通知', '您的绩效目标已通过审批', 0, NOW());"
)

with open(OUT, "w", encoding="utf-8") as f:
    f.write("\n".join(lines) + "\n")

print(f"Written {OUT}: {len(employees)} employees, {log_id - 1} logs")
