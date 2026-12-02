<%@ page language="java" contentType="text/html; charset=UTF-8" 
    pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>未定</title>
<link rel="stylesheet"
      href="${pageContext.request.contextPath}/css/common.css">
</head>
<body>
<h1>○○クイズへようこそ～～</h1>
<p>
<c:out value="${loginUser.name}" />さん、ログイン中
</p>
<p><a href="QuizServlet?genre=1">ジャンル1</a></p>
<p><a href="QuizServlet?genre=2">ジャンル2</a></p>
<p><a href="QuizServlet?genre=3">ジャンル3</a></p>
<p><a href="QuizServlet?genre=4">ジャンル4</a></p>
<p><a href="QuizServlet?genre=5">ジャンル5</a></p>

<p>前回は、<c:out value="${loginUser.lastScore}"/>点でした。</p>

<a href="Logout">ログアウト</a>
</body>
</html>