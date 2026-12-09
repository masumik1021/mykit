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

	<audio id="dedenSound"
		src="${pageContext.request.contextPath}/audio/deden.mp3"
		preload="auto"></audio>

	<script>
	document.addEventListener("DOMContentLoaded", function () {
	    const dedenSound = document.getElementById("dedenSound");
	    const genreButtons = document.querySelectorAll(".choices-grid .choice-btn");
	
	    if (!dedenSound || genreButtons.length === 0) {
	        return;
	    }
	
	    genreButtons.forEach(function (btn) {
	        btn.addEventListener("click", function (e) {
	            const targetUrl = btn.getAttribute("href");
	            if (!targetUrl) {
	                return;
	            }
	
	            e.preventDefault();
	
	            let navigated = false;
				let fallbackTimer = null;
	            
	            const goNext = function () {
	                if (!navigated) {
	                    navigated = true;
	                    clearTimeout(fallbackTimer);
	                    window.location.href = targetUrl;
	                }
	            };
	
	         	// 念のため、前のクリックのタイマーや再生状態があればリセット
	            dedenSound.pause();
	            dedenSound.currentTime = 0;
	
	         // 2秒後に音声を再生
	         	const playTimer = setTimeout(function () {
	            const playPromise = dedenSound.play();
	
	         // 音声再生開始から一定時間後に遷移する保険（deden.mp3の長さに合わせて調整）
	            fallbackTimer = setTimeout(goNext, 1200);
	
	            dedenSound.addEventListener("ended", function () {
	                goNext();
	            }, { once: true });
	
	            if (playPromise && typeof playPromise.catch === "function") {
	                playPromise.catch(function () {
	                    goNext();
	                });
	            }
	        }, 500);
	
	         // もし2秒待たずに別操作で抜ける場合などに備え必要なら playTimer を管理
	         void playTimer;
	    	});
		});
	});    
	</script>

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