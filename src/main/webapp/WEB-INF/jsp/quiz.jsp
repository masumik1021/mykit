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

</head>
<body>

	<div class="quiz-container">
		
		<!-- 上部ステータス -->
		<div class="quiz-header-info">
			<span class="quiz-title-badge">クイズ</span>
			<span class="question-counter">第${quizModel.questionNo + 1}問</span>
			<!-- 制限時間 -->
	<c:if test="${sessionScope.isCorrect == null}">
        <div class="timer-box">
            残り時間：
            <span id="timer" data-remaining-ms="${remainingMs}"></span>秒
        </div>
        
    </c:if>
		</div>

		<!-- 問題文エリア -->
		<div class="question-box">
			<p class="question-text"><c:out value="${quiz.question}" /></p>
		</div>

		<form action="QuizServlet" method="post">

			<!-- 4択ボタンの配置 -->
			<div class="choices-grid">
			<c:if test="${!sessionScope.hide1}">
				<label class="choice-btn">
					<input type="radio" name="answer" value="1" required style="margin-right: 10px;"
					${sessionScope.selectedAnswer == 1 ? 'checked' : ''}
            		${sessionScope.isCorrect != null ? 'disabled' : ''}>
					<c:out value="${quiz.choice1}" />
				</label> 
				</c:if>
				<c:if test="${!sessionScope.hide2}">
				<label class="choice-btn">
					<input type="radio" name="answer" value="2" required style="margin-right: 10px;"
					${sessionScope.selectedAnswer == 2 ? 'checked' : ''}
            		${sessionScope.isCorrect != null ? 'disabled' : ''}>
					<c:out value="${quiz.choice2}" />
				</label> 
				</c:if>
				<c:if test="${!sessionScope.hide3}">
				<label class="choice-btn">
					<input type="radio" name="answer" value="3" required style="margin-right: 10px;"
					${sessionScope.selectedAnswer == 3 ? 'checked' : ''}
            		${sessionScope.isCorrect != null ? 'disabled' : ''}>
					<c:out value="${quiz.choice3}" />
				</label> 
				</c:if>
				<c:if test="${!sessionScope.hide4}">
				<label class="choice-btn">
					<input type="radio" name="answer" value="4" required style="margin-right: 10px;"
					${sessionScope.selectedAnswer == 4 ? 'checked' : ''}
            		${sessionScope.isCorrect != null ? 'disabled' : ''}>
					<c:out value="${quiz.choice4}" />
				</label>
				</c:if>
			</div>
	
			<!-- フッター（回答ボタン） -->
			<div class="quiz-footer">

				<c:choose>

					<%-- 未回答の場合 --%>
					
					<c:when test="${sessionScope.isCorrect == null}">
					
					<%-- 猫と吹き出しの表示 --%>
    <div class="cat-area">
        <img src="${pageContext.request.contextPath}/images/cat3_1_question.png" 
             alt="猫のイラスト" 
             class="cat-icon">
        <span class="cat-speech">${catMessage}</span>
    </div>
         					<!-- ヒントボタン -->
    <button type="submit" name="action"
            value="hint" class="next-btn" formnovalidate
    		${sessionScope.hintUsed ? 'disabled' : '' }>
    <img src="${pageContext.request.contextPath}/images/nikukyu_mike.png" alt="肉球" class="hint-paw-img">
   	<span>${sessionScope.hintUsed ? 'ヒント使用済み' : 'ヒント'}
   	</span> 
   	</button> 
   	
    
    
    
         
						<button type="submit" name="action"
								value="answer" class="next-btn">
							回答する
						</button>

					</c:when>

					<%-- 回答済みの場合 --%>
					<c:otherwise>

						<c:set var="feedbackClass" value="feedback-container show ${sessionScope.isCorrect ? 'correct' : 'incorrect'}" />
						<c:set var="badgeClass" value="feedback-badge ${sessionScope.isCorrect ? 'correct' : 'incorrect'}" />

						<div class="${feedbackClass}">
							<div class="feedback-header">
								<c:choose>
									<c:when test="${sessionScope.isCorrect}">
										<span class="${badgeClass}">正解！</span>
									</c:when>
									<c:otherwise>
										<span class="${badgeClass}">残念、不正解です……</span>
									</c:otherwise>
								</c:choose>
							</div>

							<div class="feedback-text">
								<%-- 不正解時に正しい選択肢を表示 --%>
    							<c:if test="${not sessionScope.isCorrect}">
        							<p class="incorrect-answer-text">
            						正解は「<c:out value="${quiz.correctAnswerText}" />」です！
        							</p>
    							</c:if>
								
								<p><c:out value="${quiz.explanation}" /></p>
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

	<%-- 音声ファイル --%>
	<audio id="dedenSound"
		src="${pageContext.request.contextPath}/audio/deden.mp3"
		preload="auto"></audio>
	<audio id="pinponSound"
		src="${pageContext.request.contextPath}/audio/pinpon.mp3"
		preload="auto"></audio>
	<audio id="bubuSound"
		src="${pageContext.request.contextPath}/audio/bubu.mp3"
		preload="auto"></audio>

		<script>
		document.addEventListener("DOMContentLoaded", function () {
		    function playAudio(audioEl, delayMs) {
		
		    if (!audioEl) {
		        return;
		    }

			    setTimeout(function () {
			        audioEl.currentTime = 0;
			        const playPromise = audioEl.play();
			        if (playPromise && typeof playPromise.catch === "function") {
			            playPromise.catch(function () {
			                //ブラウザの自動再生制限でブロックされた場合は何もしない
			        	});
			    	}
			    }, delayMs || 0);
			}

		<c:choose>
			<%-- 新しい問題表示時のみ deden.mp3 を鳴らす（ヒント押下時は鳴らさない） --%>
			<c:when test="${sessionScope.isCorrect == null && playStartSound}">
				playAudio(document.getElementById("dedenSound"),500)
			</c:when>
			<%-- 回答済みかつ正解時 --%>
			<c:when test="${sessionScope.isCorrect != null && sessionScope.isCorrect}">
				playAudio(document.getElementById("pinponSound"), 100);
			</c:when>
			<%-- 回答済みかつ不正解時(ヒント押下時は未回答なので鳴らさない) --%>
			<c:when test="${sessionScope.isCorrect != null && !sessionScope.isCorrect}">
				playAudio(document.getElementById("bubuSound"), 100);
			</c:when>
		</c:choose>
		
	});
	</script>

