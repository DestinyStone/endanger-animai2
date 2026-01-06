package com.example.util;

import com.google.gson.Gson;
import com.google.gson.JsonArray;
import com.google.gson.JsonObject;
import okhttp3.*;

import java.io.IOException;
import java.util.concurrent.TimeUnit;

/**
 * AI工具类
 * 负责与LLM API进行交互，包括请求构建、发送和响应解析
 */
public class AiUtil {

    private static final String API_URL = "https://api.longcat.chat/openai/v1/chat/completions";
    private static final String apiKey = "ak_1Kh8jA3OR92y8ng5ii4hc4WF83D2d";
    private static final String model = "LongCat-Flash-Chat";

    // 配置超时时间（秒）
    private static final int CONNECT_TIMEOUT = 30;
    private static final int READ_TIMEOUT = 60;
    private static final int WRITE_TIMEOUT = 30;

    // 创建带超时配置的OkHttpClient
    private static final OkHttpClient client = new OkHttpClient.Builder()
            .connectTimeout(CONNECT_TIMEOUT, TimeUnit.SECONDS)
            .readTimeout(READ_TIMEOUT, TimeUnit.SECONDS)
            .writeTimeout(WRITE_TIMEOUT, TimeUnit.SECONDS)
            .build();

    /**
     * 发送提示词到AI接口并获取响应
     * @param prompt 提示词内容
     * @return AI返回的文本内容，如果出错则返回错误提示信息
     */
    public static String send(String prompt) {
        // 参数验证
        if (prompt == null || prompt.trim().isEmpty()) {
            return "提示词不能为空";
        }

        try {
            // 构建请求体
            JsonObject requestBody = buildRequestBody(prompt);

            // 构建HTTP请求
            Request request = new Request.Builder()
                    .url(API_URL)
                    .header("Authorization", "Bearer " + apiKey)
                    .header("Content-Type", "application/json")
                    .post(RequestBody.create(
                            requestBody.toString(),
                            MediaType.parse("application/json")
                    ))
                    .build();

            // 发送请求并处理响应
            try (Response response = client.newCall(request).execute()) {
                // 检查HTTP响应状态
                if (!response.isSuccessful()) {
                    String errorBody = response.body() != null ? response.body().string() : "无错误详情";
                    String errorMsg = String.format("API调用失败，状态码：%d，错误信息：%s",
                            response.code(), errorBody);
                    System.err.println(errorMsg);
                    return "AI服务暂时不可用，请稍后重试";
                }

                // 解析响应体
                if (response.body() == null) {
                    return "未收到有效响应";
                }

                String responseBody = response.body().string();
                return parseResponse(responseBody);
            }

        } catch (java.net.SocketTimeoutException e) {
            System.err.println("请求超时：" + e.getMessage());
            return "请求超时，请检查网络连接后重试";
        } catch (java.net.UnknownHostException e) {
            System.err.println("无法连接到服务器：" + e.getMessage());
            return "网络连接失败，请检查网络设置";
        } catch (java.net.ConnectException e) {
            System.err.println("连接被拒绝：" + e.getMessage());
            return "无法连接到AI服务，请稍后重试";
        } catch (IOException e) {
            System.err.println("IO异常：" + e.getMessage());
            e.printStackTrace();
            return "网络请求失败，请稍后重试";
        } catch (Exception e) {
            System.err.println("未知异常：" + e.getMessage());
            e.printStackTrace();
            return "系统错误，无法获取AI响应";
        }
    }

    /**
     * 构建请求体
     * @param prompt 提示词
     * @return JSON格式的请求体
     */
    private static JsonObject buildRequestBody(String prompt) {
        JsonObject requestBody = new JsonObject();
        requestBody.addProperty("model", model);

        JsonArray messages = new JsonArray();
        JsonObject message = new JsonObject();
        message.addProperty("role", "user");

        JsonArray content = new JsonArray();

        // 添加文本内容
        JsonObject textContent = new JsonObject();
        textContent.addProperty("type", "text");
        textContent.addProperty("text", prompt);
        content.add(textContent);

        message.add("content", content);
        messages.add(message);

        requestBody.add("messages", messages);

        return requestBody;
    }

    /**
     * 解析AI响应JSON
     * @param responseBody 响应体JSON字符串
     * @return 解析出的文本内容
     */
    private static String parseResponse(String responseBody) {
        if (responseBody == null || responseBody.trim().isEmpty()) {
            return "未收到有效响应";
        }

        try {
            Gson gson = new Gson();
            JsonObject jsonResponse = gson.fromJson(responseBody, JsonObject.class);

            // 检查是否有错误
            if (jsonResponse.has("error")) {
                JsonObject error = jsonResponse.getAsJsonObject("error");
                String errorMsg = error.has("message") ? error.get("message").getAsString() : "未知错误";
                System.err.println("API返回错误：" + errorMsg);
                return "AI服务返回错误：" + errorMsg;
            }

            // 解析choices数组
            if (!jsonResponse.has("choices")) {
                return "响应格式异常：缺少choices字段";
            }

            JsonArray choices = jsonResponse.getAsJsonArray("choices");
            if (choices == null || choices.size() == 0) {
                return "未收到有效响应";
            }

            JsonObject firstChoice = choices.get(0).getAsJsonObject();
            if (!firstChoice.has("message")) {
                return "响应格式异常：缺少message字段";
            }

            JsonObject message = firstChoice.getAsJsonObject("message");
            if (!message.has("content")) {
                return "响应格式异常：缺少content字段";
            }

            String content = message.get("content").getAsString();
            return content != null ? content.trim() : "未收到有效响应";

        } catch (com.google.gson.JsonSyntaxException e) {
            System.err.println("JSON解析失败：" + e.getMessage());
            return "响应解析失败，请稍后重试";
        } catch (Exception e) {
            System.err.println("解析响应时发生异常：" + e.getMessage());
            e.printStackTrace();
            return "响应处理失败，请稍后重试";
        }
    }
}
