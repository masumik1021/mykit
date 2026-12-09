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

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>

<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ニャるほど！ザ・ワールド - ジャンル選択</title>
<style>
:root {
    --quiz-max-width: 700px;
    --quiz-radius: 16px;
    --choice-min-height: 70px;

    /* 全体の背景：目に優しいパステルイエロー */
    --bg-main: #FEFCE8;

    /* 6色ボタン・ブロックの色味（画像イメージに合わせたパステルカラー） */
    --color-red: #FF9999;
    --color-pink: #FBCFE8;
    --color-black: #CCCCCC;
    --color-yellow: #FDE047;
    --color-green: #BBF7D0;
    --color-blue: #38BDF8;
}

* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

body {
    font-family: "Meiryo", sans-serif;
    background-color: var(--bg-main);
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    padding: 16px;
}

.quiz-container {
    width: 100%;
    max-width: var(--quiz-max-width);
    background-color: #ffffff;
    border-radius: var(--quiz-radius);
    padding: 24px;
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
}

* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
}

/* タイトル・ログイン情報+左右イラストエリア */
.question-box {
    min-height: 140px;
    background-color: #f8fafc;
    border: 2px solid #e2e8f0;
    display: flex;
    flex-direction: row;
    align-items: center;
    justify-content: space-between;
    gap: 12px;
    padding: 14px 18px;
    margin-bottom: 12px;
    border-radius: var(--quiz-radius);
}

.hero-center {
    flex: 1;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 8px;
}

.question-text {
    font-size: 1.3rem;
    font-weight: bold;
    color: #1e293b;
    text-align: center;
    line-height: 1.4;
}

.login-status {
    font-size: 0.95rem;
    font-weight: bold;
    color: #475569;
    text-align: center;
}

.cat-illust {
    width: 105px;
    height: 105px;
    object-fit: contain;
    flex-shrink: 0;
}

/* ジャンル案内文 */
.genre-guide {
    font-size: 0.9rem;
    color: #334155;
    line-height: 1.5;
    margin-bottom: 18px;
    padding-left: 4px;
}

/* ジャンルリンクのグリッド配置 */
.choices-grid {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 14px;
}

.choice-btn {
    width: 100%;
    min-height: var(--choice-min-height);
    padding: 12px 16px;
    border: 2px solid #cbd5e1;
    background-color: #ffffff;
    border-radius: var(--quiz-radius);
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 1rem;
    font-weight: bold;
    color: #334155;
    text-decoration: none;
    text-align: center;
    cursor: pointer;
    transition: background-color 0.15s, border-color 0.15s, transform 0.1s;
}

.choice-btn:nth-child(1) {
    background-color: var(--color-red);
    border-color: #FF3232;
}

.choice-btn:nth-child(2) {
    background-color: var(--color-pink);
    border-color: #F472B6;
}

.choice-btn:nth-child(3) {
    background-color: var(--color-black);
    border-color: #999999;
}

.choice-btn:nth-child(4) {
    background-color: var(--color-yellow);
    border-color: #FACC15;
}

.choice-btn:nth-child(5) {
    background-color: var(--color-green);
    border-color: #4ADE80;
}

.choice-btn:nth-child(6) {
    background-color: var(--color-blue);
    border-color: #38BDF8;
}

.choice-btn:hover {
    filter: brightness(0.96);
    transform: translateY(-2px);
}

/* ==========================================
   最下部（左：前回スコア ＆ 右：ログアウトボタン）
   ========================================== */
.quiz-footer {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-top: 24px;
    padding-top: 16px;
    border-top: 1px solid #e2e8f0;
}

.last-score {
    font-size: 0.85rem;
    color: #475569;
    background-color: #f8fafc;
    border: 2px solid #cbd5e1;
    padding: 8px 14px;
    border-radius: 50px;
    font-weight: bold;
    box-shadow: inset 0 2px 4px rgba(0, 0, 0, 0.03);
}

.score-num {
    color: #0284c7;
    font-size: 1rem;
}

.next-btn {
    background-color: #0284c7;
    color: #ffffff;
    font-size: 1rem;
    font-weight: bold;
    padding: 12px 28px;
    border: none;
    border-radius: var(--quiz-radius);
    text-decoration: none;
    display: inline-flex;
    align-items: center;
    justify-content: center;
    cursor: pointer;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    transition: background-color 0.2s, transform 0.1s;
}

.next-btn:hover {
    background-color: #0369a1;
    transform: translateY(-2px);
}

/* ==========================================
   レスポンシブ対応（スマホ幅：600px以下）
   ========================================== */
@media (max-width: 600px) {
    .choices-grid {
        grid-template-columns: 1fr;
    }

    .quiz-footer {
        flex-direction: column-reverse;
        gap: 14px;
        align-items: stretch;
    }

    .last-score {
        text-align: center;
    }

    .next-btn {
        width: 100%;
    }
}
</style>
</head>
<body>
<main class="quiz-container">
    <div class="question-box">
    	<img src="${pageContext.request.contextPath}/images/cat_maru.png"
             alt="○の札を持つ猫のイラスト"
             class="cat-illust">

<!--         <span class="quiz-title-badge">ジャンル選択</span> -->
<!--         <span class="question-counter">全5ジャンル</span> -->

	    <div class="hero-center">
	        <h1 class="question-text">ニャるほど！ザ・ワールドへようこそ</h1>
	        <p class="login-status">
	            <c:out value="${loginUser.name}" />さん、ログイン中
	        </p>
	    </div>
    
	    <img src="${pageContext.request.contextPath}/images/cat_batsu.png"
	             alt="×の札を持つ猫のイラスト"
	             class="cat-illust">
    </div>
    
    <p class="genre-guide">
        6つのジャンルから好きなクイズを選んで挑戦しよう！クイズは5問あるよ☆
    </p>

<!--    <div class="choices-grid">-->
<!--        <a href="QuizServlet?genre=1" class="choice-btn">ジャンル1</a>-->
<!--        <a href="QuizServlet?genre=2" class="choice-btn">ジャンル2</a>-->
<!--        <a href="QuizServlet?genre=3" class="choice-btn">ジャンル3</a>-->
<!--        <a href="QuizServlet?genre=4" class="choice-btn">ジャンル4</a>-->
<!--        <a href="QuizServlet?genre=5" class="choice-btn">ジャンル5</a>-->
<!--    </div>-->
	<div class="choices-grid">
    <c:forEach var="genre" items="${genreList}">
        <c:url var="quizUrl" value="/QuizServlet">
            <c:param name="genre" value="${genre}" />
        </c:url>
        <a href="${quizUrl}" class="choice-btn">
            <c:out value="${genre}" />
        </a>
    </c:forEach>
	</div>

    <div class="quiz-footer">
        <p class="last-score">
            前回は、<span class="score-num"><c:out value="${loginUser.lastScore}" /></span>点でした。
        </p>
        <a href="Logout" class="next-btn">ログアウト</a>
    </div>
</main>

<audio id="dedenSound" src="${pageContext.request.contextPath}/audio/deden.mp3" preload="auto"></audio>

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
                    window.location.href = targetUrl;
                }
            };

         	// 念のため、前のクリックのタイマーや再生状態があればリセット
            dedenSound.pause();
            dedenSound.currentTime = 0;

         // 2秒後に音声を再生
         	const playTimer = setTimeout(function () {}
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
        }, 2000);

         // もし2秒待たずに別操作で抜ける場合などに備え必要なら playTimer を管理
         void playTimer;
    });
});
    });    
</script>

</body>
</html>