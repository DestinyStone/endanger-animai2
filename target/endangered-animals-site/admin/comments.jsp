<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.example.model.Comment" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>评论审批管理</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <style>
        * { margin: 0; padding: 0; box-sizing: border-box; }
        body { font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif; background: #f5f5f5; }
        .admin-container { display: flex; min-height: 100vh; }
        .sidebar { width: 250px; background: #2E7D32; color: white; padding: 20px 0; }
        .sidebar h2 { padding: 0 20px 20px; border-bottom: 1px solid rgba(255,255,255,0.1); }
        .sidebar ul { list-style: none; }
        .sidebar ul li a { display: block; padding: 15px 20px; color: white; text-decoration: none; transition: background 0.3s; }
        .sidebar ul li a:hover, .sidebar ul li a.active { background: rgba(255,255,255,0.1); }
        .main-content { flex: 1; padding: 30px; }
        .header { background: white; padding: 20px; border-radius: 8px; margin-bottom: 30px; box-shadow: 0 2px 4px rgba(0,0,0,0.1); display: flex; justify-content: space-between; align-items: center; }
        .search-box { display: flex; gap: 10px; margin-bottom: 20px; }
        .search-box input, .search-box select { flex: 1; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        .btn { padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; text-decoration: none; display: inline-block; }
        .btn-primary { background: #4CAF50; color: white; }
        .btn-danger { background: #f44336; color: white; }
        .btn-secondary { background: #757575; color: white; }
        .btn-warning { background: #FF9800; color: white; }
        .table-container { background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #f5f5f5; font-weight: 600; }
        .badge { padding: 5px 10px; border-radius: 3px; font-size: 12px; }
        .badge-pending { background: #FF9800; color: white; }
        .badge-approved { background: #4CAF50; color: white; }
        .badge-rejected { background: #f44336; color: white; }
        .comment-content { max-width: 400px; word-wrap: break-word; }
    </style>
</head>
<body>
    <div class="admin-container">
        <div class="sidebar">
            <h2><i class="fas fa-shield-alt"></i> 管理员后台</h2>
            <ul>
                <li><a href="${pageContext.request.contextPath}/admin/dashboard"><i class="fas fa-tachometer-alt"></i> 仪表盘</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/users"><i class="fas fa-users"></i> 用户管理</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/animals"><i class="fas fa-paw"></i> 动物管理</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/activities"><i class="fas fa-calendar-alt"></i> 专题活动</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/announcements"><i class="fas fa-bullhorn"></i> 公告法制</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/fundraising"><i class="fas fa-hand-holding-heart"></i> 募捐活动</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/comments" class="active"><i class="fas fa-comments"></i> 评论审批</a></li>
                <li><a href="${pageContext.request.contextPath}/app/logout"><i class="fas fa-sign-out-alt"></i> 退出登录</a></li>
            </ul>
        </div>
        <div class="main-content">
            <div class="header">
                <h1>评论审批管理</h1>
            </div>
            <div class="search-box">
                <form method="get" action="${pageContext.request.contextPath}/admin/comments" style="display: flex; width: 100%; gap: 10px;">
                    <select name="status">
                        <option value="">全部状态</option>
                        <option value="pending" ${status == 'pending' ? 'selected' : ''}>待审核</option>
                        <option value="approved" ${status == 'approved' ? 'selected' : ''}>已通过</option>
                        <option value="rejected" ${status == 'rejected' ? 'selected' : ''}>已拒绝</option>
                    </select>
                    <button type="submit" class="btn btn-secondary"><i class="fas fa-search"></i> 筛选</button>
                </form>
            </div>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>用户</th>
                            <th>评论内容</th>
                            <th>父评论ID</th>
                            <th>状态</th>
                            <th>发布时间</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<Comment> comments = (List<Comment>) request.getAttribute("comments");
                           SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
                           if (comments != null && !comments.isEmpty()) {
                               for (Comment comment : comments) {
                        %>
                        <tr>
                            <td><%= comment.getId() %></td>
                            <td><%= comment.getRealName() != null && !comment.getRealName().isEmpty() 
                                    ? comment.getRealName() 
                                    : (comment.getUsername() != null ? comment.getUsername() : "匿名") %></td>
                            <td class="comment-content"><%= comment.getContent() %></td>
                            <td><%= comment.getParentId() != null ? comment.getParentId() : "-" %></td>
                            <td>
                                <span class="badge badge-<%= comment.getStatus() %>">
                                    <% if ("pending".equals(comment.getStatus())) { %>
                                        待审核
                                    <% } else if ("approved".equals(comment.getStatus())) { %>
                                        已通过
                                    <% } else { %>
                                        已拒绝
                                    <% } %>
                                </span>
                            </td>
                            <td><%= comment.getCreateTime() != null ? sdf.format(comment.getCreateTime()) : "" %></td>
                            <td>
                                <% if ("pending".equals(comment.getStatus())) { %>
                                <button class="btn btn-primary" onclick="approveComment(<%= comment.getId() %>)">通过</button>
                                <button class="btn btn-danger" onclick="rejectComment(<%= comment.getId() %>)">拒绝</button>
                                <% } else if ("approved".equals(comment.getStatus())) { %>
                                <button class="btn btn-warning" onclick="rejectComment(<%= comment.getId() %>)">拒绝</button>
                                <% } else { %>
                                <button class="btn btn-primary" onclick="approveComment(<%= comment.getId() %>)">通过</button>
                                <% } %>
                                <button class="btn btn-danger" onclick="deleteComment(<%= comment.getId() %>)">删除</button>
                            </td>
                        </tr>
                        <% }
                           } else { %>
                        <tr>
                            <td colspan="7" style="text-align: center; padding: 40px;">暂无评论</td>
                        </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <script>
        function approveComment(id) {
            if (confirm('确定要通过这条评论吗？')) {
                updateCommentStatus(id, 'approved');
            }
        }

        function rejectComment(id) {
            if (confirm('确定要拒绝这条评论吗？')) {
                updateCommentStatus(id, 'rejected');
            }
        }

        function deleteComment(id) {
            if (confirm('确定要删除这条评论吗？')) {
                const formData = new URLSearchParams();
                formData.append('id', id);
                fetch('<%= request.getContextPath() %>/admin/comment/delete', {
                    method: 'POST',
                    headers: {
                        'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8'
                    },
                    body: formData.toString()
                })
                .then(response => response.json())
                .then(data => {
                    alert(data.message);
                    if (data.success) {
                        location.reload();
                    }
                });
            }
        }

        function updateCommentStatus(id, status) {
            const formData = new URLSearchParams();
            formData.append('id', id);
            formData.append('status', status);
            fetch('<%= request.getContextPath() %>/admin/comment/update-status', {
                method: 'POST',
                headers: {
                    'Content-Type': 'application/x-www-form-urlencoded;charset=UTF-8'
                },
                body: formData.toString()
            })
            .then(response => response.json())
            .then(data => {
                alert(data.message);
                if (data.success) {
                    location.reload();
                }
            });
        }
    </script>
</body>
</html>

