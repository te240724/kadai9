<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, java.util.Arrays" %>
<%!
  private String esc(String s) {
    if (s == null) return "";
    return s.replace("&", "&amp;").replace("<", "&lt;").replace(">", "&gt;").replace("\"", "&quot;");
  }
%>
<%
  String title = (String) request.getAttribute("title");
  String author = (String) request.getAttribute("author");
  String publisher = (String) request.getAttribute("publisher");
  String price = (String) request.getAttribute("price");
  String[] genres = (String[]) request.getAttribute("genres");
  List<String> genreList = (genres != null) ? Arrays.asList(genres) : Arrays.asList();
  String stock = (String) request.getAttribute("stock");
  if (stock == null) stock = "あり";
  String note = (String) request.getAttribute("note");
  @SuppressWarnings("unchecked")
  List<String> errors = (List<String>) request.getAttribute("errors");

  String[] allGenres = {"文芸", "実用", "ビジネス", "教養", "趣味"};
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>書籍登録画面</title>
<style>
  .error { color: red; margin-bottom: 12px; }
  th { text-align: left; padding: 6px 12px 6px 0; vertical-align: top; }
  td { padding: 6px 0; }
</style>
</head>
<body>
  <h3>■書籍在庫管理システム</h3>
  <p>【書籍登録画面】</p>

  <% if (errors != null && !errors.isEmpty()) { %>
    <div class="error">
      <% for (String err : errors) { %>
        <div><%= esc(err) %></div>
      <% } %>
    </div>
  <% } %>

  <form action="<%= request.getContextPath() %>/user/BookAddAction" method="post">
    <table>
      <tr>
        <th>タイトル</th>
        <td><input type="text" name="title" value="<%= esc(title) %>"></td>
      </tr>
      <tr>
        <th>著者</th>
        <td><input type="text" name="author" value="<%= esc(author) %>"></td>
      </tr>
      <tr>
        <th>出版社</th>
        <td><input type="text" name="publisher" value="<%= esc(publisher) %>"></td>
      </tr>
      <tr>
        <th>価格</th>
        <td><input type="text" name="price" value="<%= esc(price) %>"></td>
      </tr>
      <tr>
        <th>ジャンル</th>
        <td>
          <% for (String g : allGenres) { %>
            <label>
              <input type="checkbox" name="genre" value="<%= g %>" <%= genreList.contains(g) ? "checked" : "" %>><%= g %>
            </label>
          <% } %>
        </td>
      </tr>
      <tr>
        <th>在庫</th>
        <td>
          <label><input type="radio" name="stock" value="あり" <%= "あり".equals(stock) ? "checked" : "" %>>あり</label>
          <label><input type="radio" name="stock" value="なし" <%= "なし".equals(stock) ? "checked" : "" %>>なし</label>
        </td>
      </tr>
      <tr>
        <th>備考</th>
        <td><textarea name="note" rows="4" cols="30"><%= esc(note) %></textarea></td>
      </tr>
    </table>
    <p>
      <button type="submit">登録</button>
      <button type="button" onclick="location.href='<%= request.getContextPath() %>/user/bookadd.jsp'">キャンセル</button>
    </p>
  </form>
</body>
</html>