<script>
document.addEventListener("DOMContentLoaded", function() {

    const timerDisplay = document.getElementById("timer");

    if (!timerDisplay) return;

 	// Servletから渡された残り時間を取得
    const remainingMs = Number(timerDisplay.dataset.remainingMs);

    // カウントダウンの終了時刻を計算
    const endTime = performance.now() + remainingMs;
    let timeLeft = Math.max(0, Math.ceil(remainingMs / 1000));

 // 残り時間と文字色を更新
    function updateTimerDisplay() {
        timerDisplay.textContent = timeLeft;
        timerDisplay.style.color = timeLeft <= 10 ? "red" : "";
    }

    updateTimerDisplay();

    const form = timerDisplay.closest(".quiz-container")
                             .querySelector("form");

    const timeoutAction = document.createElement("input");

    timeoutAction.type = "hidden";
    timeoutAction.name = "action";
    timeoutAction.value = "timeout";
    timeoutAction.disabled = true;

    form.appendChild(timeoutAction);

    let submitted = false;

    // 1秒ごとに実行
    const timer = setInterval(function() {

        if (submitted) {
            clearInterval(timer);
            return;
        }

        timeLeft = Math.max(0,
        	Math.ceil((endTime - performance.now()) / 1000));
        
        // 残り10秒以下になったら赤色
        updateTimerDisplay();

        // 0秒になったら時間切れ
        if (timeLeft <= 0) {

            clearInterval(timer);

            submitted = true;

            timeoutAction.disabled = false;

            // Servletに送信
            form.submit();
        }

    }, 1000);

    // 回答・ヒント使用時はタイマーを停止
    form.addEventListener("submit", function(event) {

        if (event.submitter &&
            (event.submitter.value === "answer" ||
            event.submitter.value === "hint")) {

            submitted = true;
            clearInterval(timer);
        }

    });

});
</script>
</body>
</html>