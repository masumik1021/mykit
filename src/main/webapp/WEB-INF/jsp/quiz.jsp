<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>クイズ画面</title>
</head>
<body>
	<h1>クイズ</h1>

	<h2>第${quizModel.questionNo + 1}問</h2>

	<p>${quiz.question}</p>

	<form action="QuizServlet" method="post">

		<input type="radio" name="answer" value="1" required>
		${quiz.choice1}<br> 
		<input type="radio" name="answer" value="2">
		${quiz.choice2}<br> 
		<input type="radio" name="answer" value="3">
		${quiz.choice3}<br> 
		<input type="radio" name="answer" value="4">
		${quiz.choice4}<br>

		<button type="submit">回答する</button>

	</form>
</body>
</html>