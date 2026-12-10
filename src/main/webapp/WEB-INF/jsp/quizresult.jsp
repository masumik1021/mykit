<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>クイズ結果</title>


<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/quiz.css">


<style>
.result-thanks {
	text-align: center;
	font-size: 1.05rem;
	font-weight: bold;
	color: #475569;
	margin-bottom: 12px;
}

.result-score-box {
	flex-direction: column;
	gap: 8px;
	text-align: center;
}

.result-score-main .score-num {
	font-size: 2.2rem;
	margin: 0 4px;
}

.result-list {
	list-style: none;
	margin: 20px 0 24px;
	display: flex;
	flex-direction: column;
	gap: 10px;
}

.result-item {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 12px 18px;
	background-color: #f8fafc;
	border: 2px solid #e2e8f0;
	border-radius: 12px;
	font-weight: bold;
	color: #334155;
}

.badge-correct {
	background-color: #d1fae5;
	color: #065f46;
	border: 1px solid #34d399;
	padding: 4px 14px;
	border-radius: 50px;
	font-size: 0.9rem;
	white-space: nowrap;
	flex-shrink: 0;
}

.badge-wrong {
	background-color: #fee2e2;
	color: #991b1b;
	border: 1px solid #f87171;
	padding: 4px 14px;
	border-radius: 50px;
	font-size: 0.9rem;
	white-space: nowrap;
	flex-shrink: 0;
}

.result-footer {
	text-align: center;
	margin-top: 24px;
}

a.next-btn {
	display: inline-block;
	text-decoration: none;
}

.result-score-box img {
	mix-blend-mode: multiply;
}
</style>
</head>
<body>

	<div class="quiz-container">

		<%--上部ステータス（問題画面と統一） --%>
		<div class="quiz-header-info">
			<span class="quiz-title-badge"
				style="font-size: 1.8rem; color: rgb(231, 111, 65)">🐾🐱クイズ結果発表🐱🐾</span>
			<span class="question-counter">全${quizModel.questionNo}問</span>
		</div>

		<p class="result-thanks" style="font-size: 1.3rem; color: #1e3a9a">
			<c:if test="${not empty loginUser}">
		${loginUser.name}さん、
		</c:if>
			お疲れさまでした！
		</p>


		<%--5問中〇問正解でした --%>
		<div class="question-box result-score-box">
			<p class="result-score-main">

				${quizModel.questionNo}問中<span class="score-num"
					style="font-size: 1.6rem; font-weight: bold; color: #c2410c; margin: 0.4px;">${quizModel.score}</span>問正解でした！
			</p>
			<%--満点の時 --%>

			<c:choose>
				<c:when
					test="${quizModel.questionNo > 0 && quizModel.score == quizModel.questionNo}">
					<div style="text-align: center; margin-top: 8px;">
						<img
							src="${pageContext.request.contextPath}/images/cat_perfect.png"
							alt="おめでとうにゃ！"
							style="width: 180px; height: auto; border-radius: 12px;">
							<audio id="result-se" src="${pageContext.request.contextPath}/audio/lvup.mp3" autoplay></audio>
					</div>
				</c:when>

				<%--7割以上の時 --%>
				<c:when
					test="${quizModel.questionNo > 0 && (quizModel.score * 100 / quizModel.questionNo) >= 70}">
					<div style="text-align: center; margin-top: 8px;">
						<img src="${pageContext.request.contextPath}/images/cat_good.png"
							alt="おしい！あと少しにゃ！"
							style="width: 180px; height: auto; border-radius: 12px;">
							<audio id="result-se" src="${pageContext.request.contextPath}/audio/shine.mp3" autoplay></audio>
					</div>
				</c:when>

				<%--それ以外 --%>
				<c:otherwise>
					<div style="text-align: center; margin-top: 8px;">
						<img src="${pageContext.request.contextPath}/images/cat_fight.png"
							alt="復習してにゃ！"
							style="width: 180px; height: auto; border-radius: 12px;">
							<audio id="result-se" src="${pageContext.request.contextPath}/audio/shock.mp3" autoplay></audio>
					</div>
				</c:otherwise>
			</c:choose>
		</div>

		<%--問題1～5まで正解か不正解かの一覧 --%>
		<ul class="result-list">
			<c:forEach var="quiz" items="${quizModel.quizList }"
				varStatus="status">
				<li class="result-item"><span>第${status.count}問:${quiz.question}</span>

					<%--正誤判定のプロパティ名（いったん仮値） --%> <c:choose>
						<c:when test="${quizModel.correctList[status.index]}">
							<span class="badge-correct">〇 正解</span>
						</c:when>
						<c:otherwise>
							<span class="badge-wrong">× 不正解</span>
						</c:otherwise>
					</c:choose> <%-- <span>正誤表示（未実装）</span>--%></li>
			</c:forEach>
		</ul>

		<div class="result-footer">
			<a href="${pageContext.request.contextPath}/QuizMainServlet"
				class="next-btn">メイン画面へ</a>
		</div>
	</div>

</body>
</html>