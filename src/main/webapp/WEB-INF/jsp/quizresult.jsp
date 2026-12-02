<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>クイズ結果</title>
</head>
<body>

<h1>クイズ結果</h1>

<p>お疲れ様でした！</p>

<h2>${quizModel.questionNo}問中 ${quizModel.score}問正解！</h2>

<p><a href="${pageContext.request.contextPath}/QuizMainServlet">トップへ戻る</a></p>
</body>
</html>