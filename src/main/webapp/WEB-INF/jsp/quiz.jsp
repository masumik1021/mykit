<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>クイズ画面</title>
<!-- 共通CSSファイルを読み込み -->
<link rel="stylesheet" href="${pageContext.request.contextPath}/css/quiz.css">
<!-- ★ 不正解のときを確実に「青色」にするためのスタイル -->
<style>
	.feedback-container.incorrect {
		border-color: #3b82f6 !important;
		background-color: #eff6ff !important;
	}
	.feedback-badge.incorrect {
		color: #1d4ed8 !important;
		background-color: #dbeafe !important;
		border-color: #3b82f6 !important;
	}
</style>
</head>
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
	<p>hiddenChoices：
    ${sessionScope.hiddenChoices}
</p>
<p>hiddenChoices：${sessionScope.hiddenChoices}</p>

			<!-- 4択ボタンの配置 -->
			<div class="choices-grid">
			<c:if test="${!sessionScope.hide1}">
				<label class="choice-btn">
					<input type="radio" name="answer" value="1" required style="margin-right: 10px;"
					${sessionScope.selectedAnswer == 1 ? 'checked' : ''}
            		${sessionScope.isCorrect != null ? 'disabled' : ''}>
					${quiz.choice1}
				</label> 
				</c:if>
				<c:if test="${!sessionScope.hide2}">
				<label class="choice-btn">
					<input type="radio" name="answer" value="2" style="margin-right: 10px;"
					${sessionScope.selectedAnswer == 2 ? 'checked' : ''}
            		${sessionScope.isCorrect != null ? 'disabled' : ''}>
					${quiz.choice2}
				</label> 
				</c:if>
				<c:if test="${!sessionScope.hide3}">
				<label class="choice-btn">
					<input type="radio" name="answer" value="3" style="margin-right: 10px;"
					${sessionScope.selectedAnswer == 3 ? 'checked' : ''}
            		${sessionScope.isCorrect != null ? 'disabled' : ''}>
					${quiz.choice3}
				</label> 
				</c:if>
				<c:if test="${!sessionScope.hide4}">
				<label class="choice-btn">
					<input type="radio" name="answer" value="4" style="margin-right: 10px;"
					${sessionScope.selectedAnswer == 4 ? 'checked' : ''}
            		${sessionScope.isCorrect != null ? 'disabled' : ''}>
					${quiz.choice4}
				</label>
				</c:if>
			</div>
	
			<!-- フッター（回答ボタン） -->
			<div class="quiz-footer">

				<c:choose>

					<%-- 未回答の場合 --%>
					
					<c:when test="${sessionScope.isCorrect == null}">
					
					<%-- ★ここを修正：余白用タグを削除し、猫と吹き出しだけにする --%>
    <div class="cat-area">
        <img src="${pageContext.request.contextPath}/images/cat3_1_question.png" 
             alt="猫のイラスト" 
             class="cat-icon">
        <span class="cat-speech">${catMessage}</span>
    </div>
         					<!-- ヒントボタン -->
			<c:if test="${sessionScope.isCorrect == null }">
    <button type="submit" name="action"
            value="hint" class="next-btn" formnovalidate>
        ヒント
    </button>
    </c:if>
         
						<button type="submit" name="action"
								value="answer" class="next-btn">
							回答する
						</button>

					</c:when>

					<%-- 
						==================================================
						【残しておきたい元のコード（保護しています）】
						==================================================
						<c:otherwise>
							<div>
								<c:choose>
									<c:when test="${sessionScope.isCorrect}">
										正解！
									</c:when>
									<c:otherwise>
										不正解！
									</c:otherwise>
								</c:choose>
								<p>${quiz.explanation}</p>
							</div>
							<button type="submit" name="action"
									value="next" class="next-btn" formnovalidate>
								次へ
							</button>
						</c:otherwise>
					--%>

					<%-- 回答済みの場合（新しく動かすコード） --%>
					<c:otherwise>

						<%-- ★ 安全にクラスを切り替える変数定義 --%>
						<c:set var="feedbackClass" value="feedback-container show" />
						<c:if test="${!sessionScope.isCorrect}">
							<c:set var="feedbackClass" value="feedback-container show incorrect" />
						</c:if>

						<div class="${feedbackClass}">
							<div class="feedback-header">
								<c:choose>
									<c:when test="${sessionScope.isCorrect}">
										<span class="feedback-badge">正解！</span>
									</c:when>
									<c:otherwise>
										<span class="feedback-badge incorrect">残念、不正解です……</span>
									</c:otherwise>
								</c:choose>
							</div>

							<div class="feedback-text">
								<p>${quiz.explanation}</p>
							</div>
						</div>

						<button type="submit" name="action"
								value="next" class="next-btn" formnovalidate>
							次へ
						</button>

					</c:otherwise>

				</c:choose>

			</div>

		</form>

	</div>

</body>
</html>