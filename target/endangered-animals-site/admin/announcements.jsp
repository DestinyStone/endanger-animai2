<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.example.model.Announcement" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>公告与法制管理</title>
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
        .table-container { background: white; border-radius: 8px; overflow: hidden; box-shadow: 0 2px 4px rgba(0,0,0,0.1); }
        table { width: 100%; border-collapse: collapse; }
        th, td { padding: 15px; text-align: left; border-bottom: 1px solid #eee; }
        th { background: #f5f5f5; font-weight: 600; }
        .modal { display: none; position: fixed; z-index: 1000; left: 0; top: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); }
        .modal-content { background: white; margin: 50px auto; padding: 30px; border-radius: 8px; width: 700px; max-width: 90%; max-height: 90vh; overflow-y: auto; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: 600; }
        .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        .form-group textarea { min-height: 150px; }
        .badge { padding: 5px 10px; border-radius: 3px; font-size: 12px; }
        .badge-announcement { background: #2196F3; color: white; }
        .badge-law { background: #FF9800; color: white; }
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
                <li><a href="${pageContext.request.contextPath}/admin/announcements" class="active"><i class="fas fa-bullhorn"></i> 公告法制</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/fundraising"><i class="fas fa-hand-holding-heart"></i> 募捐活动</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/comments"><i class="fas fa-comments"></i> 评论审批</a></li>
                <li><a href="${pageContext.request.contextPath}/app/logout"><i class="fas fa-sign-out-alt"></i> 退出登录</a></li>
            </ul>
        </div>
        <div class="main-content">
            <div class="header">
                <h1>公告与法制管理</h1>
                <button class="btn btn-primary" onclick="showAddModal()"><i class="fas fa-plus"></i> 添加公告</button>
            </div>
            <div class="search-box">
                <form method="get" action="${pageContext.request.contextPath}/admin/announcements" style="display: flex; width: 100%; gap: 10px;">
                    <input type="text" name="keyword" placeholder="搜索标题或内容..." value="${keyword}">
                    <select name="type">
                        <option value="">全部类型</option>
                        <option value="announcement" ${type == 'announcement' ? 'selected' : ''}>公告</option>
                        <option value="law" ${type == 'law' ? 'selected' : ''}>法制</option>
                    </select>
                    <button type="submit" class="btn btn-secondary"><i class="fas fa-search"></i> 搜索</button>
                </form>
            </div>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>标题</th>
                            <th>类型</th>
                            <th>发布人</th>
                            <th>发布时间</th>
                            <th>状态</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<Announcement> announcements = (List<Announcement>) request.getAttribute("announcements");
                           SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
                           if (announcements != null) {
                               for (Announcement announcement : announcements) { %>
                        <tr>
                            <td><%= announcement.getId() %></td>
                            <td><%= announcement.getTitle() %></td>
                            <td><span class="badge badge-<%= "law".equals(announcement.getType()) ? "law" : "announcement" %>">
                                <%= "law".equals(announcement.getType()) ? "法制" : "公告" %></span></td>
                            <td><%= announcement.getAuthor() != null ? announcement.getAuthor() : "" %></td>
                            <td><%= announcement.getPublishTime() != null ? sdf.format(announcement.getPublishTime()) : "" %></td>
                            <td><%
                                String status = announcement.getStatus();
                                if (status != null) {
                                    if ("published".equals(status)) {
                                        out.print("已发布");
                                    } else if ("draft".equals(status)) {
                                        out.print("草稿");
                                    } else {
                                        out.print(status);
                                    }
                                } else {
                                    out.print("");
                                }
                            %></td>
                            <td>
                                <button class="btn btn-secondary" onclick="editAnnouncement(<%= announcement.getId() %>)">编辑</button>
                                <button class="btn btn-danger" onclick="deleteAnnouncement(<%= announcement.getId() %>)">删除</button>
                            </td>
                        </tr>
                        <% }
                           } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- 添加/编辑公告模态框 -->
    <div id="announcementModal" class="modal">
        <div class="modal-content">
            <h2 id="modalTitle">添加公告</h2>
            <form id="announcementForm" onsubmit="saveAnnouncement(event)">
                <input type="hidden" id="announcementId" name="id">
                <div class="form-group">
                    <label>标题</label>
                    <input type="text" id="title" name="title" required>
                </div>
                <div class="form-group">
                    <label>类型</label>
                    <select id="type" name="type" required>
                        <option value="announcement">公告</option>
                        <option value="law">法制</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>内容</label>
                    <textarea id="content" name="content" required></textarea>
                </div>
                <div class="form-group">
                    <label>状态</label>
                    <select id="status" name="status">
                        <option value="published">已发布</option>
                        <option value="draft">草稿</option>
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
        const announcements = [
            <% if (announcements != null) {
                for (int i = 0; i < announcements.size(); i++) {
                    Announcement a = announcements.get(i);
                    if (i > 0) out.print(",");
            %>
            {id: <%= a.getId() %>, title: '<%= a.getTitle().replace("'", "\\'") %>',
             type: '<%= a.getType() != null ? a.getType() : "announcement" %>',
             content: '<%= a.getContent() != null ? a.getContent().replace("'", "\\'").replace("\n", "\\n").replace("\r", "") : "" %>',
             status: '<%= a.getStatus() != null ? a.getStatus() : "published" %>'}
            <% }
            } %>
        ];

        function showAddModal() {
            document.getElementById('modalTitle').textContent = '添加公告';
            document.getElementById('announcementForm').reset();
            document.getElementById('announcementId').value = '';
            document.getElementById('announcementModal').style.display = 'block';
        }

        function editAnnouncement(id) {
            const announcement = announcements.find(a => a.id === id);
            if (!announcement) return;
            document.getElementById('modalTitle').textContent = '编辑公告';
            document.getElementById('announcementId').value = announcement.id;
            document.getElementById('title').value = announcement.title;
            document.getElementById('type').value = announcement.type || 'announcement';
            document.getElementById('content').value = announcement.content || '';
            document.getElementById('status').value = announcement.status || 'published';
            document.getElementById('announcementModal').style.display = 'block';
        }

        function closeModal() {
            document.getElementById('announcementModal').style.display = 'none';
        }

        function saveAnnouncement(e) {
            e.preventDefault();
            const form = document.getElementById('announcementForm');
            const formData = new URLSearchParams();
            formData.append('title', document.getElementById('title').value);
            formData.append('content', document.getElementById('content').value);
            formData.append('type', document.getElementById('type').value);
            formData.append('status', document.getElementById('status').value);
            const announcementId = document.getElementById('announcementId').value;
            if (announcementId) {
                formData.append('id', announcementId);
            }
            const url = announcementId ? '<%= request.getContextPath() %>/admin/announcement/update' : '<%= request.getContextPath() %>/admin/announcement/add';
            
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

        function deleteAnnouncement(id) {
            if (confirm('确定要删除这个公告吗？')) {
                const formData = new URLSearchParams();
                formData.append('id', id);
                fetch('<%= request.getContextPath() %>/admin/announcement/delete', {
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
            const modal = document.getElementById('announcementModal');
            if (event.target == modal) {
                closeModal();
            }
        }
    </script>
</body>
</html>
