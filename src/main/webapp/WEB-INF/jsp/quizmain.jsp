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

		<p class="genre-guide">6つのジャンルから好きなクイズを選んで挑戦しよう！クイズは5問あるよ☆</p>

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

<%-- 元のJSPコード --%>
<%-- <%@ page language="java" contentType="text/html; charset=UTF-8"  --%>
<%--     pageEncoding="UTF-8" %> --%>
<%-- <%@ taglib prefix="c" uri="jakarta.tags.core" %> --%>


<!-- <!DOCTYPE html> -->
<!-- <html> -->
<!-- <head> -->
<!-- <meta charset="UTF-8"> -->
<!-- <title>未定</title> -->
<!-- <link rel="stylesheet" -->
<%--       href="${pageContext.request.contextPath}/css/common.css"> --%>
<!-- </head> -->
<!-- <body> -->
<!-- <h1>○○クイズへようこそ</h1> -->
<!-- <p> -->
<%-- <c:out value="${loginUser.name}" />さん、ログイン中 --%>
<!-- </p> -->
<!-- <p><a href="QuizServlet?genre=1">ジャンル1</a></p> -->
<!-- <p><a href="QuizServlet?genre=2">ジャンル2</a></p> -->
<!-- <p><a href="QuizServlet?genre=3">ジャンル3</a></p> -->
<!-- <p><a href="QuizServlet?genre=4">ジャンル4</a></p> --+>
<!-- <p><a href="QuizServlet?genre=5">ジャンル5</a></p> -->

<%-- <p>前回は、<c:out value="${loginUser.lastScore}"/>点でした。</p> --%>

<!-- <a href="Logout">ログアウト</a> -->
<!-- </body> -->
<!-- </html> -->