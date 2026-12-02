<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>クイズ画面</title>
<!-- 共通CSSファイルを読み込み -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/quiz.css"></head>
<body>

	<div class="quiz-container">
		
		<!-- 上部ステータス -->
		<div class="quiz-header-info">
			<span class="quiz-title-badge">クイズ</span>
			<span class="question-counter">第${quizModel.questionNo + 1}問</span>
		</div>

		<!-- 問題文エリア -->
		<div class="question-box">
			<p class="question-text">${quiz.question}</p>
		</div>

		<form action="QuizServlet" method="post">

			<!-- 4択ボタンの配置（ラベルで囲むことでCSSの `.choice-btn` が綺麗に適用されます） -->
			<div class="choices-grid">
				<label class="choice-btn">
					<input type="radio" name="answer" value="1" required style="margin-right: 10px;">
					${quiz.choice1}
				</label> 
				<label class="choice-btn">
					<input type="radio" name="answer" value="2" style="margin-right: 10px;">
					${quiz.choice2}
				</label> 
				<label class="choice-btn">
					<input type="radio" name="answer" value="3" style="margin-right: 10px;">
					${quiz.choice3}
				</label> 
				<label class="choice-btn">
					<input type="radio" name="answer" value="4" style="margin-right: 10px;">
					${quiz.choice4}
				</label>
			</div>

			<!-- フッター（回答ボタン） -->
			<div class="quiz-footer">
				<div class="last-score">ステータス: <span class="score-num">進行中</span></div>
				<button type="submit" class="next-btn">回答する</button>
			</div>

		</form>
	</div>

</body>
</html>