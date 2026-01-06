package com.example.controller;

import com.example.dao.*;
import com.example.model.*;
import com.example.util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.io.PrintWriter;
import java.math.BigDecimal;
import java.sql.SQLException;
import java.text.ParseException;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;

/**
 * 管理员控制器 - 统一处理所有管理功能
 */
@WebServlet(urlPatterns = {"/admin/dashboard", "/admin/users", "/admin/animals",
                            "/admin/activities", "/admin/announcements", "/admin/fundraising", "/admin/comments",
                            "/admin/user/*", "/admin/animal/*", "/admin/fundraising/*",
                            "/admin/activity/*", "/admin/announcement/*", "/admin/comment/*"})
public class AdminController extends HttpServlet {

    private UserDAO userDAO = new UserDAO();
    private AnimalDAO animalDAO = new AnimalDAO();
    private AnimalCategoryDAO categoryDAO = new AnimalCategoryDAO();
    private FundraisingActivityDAO fundraisingDAO = new FundraisingActivityDAO();
    private SpecialActivityDAO specialActivityDAO = new SpecialActivityDAO();
    private AnnouncementDAO announcementDAO = new AnnouncementDAO();
    private FundraisingSupportDAO supportDAO = new FundraisingSupportDAO();
    private com.example.dao.CommentDAO commentDAO = new com.example.dao.CommentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查管理员权限
        if (!checkAdmin(request, response)) {
            return;
        }

        String uri = request.getRequestURI();
        String contextPath = request.getContextPath();
        String path = uri.substring(contextPath.length()); // 移除context path

        // 处理路径
        if (path.equals("/admin") || path.equals("/admin/") || path.equals("/admin/dashboard")) {
            try {
                showDashboard(request, response);
            } catch (SQLException e) {
                throw new RuntimeException(e);
            }
            return;
        }

        try {
            if (path.equals("/admin/users")) {
                showUsers(request, response);
            } else if (path.equals("/admin/animals")) {
                showAnimals(request, response);
            } else if (path.equals("/admin/activities")) {
                showActivities(request, response);
            } else if (path.equals("/admin/announcements")) {
                showAnnouncements(request, response);
            } else if (path.equals("/admin/fundraising")) {
                showFundraising(request, response);
            } else if (path.equals("/admin/comments")) {
                showComments(request, response);
            } else if (path.equals("/admin/fundraising/support")) {
                // 查看支持记录
                response.setContentType("application/json;charset=UTF-8");
                PrintWriter out = response.getWriter();
                getFundraisingSupport(request, out);
            } else {
                response.sendError(HttpServletResponse.SC_NOT_FOUND);
            }
        } catch (Exception e) {
            e.printStackTrace();
            response.sendError(HttpServletResponse.SC_INTERNAL_SERVER_ERROR);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // 检查管理员权限
        if (!checkAdmin(request, response)) {
            return;
        }

        request.setCharacterEncoding("UTF-8");
        response.setContentType("application/json;charset=UTF-8");

        String uri = request.getRequestURI();
        String contextPath = request.getContextPath();
        String path = uri.substring(contextPath.length()); // 移除context path

        PrintWriter out = response.getWriter();

        try {
            if (path.startsWith("/admin/user/add")) {
                addUser(request, out);
            } else if (path.startsWith("/admin/user/update")) {
                updateUser(request, out);
            } else if (path.startsWith("/admin/user/delete")) {
                deleteUser(request, out);
            } else if (path.startsWith("/admin/animal/add")) {
                addAnimal(request, out);
            } else if (path.startsWith("/admin/animal/update")) {
                updateAnimal(request, out);
            } else if (path.startsWith("/admin/animal/delete")) {
                deleteAnimal(request, out);
            } else if (path.startsWith("/admin/fundraising/add")) {
                addFundraising(request, out);
            } else if (path.startsWith("/admin/fundraising/update")) {
                updateFundraising(request, out);
            } else if (path.startsWith("/admin/fundraising/delete")) {
                deleteFundraising(request, out);
            } else if (path.startsWith("/admin/fundraising/support")) {
                getFundraisingSupport(request, out);
            } else if (path.startsWith("/admin/activity/add")) {
                addSpecialActivity(request, out);
            } else if (path.startsWith("/admin/activity/update")) {
                updateSpecialActivity(request, out);
            } else if (path.startsWith("/admin/activity/delete")) {
                deleteSpecialActivity(request, out);
            } else if (path.startsWith("/admin/announcement/add")) {
                addAnnouncement(request, out);
            } else if (path.startsWith("/admin/announcement/update")) {
                updateAnnouncement(request, out);
            } else if (path.startsWith("/admin/announcement/delete")) {
                deleteAnnouncement(request, out);
            } else if (path.startsWith("/admin/comment/update-status")) {
                updateCommentStatus(request, out);
            } else if (path.startsWith("/admin/comment/delete")) {
                deleteComment(request, out);
            } else {
                sendJsonResponse(response, false, "无效的操作");
            }
        } catch (Exception e) {
            e.printStackTrace();
            sendJsonResponse(response, false, "操作失败: " + e.getMessage());
        }
    }

