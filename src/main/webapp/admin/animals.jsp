<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.*, com.example.model.Animal, com.example.model.AnimalCategory" %>
<!DOCTYPE html>
<html lang="zh-CN">
<head>
    <meta charset="UTF-8">
    <title>动物管理</title>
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
                <li><a href="${pageContext.request.contextPath}/admin/animals" class="active"><i class="fas fa-paw"></i> 动物管理</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/activities"><i class="fas fa-calendar-alt"></i> 专题活动</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/announcements"><i class="fas fa-bullhorn"></i> 公告法制</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/fundraising"><i class="fas fa-hand-holding-heart"></i> 募捐活动</a></li>
                <li><a href="${pageContext.request.contextPath}/admin/comments"><i class="fas fa-comments"></i> 评论审批</a></li>
                <li><a href="${pageContext.request.contextPath}/app/logout"><i class="fas fa-sign-out-alt"></i> 退出登录</a></li>
            </ul>
        </div>
        <div class="main-content">
            <div class="header">
                <h1>动物管理</h1>
                <button class="btn btn-primary" onclick="showAddModal()"><i class="fas fa-plus"></i> 添加动物</button>
            </div>
            <div class="search-box">
                <form method="get" action="${pageContext.request.contextPath}/admin/animals" style="display: flex; width: 100%; gap: 10px;">
                    <input type="text" name="keyword" placeholder="搜索动物名称、学名或分类..." value="${keyword}">
                    <button type="submit" class="btn btn-secondary"><i class="fas fa-search"></i> 搜索</button>
                </form>
            </div>
            <div class="table-container">
                <table>
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>图片</th>
                            <th>动物名称</th>
                            <th>学名</th>
                            <th>分类</th>
                            <th>状态</th>
                            <th>操作</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% List<Animal> animals = (List<Animal>) request.getAttribute("animals");
                           if (animals != null) {
                               for (Animal animal : animals) {
                                   String imageUrl = animal.getImageUrl();
                                   if (imageUrl == null || imageUrl.isEmpty()) {
                                       imageUrl = request.getContextPath() + "/images/panda.jpg";
                                   } else if (!imageUrl.startsWith("http") && !imageUrl.startsWith("/")) {
                                       imageUrl = request.getContextPath() + "/" + imageUrl;
                                   } else if (!imageUrl.startsWith("http")) {
                                       imageUrl = request.getContextPath() + imageUrl;
                                   }
                        %>
                        <tr>
                            <td><%= animal.getId() %></td>
                            <td><img src="<%= imageUrl %>" alt="<%= animal.getAnimalName() %>" style="width: 80px; height: 80px; object-fit: cover; border-radius: 5px;"></td>
                            <td><%= animal.getAnimalName() %></td>
                            <td><%= animal.getScientificName() != null ? animal.getScientificName() : "" %></td>
                            <td><%= animal.getCategoryName() != null ? animal.getCategoryName() : "" %></td>
                            <td><%= animal.getStatus() != null ? animal.getStatus() : "" %></td>
                            <td>
                                <button class="btn btn-secondary" onclick="editAnimal(<%= animal.getId() %>)">编辑</button>
                                <button class="btn btn-danger" onclick="deleteAnimal(<%= animal.getId() %>)">删除</button>
                            </td>
                        </tr>
                        <% }
                           } %>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- 添加/编辑动物模态框 -->
    <div id="animalModal" class="modal">
        <div class="modal-content">
            <h2 id="modalTitle">添加动物</h2>
            <form id="animalForm" onsubmit="saveAnimal(event)">
                <input type="hidden" id="animalId" name="id">
                <div class="form-group">
                    <label>分类</label>
                    <select id="categoryId" name="categoryId" required>
                        <% List<AnimalCategory> categories = (List<AnimalCategory>) request.getAttribute("categories");
                           if (categories != null) {
                               for (AnimalCategory cat : categories) { %>
                        <option value="<%= cat.getId() %>"><%= cat.getCategoryName() %></option>
                        <% }
                           } %>
                    </select>
                </div>
                <div class="form-group">
                    <label>动物名称</label>
                    <input type="text" id="animalName" name="animalName" required>
                </div>
                <div class="form-group">
                    <label>学名</label>
                    <input type="text" id="scientificName" name="scientificName">
                </div>
                <div class="form-group">
                    <label>栖息地</label>
                    <input type="text" id="habitat" name="habitat">
                </div>
                <div class="form-group">
                    <label>描述</label>
                    <textarea id="description" name="description"></textarea>
                </div>
                <div class="form-group">
                    <label>状态</label>
                    <select id="status" name="status">
                        <option value="极危">极危</option>
                        <option value="濒危">濒危</option>
                        <option value="易危">易危</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>图片</label>
                    <input type="file" id="imageFile" accept="image/*" onchange="uploadImage(this, 'animal')">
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
        const animals = [
            <% if (animals != null) {
                for (int i = 0; i < animals.size(); i++) {
                    Animal a = animals.get(i);
                    if (i > 0) out.print(",");
            %>
            {id: <%= a.getId() %>, categoryId: <%= a.getCategoryId() %>, animalName: '<%= a.getAnimalName() %>',
             scientificName: '<%= a.getScientificName() != null ? a.getScientificName() : "" %>',
             habitat: '<%= a.getHabitat() != null ? a.getHabitat() : "" %>',
             description: '<%= a.getDescription() != null ? a.getDescription().replace("'", "\\'") : "" %>',
             status: '<%= a.getStatus() != null ? a.getStatus() : "" %>',
             imageUrl: '<%= a.getImageUrl() != null ? a.getImageUrl() : "" %>'}
            <% }
            } %>
        ];

        function editAnimal(id) {
            const animal = animals.find(a => a.id === id);
            if (!animal) return;
            document.getElementById('modalTitle').textContent = '编辑动物';
            document.getElementById('animalId').value = animal.id;
            document.getElementById('categoryId').value = animal.categoryId;
            document.getElementById('animalName').value = animal.animalName;
            document.getElementById('scientificName').value = animal.scientificName || '';
            document.getElementById('habitat').value = animal.habitat || '';
            document.getElementById('description').value = animal.description || '';
            document.getElementById('status').value = animal.status || '';
            document.getElementById('imageUrl').value = animal.imageUrl || '';
            // 显示现有图片预览
            if (animal.imageUrl) {
                const preview = document.getElementById('imagePreview');
                let imageUrl = animal.imageUrl;
                if (!imageUrl.startsWith('http') && !imageUrl.startsWith('/')) {
                    imageUrl = '<%= request.getContextPath() %>/' + imageUrl;
                } else if (!imageUrl.startsWith('http')) {
                    imageUrl = '<%= request.getContextPath() %>' + imageUrl;
                }
                preview.innerHTML = '<img src="' + imageUrl + '" style="max-width: 200px; max-height: 200px; border-radius: 5px;">';
            }
            document.getElementById('animalModal').style.display = 'block';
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
            document.getElementById('modalTitle').textContent = '添加动物';
            document.getElementById('animalForm').reset();
            document.getElementById('animalId').value = '';
            document.getElementById('imagePreview').innerHTML = '';
            document.getElementById('animalModal').style.display = 'block';
        }

        function closeModal() {
            document.getElementById('animalModal').style.display = 'none';
        }

        function saveAnimal(e) {
            e.preventDefault();
            const formData = new URLSearchParams();
            formData.append('categoryId', document.getElementById('categoryId').value);
            formData.append('animalName', document.getElementById('animalName').value);
            formData.append('scientificName', document.getElementById('scientificName').value);
            formData.append('habitat', document.getElementById('habitat').value);
            formData.append('description', document.getElementById('description').value);
            formData.append('status', document.getElementById('status').value);
            formData.append('imageUrl', document.getElementById('imageUrl').value);
            const animalId = document.getElementById('animalId').value;
            if (animalId) {
                formData.append('id', animalId);
            }
            const url = animalId ? '<%= request.getContextPath() %>/admin/animal/update' : '<%= request.getContextPath() %>/admin/animal/add';
            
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

        function deleteAnimal(id) {
            if (confirm('确定要删除这个动物吗？')) {
                const formData = new URLSearchParams();
                formData.append('id', id);
                fetch('<%= request.getContextPath() %>/admin/animal/delete', {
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
            const modal = document.getElementById('animalModal');
            if (event.target == modal) {
                closeModal();
            }
        }
    </script>
</body>
</html>

