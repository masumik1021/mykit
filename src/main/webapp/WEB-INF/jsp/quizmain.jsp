<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ニャるほど！ザ・ワールド - ジャンル選択</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/quizmain.css">
</head>
<body>
	<main class="quiz-container">
		<div class="question-box">
			<img src="${pageContext.request.contextPath}/images/cat_maru.png"
				alt="○の札を持つ猫のイラスト" class="cat-illust">

			<div class="hero-center">
				<h1 class="question-text">ニャるほど！ザ・ワールドへようこそ</h1>
				<p class="login-status">
					<c:out value="${loginUser.name}" />
					さん、ログイン中
				</p>
			</div>

			<img src="${pageContext.request.contextPath}/images/cat_batsu.png"
				alt="×の札を持つ猫のイラスト" class="cat-illust">
		</div>

		<div class="genre-guide">
			<h2>遊び方</h2>
			<p>6つのジャンルから好きなジャンルを選んで、全5問の4択クイズに挑戦しよう！</p>
			<p>
				<strong>⏱ 制限時間：</strong>1問につき30秒
			</p>
			<p>
				<strong>💡 ヒント：</strong>迷ったときはヒントを使って4択を2択に絞れるよ！
			</p>
			<p class="hint-note">※ 全5問を通して1回だけ使用できます。</p>
		</div>

		<div class="choices-grid">
			<c:forEach var="genre" items="${genreList}">
				<c:url var="quizUrl" value="/QuizServlet">
					<c:param name="genre" value="${genre}" />
				</c:url>
				<a href="${quizUrl}" class="choice-btn"> <c:out value="${genre}" />
				</a>
			</c:forEach>
		</div>

		<div class="quiz-footer">
			<p class="last-score">
				前回は、<span class="score-num"><c:out
						value="${loginUser.lastScore}" /></span>点でした。
			</p>
			<a href="Logout" class="next-btn">ログアウト</a>
		</div>
	</main>



</body>
</html>