    private boolean checkAdmin(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String role = (String) request.getSession().getAttribute("userRole");
        if (role == null || !"admin".equals(role)) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return false;
        }
        return true;
    }

    private void showDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {
        // 获取统计数据
        request.setAttribute("userCount", userDAO.findAll(null).size());
        request.setAttribute("animalCount", animalDAO.findAll(null).size());
        request.setAttribute("fundraisingCount", fundraisingDAO.findAll(null).size());
        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }

    private void showUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {
        String keyword = request.getParameter("keyword");
        List<User> users = userDAO.findAll(keyword);
        request.setAttribute("users", users);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("/admin/users.jsp").forward(request, response);
    }

    private void showAnimals(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {
        String keyword = request.getParameter("keyword");
        List<Animal> animals = animalDAO.findAll(keyword);
        List<AnimalCategory> categories = categoryDAO.findAll();
        request.setAttribute("animals", animals);
        request.setAttribute("categories", categories);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("/admin/animals.jsp").forward(request, response);
    }

    private void showActivities(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {
        String keyword = request.getParameter("keyword");
        List<SpecialActivity> activities = specialActivityDAO.findAll(keyword);
        request.setAttribute("activities", activities);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("/admin/activities.jsp").forward(request, response);
    }

    private void showAnnouncements(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {
        String keyword = request.getParameter("keyword");
        String type = request.getParameter("type");
        List<Announcement> announcements = announcementDAO.findAll(keyword, type);
        request.setAttribute("announcements", announcements);
        request.setAttribute("keyword", keyword);
        request.setAttribute("type", type);
        request.getRequestDispatcher("/admin/announcements.jsp").forward(request, response);
    }

    private void showFundraising(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {
        String keyword = request.getParameter("keyword");
        List<FundraisingActivity> activities = fundraisingDAO.findAll(keyword);
        request.setAttribute("activities", activities);
        request.setAttribute("keyword", keyword);
        request.getRequestDispatcher("/admin/fundraising.jsp").forward(request, response);
    }

    private void showComments(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException, SQLException {
        String status = request.getParameter("status");
        List<com.example.model.Comment> comments = commentDAO.findAll(status);
        request.setAttribute("comments", comments);
        request.setAttribute("status", status);
        request.getRequestDispatcher("/admin/comments.jsp").forward(request, response);
    }

    // 用户管理操作
    private void addUser(HttpServletRequest request, PrintWriter out) throws SQLException {
        User user = new User();
        String username = request.getParameter("username");
        if (username == null || username.trim().isEmpty()) {
            sendJsonResponse(out, false, "用户名不能为空");
            return;
        }
        user.setUsername(username);
        
        String password = request.getParameter("password");
        if (password == null || password.trim().isEmpty()) {
            sendJsonResponse(out, false, "密码不能为空");
            return;
        }
        user.setPassword(password);
        user.setRole(request.getParameter("role") != null ? request.getParameter("role") : "user");

        if (userDAO.insert(user)) {
            sendJsonResponse(out, true, "添加成功");
        } else {
            sendJsonResponse(out, false, "添加失败");
        }
    }

    private void updateUser(HttpServletRequest request, PrintWriter out) throws SQLException {
        User user = new User();
        user.setId(Integer.parseInt(request.getParameter("id")));
        user.setUsername(request.getParameter("username"));
        user.setPassword(request.getParameter("password"));
        user.setRole(request.getParameter("role"));

        if (userDAO.update(user)) {
            sendJsonResponse(out, true, "更新成功");
        } else {
            sendJsonResponse(out, false, "更新失败");
        }
    }

    private void deleteUser(HttpServletRequest request, PrintWriter out) throws SQLException {
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "ID不能为空");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            if (userDAO.delete(id)) {
                sendJsonResponse(out, true, "删除成功");
            } else {
                sendJsonResponse(out, false, "删除失败");
            }
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "ID格式错误");
        }
    }

    // 动物管理操作
    private void addAnimal(HttpServletRequest request, PrintWriter out) throws SQLException {
        Animal animal = new Animal();
        String categoryIdStr = request.getParameter("categoryId");
        if (categoryIdStr == null || categoryIdStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "分类不能为空");
            return;
        }
        try {
            animal.setCategoryId(Integer.parseInt(categoryIdStr));
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "分类ID格式错误");
            return;
        }
        
        animal.setAnimalName(request.getParameter("animalName"));
        animal.setScientificName(request.getParameter("scientificName"));
        animal.setHabitat(request.getParameter("habitat"));
        animal.setDescription(request.getParameter("description"));
        animal.setStatus(request.getParameter("status"));
        animal.setImageUrl(request.getParameter("imageUrl"));

        if (animalDAO.insert(animal)) {
            sendJsonResponse(out, true, "添加成功");
        } else {
            sendJsonResponse(out, false, "添加失败");
        }
    }

    private void updateAnimal(HttpServletRequest request, PrintWriter out) throws SQLException {
        Animal animal = new Animal();
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "ID不能为空");
            return;
        }
        try {
            animal.setId(Integer.parseInt(idStr));
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "ID格式错误");
            return;
        }
        
        String categoryIdStr = request.getParameter("categoryId");
        if (categoryIdStr == null || categoryIdStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "分类不能为空");
            return;
        }
        try {
            animal.setCategoryId(Integer.parseInt(categoryIdStr));
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "分类ID格式错误");
            return;
        }
        
        animal.setAnimalName(request.getParameter("animalName"));
        animal.setScientificName(request.getParameter("scientificName"));
        animal.setHabitat(request.getParameter("habitat"));
        animal.setDescription(request.getParameter("description"));
        animal.setStatus(request.getParameter("status"));
        animal.setImageUrl(request.getParameter("imageUrl"));

        if (animalDAO.update(animal)) {
            sendJsonResponse(out, true, "更新成功");
        } else {
            sendJsonResponse(out, false, "更新失败");
        }
    }

    private void deleteAnimal(HttpServletRequest request, PrintWriter out) throws SQLException {
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "ID不能为空");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            if (animalDAO.delete(id)) {
                sendJsonResponse(out, true, "删除成功");
            } else {
                sendJsonResponse(out, false, "删除失败");
            }
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "ID格式错误");
        }
    }

    // 募捐活动管理操作
    private void addFundraising(HttpServletRequest request, PrintWriter out)
            throws SQLException, ParseException {
        FundraisingActivity activity = new FundraisingActivity();
        activity.setActivityName(request.getParameter("activityName"));
        activity.setDescription(request.getParameter("description"));
        
        String targetAmountStr = request.getParameter("targetAmount");
        if (targetAmountStr == null || targetAmountStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "目标金额不能为空");
            return;
        }
        try {
            activity.setTargetAmount(new BigDecimal(targetAmountStr));
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "目标金额格式错误");
            return;
        }
        
        activity.setStatus(request.getParameter("status"));
        activity.setImageUrl(request.getParameter("imageUrl"));

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String startDateStr = request.getParameter("startDate");
        if (startDateStr != null && !startDateStr.trim().isEmpty()) {
            try {
                activity.setStartDate(sdf.parse(startDateStr));
            } catch (ParseException e) {
                // 日期解析失败，设置为null
            }
        }
        String endDateStr = request.getParameter("endDate");
        if (endDateStr != null && !endDateStr.trim().isEmpty()) {
            try {
                activity.setEndDate(sdf.parse(endDateStr));
            } catch (ParseException e) {
                // 日期解析失败，设置为null
            }
        }

        if (fundraisingDAO.insert(activity)) {
            sendJsonResponse(out, true, "添加成功");
        } else {
            sendJsonResponse(out, false, "添加失败");
        }
    }

    private void updateFundraising(HttpServletRequest request, PrintWriter out)
            throws SQLException, ParseException {
        FundraisingActivity activity = new FundraisingActivity();
        activity.setId(Integer.parseInt(request.getParameter("id")));
        activity.setActivityName(request.getParameter("activityName"));
        activity.setDescription(request.getParameter("description"));
        
        String targetAmountStr = request.getParameter("targetAmount");
        if (targetAmountStr == null || targetAmountStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "目标金额不能为空");
            return;
        }
        try {
            activity.setTargetAmount(new BigDecimal(targetAmountStr));
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "目标金额格式错误");
            return;
        }
        
        activity.setStatus(request.getParameter("status"));
        activity.setImageUrl(request.getParameter("imageUrl"));

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String startDateStr = request.getParameter("startDate");
        if (startDateStr != null && !startDateStr.trim().isEmpty()) {
            try {
                activity.setStartDate(sdf.parse(startDateStr));
            } catch (ParseException e) {
                // 日期解析失败，设置为null
            }
        }
        String endDateStr = request.getParameter("endDate");
        if (endDateStr != null && !endDateStr.trim().isEmpty()) {
            try {
                activity.setEndDate(sdf.parse(endDateStr));
            } catch (ParseException e) {
                // 日期解析失败，设置为null
            }
        }

        if (fundraisingDAO.update(activity)) {
            sendJsonResponse(out, true, "更新成功");
        } else {
            sendJsonResponse(out, false, "更新失败");
        }
    }

    private void deleteFundraising(HttpServletRequest request, PrintWriter out) throws SQLException {
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "ID不能为空");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            if (fundraisingDAO.delete(id)) {
                sendJsonResponse(out, true, "删除成功");
            } else {
                sendJsonResponse(out, false, "删除失败");
            }
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "ID格式错误");
        }
    }

    private void getFundraisingSupport(HttpServletRequest request, PrintWriter out)
            throws SQLException, IOException {
        int activityId = Integer.parseInt(request.getParameter("activityId"));
        List<FundraisingSupport> supports = supportDAO.findByActivityId(activityId);
        out.print("{\"success\":true,\"data\":[");
        for (int i = 0; i < supports.size(); i++) {
            FundraisingSupport s = supports.get(i);
            if (i > 0) out.print(",");
            String message = s.getMessage() != null ? s.getMessage().replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n").replace("\r", "\\r") : "";
            String supporterName = s.getSupporterName() != null ? s.getSupporterName().replace("\"", "\\\"") : "";
            String supporterEmail = s.getSupporterEmail() != null ? s.getSupporterEmail().replace("\"", "\\\"") : "";
            SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss");
            String createTime = s.getCreateTime() != null ? sdf.format(s.getCreateTime()) : "";
            out.print("{\"id\":" + s.getId() +
                     ",\"supporterName\":\"" + supporterName + "\"" +
                     ",\"supporterEmail\":\"" + supporterEmail + "\"" +
                     ",\"amount\":" + s.getAmount() +
                     ",\"message\":\"" + message + "\"" +
                     ",\"createTime\":\"" + createTime + "\"}");
        }
        out.print("]}");
        out.flush();
    }

    // 专题活动管理操作
    private void addSpecialActivity(HttpServletRequest request, PrintWriter out)
            throws SQLException, ParseException {
        SpecialActivity activity = new SpecialActivity();
        String activityName = request.getParameter("activityName");
        if (activityName == null || activityName.trim().isEmpty()) {
            sendJsonResponse(out, false, "活动名称不能为空");
            return;
        }
        activity.setActivityName(activityName);
        activity.setActivityType(request.getParameter("activityType"));
        activity.setDescription(request.getParameter("description"));
        activity.setLocation(request.getParameter("location"));
        activity.setStatus(request.getParameter("status") != null ? request.getParameter("status") : "active");
        activity.setImageUrl(request.getParameter("imageUrl"));

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String startDateStr = request.getParameter("startDate");
        if (startDateStr != null && !startDateStr.trim().isEmpty()) {
            try {
                activity.setStartDate(sdf.parse(startDateStr));
            } catch (ParseException e) {
                // 日期解析失败，设置为null
            }
        }
        String endDateStr = request.getParameter("endDate");
        if (endDateStr != null && !endDateStr.trim().isEmpty()) {
            try {
                activity.setEndDate(sdf.parse(endDateStr));
            } catch (ParseException e) {
                // 日期解析失败，设置为null
            }
        }

        if (specialActivityDAO.insert(activity)) {
            sendJsonResponse(out, true, "添加成功");
        } else {
            sendJsonResponse(out, false, "添加失败");
        }
    }

    private void updateSpecialActivity(HttpServletRequest request, PrintWriter out)
            throws SQLException, ParseException {
        SpecialActivity activity = new SpecialActivity();
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "ID不能为空");
            return;
        }
        try {
            activity.setId(Integer.parseInt(idStr));
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "ID格式错误");
            return;
        }
        
        String activityName = request.getParameter("activityName");
        if (activityName == null || activityName.trim().isEmpty()) {
            sendJsonResponse(out, false, "活动名称不能为空");
            return;
        }
        activity.setActivityName(activityName);
        activity.setActivityType(request.getParameter("activityType"));
        activity.setDescription(request.getParameter("description"));
        activity.setLocation(request.getParameter("location"));
        activity.setStatus(request.getParameter("status") != null ? request.getParameter("status") : "active");
        activity.setImageUrl(request.getParameter("imageUrl"));

        SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd");
        String startDateStr = request.getParameter("startDate");
        if (startDateStr != null && !startDateStr.trim().isEmpty()) {
            try {
                activity.setStartDate(sdf.parse(startDateStr));
            } catch (ParseException e) {
                // 日期解析失败，设置为null
            }
        }
        String endDateStr = request.getParameter("endDate");
        if (endDateStr != null && !endDateStr.trim().isEmpty()) {
            try {
                activity.setEndDate(sdf.parse(endDateStr));
            } catch (ParseException e) {
                // 日期解析失败，设置为null
            }
        }

        if (specialActivityDAO.update(activity)) {
            sendJsonResponse(out, true, "更新成功");
        } else {
            sendJsonResponse(out, false, "更新失败");
        }
    }

    private void deleteSpecialActivity(HttpServletRequest request, PrintWriter out) throws SQLException {
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "ID不能为空");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            if (specialActivityDAO.delete(id)) {
                sendJsonResponse(out, true, "删除成功");
            } else {
                sendJsonResponse(out, false, "删除失败");
            }
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "ID格式错误");
        }
    }

    // 公告与法制管理操作
    private void addAnnouncement(HttpServletRequest request, PrintWriter out) throws SQLException {
        Announcement announcement = new Announcement();
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String type = request.getParameter("type");
        String status = request.getParameter("status");
        
        if (title == null || title.trim().isEmpty()) {
            sendJsonResponse(out, false, "标题不能为空");
            return;
        }
        
        announcement.setTitle(title);
        announcement.setContent(content != null ? content : "");
        announcement.setType(type != null ? type : "announcement");
        announcement.setAuthor((String) request.getSession().getAttribute("user"));
        announcement.setStatus(status != null ? status : "published");

        if (announcementDAO.insert(announcement)) {
            sendJsonResponse(out, true, "添加成功");
        } else {
            sendJsonResponse(out, false, "添加失败");
        }
    }

    private void updateAnnouncement(HttpServletRequest request, PrintWriter out) throws SQLException {
        Announcement announcement = new Announcement();
        announcement.setId(Integer.parseInt(request.getParameter("id")));
        String title = request.getParameter("title");
        String content = request.getParameter("content");
        String type = request.getParameter("type");
        String status = request.getParameter("status");
        
        if (title == null || title.trim().isEmpty()) {
            sendJsonResponse(out, false, "标题不能为空");
            return;
        }
        
        announcement.setTitle(title);
        announcement.setContent(content != null ? content : "");
        announcement.setType(type != null ? type : "announcement");
        announcement.setAuthor((String) request.getSession().getAttribute("user"));
        announcement.setStatus(status != null ? status : "published");

        if (announcementDAO.update(announcement)) {
            sendJsonResponse(out, true, "更新成功");
        } else {
            sendJsonResponse(out, false, "更新失败");
        }
    }

    private void deleteAnnouncement(HttpServletRequest request, PrintWriter out) throws SQLException {
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "ID不能为空");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            if (announcementDAO.delete(id)) {
                sendJsonResponse(out, true, "删除成功");
            } else {
                sendJsonResponse(out, false, "删除失败");
            }
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "ID格式错误");
        }
    }

    private void sendJsonResponse(HttpServletResponse response, boolean success, String message)
            throws IOException {
        PrintWriter out = response.getWriter();
        sendJsonResponse(out, success, message);
    }

    private void updateCommentStatus(HttpServletRequest request, PrintWriter out) throws SQLException {
        String idStr = request.getParameter("id");
        String status = request.getParameter("status");
        if (idStr == null || idStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "ID不能为空");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            if (commentDAO.updateStatus(id, status)) {
                sendJsonResponse(out, true, "操作成功");
            } else {
                sendJsonResponse(out, false, "操作失败");
            }
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "ID格式错误");
        }
    }

    private void deleteComment(HttpServletRequest request, PrintWriter out) throws SQLException {
        String idStr = request.getParameter("id");
        if (idStr == null || idStr.trim().isEmpty()) {
            sendJsonResponse(out, false, "ID不能为空");
            return;
        }
        try {
            int id = Integer.parseInt(idStr);
            if (commentDAO.delete(id)) {
                sendJsonResponse(out, true, "删除成功");
            } else {
                sendJsonResponse(out, false, "删除失败");
            }
        } catch (NumberFormatException e) {
            sendJsonResponse(out, false, "ID格式错误");
        }
    }

    private void sendJsonResponse(PrintWriter out, boolean success, String message) {
        out.print("{\"success\":" + success + ",\"message\":\"" + message + "\"}");
        out.flush();
    }
}

