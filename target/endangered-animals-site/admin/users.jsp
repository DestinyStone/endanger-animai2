<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.example.model.User" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>用户管理</title>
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
        .search-box input { flex: 1; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        .btn { padding: 10px 20px; border: none; border-radius: 5px; cursor: pointer; text-decoration: none; display: inline-block; }
        .btn-primary { background: #4CAF50; color: white; }
        .btn-danger { background: #f44336; color: white; }
        .btn-secondary { background: #757575; color: white; }
        .table-container { background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #f5f5f5; font-weight: 600; }
        .modal { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); }
        .modal-content { background: white; margin: 50px auto; padding: 30px; border-radius: 8px; width: 500px; max-width: 90%; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: 600; }
        .form-group input, .form-group select { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        .badge { padding: 5px 10px; border-radius: 3px; font-size: 12px; }
        .badge-admin { background: #f44336; color: white; }
        .badge-user { background: #4CAF50; color: white; }
    </style>
</head>
<body>
    <div class="admin-container">
        <div class="sidebar">
            <h2><i class="fas fa-shield-alt"></i> 管理员后台</h2>
            <ul>
                <li><a href="${pageContext.request.contextPath}/admin/dashboard"><i class="fas fa-tachometer-alt"></i> 仪表盘</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/users" class="active"><i class="fas fa-users"></i> 用户管理</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/animals"><i class="fas fa-paw"></i> 动物管理</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/activities"><i class="fas fa-calendar-alt"></i> 专题活动</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/announcements"><i class="fas fa-bullhorn"></i> 公告法制</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/fundraising"><i class="fas fa-hand-holding-heart"></i> 募捐活动</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/comments"><i class="fas fa-comments"></i> 评论审批</a></li>
                <li><a href="${pageContext.request.contextPath}/app/logout"><i class="fas fa-sign-out-alt"></i> 退出登录</a></li>
            </ul>
        </div>
        <div class="main-content">
            <div class="header">
                <h1>用户管理</h1>
                <button class="btn btn-primary" onclick="showAddModal()"><i class="fas fa-plus"></i> 添加用户</button>
            </div>
            <div class="search-box">
                <form method="get" action="${pageContext.request.contextPath}/admin/users" style="display: flex; width: 100%; gap: 10px;">
                    <input type="text" name="keyword" placeholder="搜索用户名或角色..." value="${keyword}">
                    <button type="submit" class="btn btn-secondary"><i class="fas fa-search"></i> 搜索</button>
                </form>
            </div>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>用户名</th>
                            <th>角色</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<User> users = (List<User>) request.getAttribute("users");
                           if (users != null) {
                               for (User user : users) { %>
                        <tr>
                            <td><%= user.getId() %></td>
                            <td><%= user.getUsername() %></td>
                            <td><span class="badge badge-<%= "admin".equals(user.getRole()) ? "admin" : "user" %>">
                                <%= "admin".equals(user.getRole()) ? "管理员" : "普通用户" %></span></td>
                            <td>
                                <button class="btn btn-secondary" onclick="editUser(<%= user.getId() %>, '<%= user.getUsername() %>', '<%= user.getRole() %>')">编辑</button>
                                <button class="btn btn-danger" onclick="deleteUser(<%= user.getId() %>)">删除</button>
                            </td>
                        </tr>
                        <% }
                           } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- 添加/编辑用户模态框 -->
    <div id="userModal" class="modal">
        <div class="modal-content">
            <h2 id="modalTitle">添加用户</h2>
            <form id="userForm" onsubmit="saveUser(event)">
                <input type="hidden" id="userId" name="id">
                <div class="form-group">
                    <label>用户名</label>
                    <input type="text" id="username" name="username" required>
                </div>
                <div class="form-group">
                    <label>密码</label>
                    <input type="password" id="password" name="password" required>
                </div>
                <div class="form-group">
                    <label>角色</label>
                    <select id="role" name="role" required>
                        <option value="user">普通用户</option>
                        <option value="admin">管理员</option>
                    </select>
                </div>
                <div style="text-align: right; margin-top: 20px;">
                    <button type="button" class="btn btn-secondary" onclick="closeModal()">取消</button>
                    <button type="submit" class="btn btn-primary">保存</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        function showAddModal() {
            document.getElementById('modalTitle').textContent = '添加用户';
            document.getElementById('userForm').reset();
            document.getElementById('userId').value = '';
            document.getElementById('userModal').style.display = 'block';
        }

        function editUser(id, username, role) {
            document.getElementById('modalTitle').textContent = '编辑用户';
            document.getElementById('userId').value = id;
            document.getElementById('username').value = username;
            document.getElementById('role').value = role;
            document.getElementById('password').required = false;
            document.getElementById('userModal').style.display = 'block';
        }

        function closeModal() {
            document.getElementById('userModal').style.display = 'none';
        }

        function saveUser(e) {
            e.preventDefault();
            const formData = new URLSearchParams();
            formData.append('username', document.getElementById('username').value);
            formData.append('password', document.getElementById('password').value);
            formData.append('role', document.getElementById('role').value);
            const userId = document.getElementById('userId').value;
            if (userId) {
                formData.append('id', userId);
            }
            const url = userId ? '<%= request.getContextPath() %>/admin/user/update' : '<%= request.getContextPath() %>/admin/user/add';
            
            fetch(url, {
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

        function deleteUser(id) {
            if (confirm('确定要删除这个用户吗？')) {
                const formData = new URLSearchParams();
                formData.append('id', id);
                fetch('<%= request.getContextPath() %>/admin/user/delete', {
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

        window.onclick = function(event) {
            const modal = document.getElementById('userModal');
            if (event.target == modal) {
                closeModal();
            }
        }
    </script>
</body>
</html>

