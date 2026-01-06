<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.example.model.FundraisingActivity" %>
<%@ page import="java.text.SimpleDateFormat" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>募捐活动管理</title>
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
        .progress-bar { background: #e0e0e0; height: 20px; border-radius: 10px; overflow: hidden; }
        .progress-fill { background: #4CAF50; height: 100%; transition: width 0.3s; }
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
                <li><a href="${pageContext.request.contextPath}/admin/fundraising" class="active"><i class="fas fa-hand-holding-heart"></i> 募捐活动</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/comments"><i class="fas fa-comments"></i> 评论审批</a></li>
                <li><a href="${pageContext.request.contextPath}/app/logout"><i class="fas fa-sign-out-alt"></i> 退出登录</a></li>
            </ul>
        </div>
        <div class="main-content">
            <div class="header">
                <h1>募捐活动管理</h1>
                <button class="btn btn-primary" onclick="showAddModal()"><i class="fas fa-plus"></i> 添加活动</button>
            </div>
            <div class="search-box">
                <form method="get" action="${pageContext.request.contextPath}/admin/fundraising" style="display: flex; width: 100%; gap: 10px;">
                    <input type="text" name="keyword" placeholder="搜索活动名称..." value="${keyword}">
                    <button type="submit" class="btn btn-secondary"><i class="fas fa-search"></i> 搜索</button>
                </form>
            </div>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>图片</th>
                            <th>活动名称</th>
                            <th>目标金额</th>
                            <th>当前金额</th>
                            <th>进度</th>
                            <th>支持人数</th>
                            <th>状态</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<FundraisingActivity> activities = (List<FundraisingActivity>) request.getAttribute("activities");
                           SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
                           if (activities != null) {
                               for (FundraisingActivity activity : activities) {
                                   double progress = activity.getProgress();
                                   String imageUrl = activity.getImageUrl();
                                   if (imageUrl == null || imageUrl.isEmpty()) {
                                       imageUrl = request.getContextPath() + "/images/panda.jpg";
                                   } else if (!imageUrl.startsWith("http") && !imageUrl.startsWith("/")) {
                                       imageUrl = request.getContextPath() + "/" + imageUrl;
                                   } else if (!imageUrl.startsWith("http")) {
                                       imageUrl = request.getContextPath() + imageUrl;
                                   }
                        %>
                        <tr>
                            <td><%= activity.getId() %></td>
                            <td><img src="<%= imageUrl %>" alt="<%= activity.getActivityName() %>" style="width: 80px; height: 80px; object-fit: cover; border-radius: 5px;"></td>
                            <td><%= activity.getActivityName() %></td>
                            <td>¥<%= activity.getTargetAmount() != null ? String.format("%.2f", activity.getTargetAmount().doubleValue()) : "0.00" %></td>
                            <td>¥<%= activity.getCurrentAmount() != null ? String.format("%.2f", activity.getCurrentAmount().doubleValue()) : "0.00" %></td>
                            <td>
                                <div class="progress-bar">
                                    <div class="progress-fill" style="width: <%= progress %>%"></div>
                                </div>
                                <%= String.format("%.1f", progress) %>%
                            </td>
                            <td><%= activity.getSupportCount() %></td>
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
                                <button class="btn btn-secondary" onclick="viewSupport(<%= activity.getId() %>)">查看支持</button>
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
            <h2 id="modalTitle">添加募捐活动</h2>
            <form id="activityForm" onsubmit="saveActivity(event)">
                <input type="hidden" id="activityId" name="id">
                <div class="form-group">
                    <label>活动名称</label>
                    <input type="text" id="activityName" name="activityName" required>
                </div>
                <div class="form-group">
                    <label>描述</label>
                    <textarea id="description" name="description"></textarea>
                </div>
                <div class="form-group">
                    <label>目标金额</label>
                    <input type="number" id="targetAmount" name="targetAmount" step="0.01" required>
                </div>
                <div class="form-group">
                    <label>开始日期</label>
                    <input type="date" id="startDate" name="startDate">
                </div>
                <div class="form-group">
                    <label>结束日期</label>
                    <input type="date" id="endDate" name="endDate">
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
                    <input type="file" id="imageFile" accept="image/*" onchange="uploadImage(this, 'fundraising')">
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

    <!-- 查看支持Dialog -->
    <div id="supportModal" class="modal">
        <div class="modal-content" style="max-width: 900px;">
            <div style="display: flex; justify-content: space-between; align-items: center; margin-bottom: 25px; padding-bottom: 15px; border-bottom: 2px solid #eee;">
                <h2 style="margin: 0; color: #2E7D32;"><i class="fas fa-heart"></i> 支持记录</h2>
                <button onclick="closeSupportModal()" style="background: none; border: none; font-size: 28px; cursor: pointer; color: #999; padding: 0; width: 30px; height: 30px; display: flex; align-items: center; justify-content: center; border-radius: 50%; transition: all 0.3s;"
                        onmouseover="this.style.background='#f0f0f0'; this.style.color='#333';"
                        onmouseout="this.style.background='none'; this.style.color='#999';">&times;</button>
            </div>
            <div id="supportContent" style="max-height: 600px; overflow-y: auto;">
                <table style="width: 100%; border-collapse: collapse;">
                    <thead>
                        <tr style="background: linear-gradient(135deg, #2E7D32, #1B5E20); color: #000; font-weight: 600;">
                            <th style="padding: 15px; text-align: left; border-bottom: 2px solid rgba(255,255,255,0.3);">支持者</th>
                            <th style="padding: 15px; text-align: left; border-bottom: 2px solid rgba(255,255,255,0.3);">邮箱</th>
                            <th style="padding: 15px; text-align: right; border-bottom: 2px solid rgba(255,255,255,0.3);">金额</th>
                            <th style="padding: 15px; text-align: left; border-bottom: 2px solid rgba(255,255,255,0.3);">留言</th>
                            <th style="padding: 15px; text-align: left; border-bottom: 2px solid rgba(255,255,255,0.3);">时间</th>
                        </tr>
                    </thead>
                    <tbody id="supportTableBody">
                    </tbody>
                </table>
            </div>
            <div style="margin-top: 20px; padding-top: 15px; border-top: 1px solid #eee; text-align: right;">
                <button onclick="closeSupportModal()" class="btn btn-secondary">关闭</button>
            </div>
        </div>
    </div>

    <script>
        const activities = [
            <% if (activities != null) {
                for (int i = 0; i < activities.size(); i++) {
                    FundraisingActivity a = activities.get(i);
                    if (i > 0) out.print(",");
                    SimpleDateFormat dateFormat = new SimpleDateFormat("yyyy-MM-dd");
            %>
            {id: <%= a.getId() %>, activityName: '<%= a.getActivityName() %>',
             description: '<%= a.getDescription() != null ? a.getDescription().replace("'", "\\'") : "" %>',
             targetAmount: <%= a.getTargetAmount() %>, status: '<%= a.getStatus() %>',
             imageUrl: '<%= a.getImageUrl() != null ? a.getImageUrl() : "" %>',
             startDate: '<%= a.getStartDate() != null ? dateFormat.format(a.getStartDate()) : "" %>',
             endDate: '<%= a.getEndDate() != null ? dateFormat.format(a.getEndDate()) : "" %>'}
            <% }
            } %>
        ];

        function showAddModal() {
            document.getElementById('modalTitle').textContent = '添加募捐活动';
            document.getElementById('activityForm').reset();
            document.getElementById('activityId').value = '';
            document.getElementById('activityModal').style.display = 'block';
        }

        function editActivity(id) {
            const activity = activities.find(a => a.id === id);
            if (!activity) return;
            document.getElementById('modalTitle').textContent = '编辑募捐活动';
            document.getElementById('activityId').value = activity.id;
            document.getElementById('activityName').value = activity.activityName;
            document.getElementById('description').value = activity.description || '';
            document.getElementById('targetAmount').value = activity.targetAmount;
            document.getElementById('status').value = activity.status || 'active';
            document.getElementById('imageUrl').value = activity.imageUrl || '';
            document.getElementById('startDate').value = activity.startDate || '';
            document.getElementById('endDate').value = activity.endDate || '';
            // 显示现有图片预览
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

        function viewSupport(id) {
            document.getElementById('supportModal').style.display = 'block';
            const tbody = document.getElementById('supportTableBody');
            tbody.innerHTML = '<tr><td colspan="5" style="text-align: center; padding: 40px;"><i class="fas fa-spinner fa-spin" style="font-size: 24px; color: #4CAF50;"></i><br><span style="margin-top: 10px; display: inline-block; color: #666;">加载中...</span></td></tr>';

            fetch('<%= request.getContextPath() %>/admin/fundraising/support?activityId=' + id)
                .then(response => response.json())
                .then(data => {
                    if (data.success) {
                        tbody.innerHTML = '';
                        if (data.data && data.data.length > 0) {
                            data.data.forEach((support, index) => {
                                const row = document.createElement('tr');
                                row.style.backgroundColor = index % 2 === 0 ? '#ffffff' : '#f5f5f5';
                                row.style.transition = 'background-color 0.2s';
                                row.style.borderBottom = '1px solid #e0e0e0';
                                row.onmouseover = function() { this.style.backgroundColor = '#e8f5e9'; };
                                row.onmouseout = function() { this.style.backgroundColor = index % 2 === 0 ? '#ffffff' : '#f5f5f5'; };

                                const createTime = support.createTime ? new Date(support.createTime).toLocaleString('zh-CN') : '';
                                const supporterName = support.supporterName || '匿名';
                                const supporterEmail = support.supporterEmail || '-';
                                const amount = parseFloat(support.amount || 0).toFixed(2);
                                const message = support.message || '-';
                                row.innerHTML =
                                    '<td style="padding: 15px; font-weight: 600; color: #333;">' + supporterName + '</td>' +
                                    '<td style="padding: 15px; color: #555; font-size: 14px;">' + supporterEmail + '</td>' +
                                    '<td style="padding: 15px; text-align: right; color: #d32f2f; font-weight: bold; font-size: 16px;">¥' + amount + '</td>' +
                                    '<td style="padding: 15px; color: #424242; max-width: 200px; word-wrap: break-word; line-height: 1.5;">' + message + '</td>' +
                                    '<td style="padding: 15px; color: #757575; font-size: 13px;">' + createTime + '</td>';
                                tbody.appendChild(row);
                            });
                        } else {
                            tbody.innerHTML = '<tr><td colspan="5" style="text-align: center; padding: 40px; color: #999;"><i class="fas fa-inbox" style="font-size: 48px; display: block; margin-bottom: 10px; opacity: 0.3;"></i>暂无支持记录</td></tr>';
                        }
                    } else {
                        tbody.innerHTML = '<tr><td colspan="5" style="text-align: center; padding: 20px; color: red;">加载失败</td></tr>';
                    }
                })
                .catch(error => {
                    tbody.innerHTML = '<tr><td colspan="5" style="text-align: center; padding: 20px; color: red;">加载失败: ' + error.message + '</td></tr>';
                });
        }

        function closeSupportModal() {
            document.getElementById('supportModal').style.display = 'none';
        }

        function uploadImage(input, type) {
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

        function showAddModal() {
            document.getElementById('modalTitle').textContent = '添加募捐活动';
            document.getElementById('activityForm').reset();
            document.getElementById('activityId').value = '';
            document.getElementById('imagePreview').innerHTML = '';
            document.getElementById('activityModal').style.display = 'block';
        }

        function editActivity(id) {
            const activity = activities.find(a => a.id === id);
            if (!activity) return;
            document.getElementById('modalTitle').textContent = '编辑募捐活动';
            document.getElementById('activityId').value = activity.id;
            document.getElementById('activityName').value = activity.activityName;
            document.getElementById('description').value = activity.description || '';
            document.getElementById('targetAmount').value = activity.targetAmount;
            document.getElementById('status').value = activity.status || 'active';
            document.getElementById('imageUrl').value = activity.imageUrl || '';
            document.getElementById('startDate').value = activity.startDate || '';
            document.getElementById('endDate').value = activity.endDate || '';
            // 显示现有图片预览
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

        function saveActivity(e) {
            e.preventDefault();
            const formData = new URLSearchParams();
            formData.append('activityName', document.getElementById('activityName').value);
            formData.append('description', document.getElementById('description').value);
            formData.append('targetAmount', document.getElementById('targetAmount').value);
            formData.append('status', document.getElementById('status').value);
            formData.append('imageUrl', document.getElementById('imageUrl').value);
            formData.append('startDate', document.getElementById('startDate').value);
            formData.append('endDate', document.getElementById('endDate').value);
            const activityId = document.getElementById('activityId').value;
            if (activityId) {
                formData.append('id', activityId);
            }
            const url = activityId ? '<%= request.getContextPath() %>/admin/fundraising/update' : '<%= request.getContextPath() %>/admin/fundraising/add';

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
                fetch('<%= request.getContextPath() %>/admin/fundraising/delete', {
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
            const activityModal = document.getElementById('activityModal');
            const supportModal = document.getElementById('supportModal');
            if (event.target == activityModal) {
                closeModal();
            }
            if (event.target == supportModal) {
                closeSupportModal();
            }
        }
    </script>
</body>
</html>

