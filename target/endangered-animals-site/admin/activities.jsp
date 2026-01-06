<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.example.model.SpecialActivity" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>专题活动管理</title>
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
        .modal-content { background: white; margin: 50px auto; padding: 30px; border-radius: 8px; width: 600px; max-width: 90%; max-height: 90vh; overflow-y: auto; }
        .form-group { margin-bottom: 20px; }
        .form-group label { display: block; margin-bottom: 5px; font-weight: 600; }
        .form-group input, .form-group select, .form-group textarea { width: 100%; padding: 10px; border: 1px solid #ddd; border-radius: 5px; }
        .form-group textarea { min-height: 100px; }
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
                <li><a href="${pageContext.request.contextPath}/admin/activities" class="active"><i class="fas fa-calendar-alt"></i> 专题活动</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/announcements"><i class="fas fa-bullhorn"></i> 公告法制</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/fundraising"><i class="fas fa-hand-holding-heart"></i> 募捐活动</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/comments"><i class="fas fa-comments"></i> 评论审批</a></li>
                <li><a href="${pageContext.request.contextPath}/app/logout"><i class="fas fa-sign-out-alt"></i> 退出登录</a></li>
            </ul>
        </div>
        <div class="main-content">
            <div class="header">
                <h1>专题活动管理</h1>
                <button class="btn btn-primary" onclick="showAddModal()"><i class="fas fa-plus"></i> 添加活动</button>
            </div>
            <div class="search-box">
                <form method="get" action="${pageContext.request.contextPath}/admin/activities" style="display: flex; width: 100%; gap: 10px;">
                    <input type="text" name="keyword" placeholder="搜索活动名称、类型或地点..." value="${keyword}">
                    <button type="submit" class="btn btn-secondary"><i class="fas fa-search"></i> 搜索</button>
                </form>
            </div>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>活动名称</th>
                            <th>活动类型</th>
                            <th>地点</th>
                            <th>开始时间</th>
                            <th>结束时间</th>
                            <th>状态</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<SpecialActivity> activities = (List<SpecialActivity>) request.getAttribute("activities");
                           SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm");
                           if (activities != null) {
                               for (SpecialActivity activity : activities) { %>
                        <tr>
                            <td><%= activity.getId() %></td>
                            <td><%= activity.getActivityName() %></td>
                            <td><%= activity.getActivityType() != null ? activity.getActivityType() : "" %></td>
                            <td><%= activity.getLocation() != null ? activity.getLocation() : "" %></td>
                            <td><%= activity.getStartDate() != null ? sdf.format(activity.getStartDate()) : "" %></td>
                            <td><%= activity.getEndDate() != null ? sdf.format(activity.getEndDate()) : "" %></td>
                            <td><%
                                String status = activity.getStatus();
                                if (status != null) {
                                    if ("active".equals(status)) {
                                        out.print("进行中");
                                    } else if ("completed".equals(status)) {
                                        out.print("已完成");
                                    } else if ("cancelled".equals(status)) {
                                        out.print("已取消");
                                    } else {
                                        out.print(status);
                                    }
                                } else {
                                    out.print("");
                                }
                            %></td>
                            <td>
                                <button class="btn btn-secondary" onclick="editActivity(<%= activity.getId() %>)">编辑</button>
                                <button class="btn btn-danger" onclick="deleteActivity(<%= activity.getId() %>)">删除</button>
                            </td>
                        </tr>
                        <% }
                           } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- 添加/编辑活动模态框 -->
    <div id="activityModal" class="modal">
        <div class="modal-content">
            <h2 id="modalTitle">添加专题活动</h2>
            <form id="activityForm" onsubmit="saveActivity(event)">
                <input type="hidden" id="activityId" name="id">
                <div class="form-group">
                    <label>活动名称</label>
                    <input type="text" id="activityName" name="activityName" required>
                </div>
                <div class="form-group">
                    <label>活动类型</label>
                    <input type="text" id="activityType" name="activityType" placeholder="如：环保活动、教育活动等">
                </div>
                <div class="form-group">
                    <label>描述</label>
                    <textarea id="description" name="description"></textarea>
                </div>
                <div class="form-group">
                    <label>地点</label>
                    <input type="text" id="location" name="location">
                </div>
                <div class="form-group">
                    <label>开始时间</label>
                    <input type="datetime-local" id="startDate" name="startDate">
                </div>
                <div class="form-group">
                    <label>结束时间</label>
                    <input type="datetime-local" id="endDate" name="endDate">
                </div>
                <div class="form-group">
                    <label>状态</label>
                    <select id="status" name="status">
                        <option value="active">进行中</option>
                        <option value="completed">已完成</option>
                        <option value="cancelled">已取消</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>图片</label>
                    <input type="file" id="imageFile" accept="image/*" onchange="uploadImage(this)">
                    <input type="hidden" id="imageUrl" name="imageUrl">
                    <div id="imagePreview" style="margin-top: 10px;"></div>
                </div>
                <div style="text-align: right; margin-top: 20px;">
                    <button type="button" class="btn btn-secondary" onclick="closeModal()">取消</button>
                    <button type="submit" class="btn btn-primary">保存</button>
                </div>
            </form>
        </div>
    </div>

    <script>
        const activities = [
            <% if (activities != null) {
                for (int i = 0; i < activities.size(); i++) {
                    SpecialActivity a = activities.get(i);
                    if (i > 0) out.print(",");
                    SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm");
            %>
            {id: <%= a.getId() %>, activityName: '<%= a.getActivityName() %>',
             activityType: '<%= a.getActivityType() != null ? a.getActivityType() : "" %>',
             description: '<%= a.getDescription() != null ? a.getDescription().replace("'", "\\'") : "" %>',
             location: '<%= a.getLocation() != null ? a.getLocation() : "" %>',
             status: '<%= a.getStatus() != null ? a.getStatus() : "active" %>',
             imageUrl: '<%= a.getImageUrl() != null ? a.getImageUrl() : "" %>',
             startDate: '<%= a.getStartDate() != null ? dateFormat.format(a.getStartDate()) : "" %>',
             endDate: '<%= a.getEndDate() != null ? dateFormat.format(a.getEndDate()) : "" %>'}
            <% }
            } %>
        ];

        function showAddModal() {
            document.getElementById('modalTitle').textContent = '添加专题活动';
            document.getElementById('activityForm').reset();
            document.getElementById('activityId').value = '';
            document.getElementById('imagePreview').innerHTML = '';
            document.getElementById('activityModal').style.display = 'block';
        }

        function editActivity(id) {
            const activity = activities.find(a => a.id === id);
            if (!activity) return;
            document.getElementById('modalTitle').textContent = '编辑专题活动';
            document.getElementById('activityId').value = activity.id;
            document.getElementById('activityName').value = activity.activityName;
            document.getElementById('activityType').value = activity.activityType || '';
            document.getElementById('description').value = activity.description || '';
            document.getElementById('location').value = activity.location || '';
            document.getElementById('status').value = activity.status || 'active';
            document.getElementById('imageUrl').value = activity.imageUrl || '';
            document.getElementById('startDate').value = activity.startDate || '';
            document.getElementById('endDate').value = activity.endDate || '';
            if (activity.imageUrl) {
                const preview = document.getElementById('imagePreview');
                let imageUrl = activity.imageUrl;
                if (!imageUrl.startsWith('http') && !imageUrl.startsWith('/')) {
                    imageUrl = '<%= request.getContextPath() %>/' + imageUrl;
                } else if (!imageUrl.startsWith('http')) {
                    imageUrl = '<%= request.getContextPath() %>' + imageUrl;
                }
                preview.innerHTML = '<img src="' + imageUrl + '" style="max-width: 200px; max-height: 200px; border-radius: 5px;">';
            }
            document.getElementById('activityModal').style.display = 'block';
        }

        function closeModal() {
            document.getElementById('activityModal').style.display = 'none';
        }

        function uploadImage(input) {
            if (input.files && input.files[0]) {
                const formData = new FormData();
                formData.append('file', input.files[0]);
                
                fetch('<%= request.getContextPath() %>/admin/upload', {
                    method: 'POST',
                    body: formData
                })
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        document.getElementById('imageUrl').value = data.url;
                        const preview = document.getElementById('imagePreview');
                        preview.innerHTML = '<img src="' + data.url + '" style="max-width: 200px; max-height: 200px; border-radius: 5px;">';
                    } else {
                        alert('上传失败: ' + data.message);
                    }
                })
                .catch(error => {
                    alert('上传失败: ' + error.message);
                });
            }
        }

        function saveActivity(e) {
            e.preventDefault();
            const formData = new URLSearchParams();
            formData.append('activityName', document.getElementById('activityName').value);
            formData.append('activityType', document.getElementById('activityType').value);
            formData.append('description', document.getElementById('description').value);
            formData.append('location', document.getElementById('location').value);
            formData.append('status', document.getElementById('status').value);
            formData.append('imageUrl', document.getElementById('imageUrl').value);
            
            // 处理日期时间
            const startDate = document.getElementById('startDate').value;
            if (startDate) {
                // 将datetime-local格式转换为yyyy-MM-dd格式
                formData.append('startDate', startDate.split('T')[0]);
            }
            const endDate = document.getElementById('endDate').value;
            if (endDate) {
                formData.append('endDate', endDate.split('T')[0]);
            }
            
            const activityId = document.getElementById('activityId').value;
            if (activityId) {
                formData.append('id', activityId);
            }
            const url = activityId ? '<%= request.getContextPath() %>/admin/activity/update' : '<%= request.getContextPath() %>/admin/activity/add';
            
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

        function deleteActivity(id) {
            if (confirm('确定要删除这个活动吗？')) {
                const formData = new URLSearchParams();
                formData.append('id', id);
                fetch('<%= request.getContextPath() %>/admin/activity/delete', {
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
            const modal = document.getElementById('activityModal');
            if (event.target == modal) {
                closeModal();
            }
        }
    </script>
</body>
</html>
