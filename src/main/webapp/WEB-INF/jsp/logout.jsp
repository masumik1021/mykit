<%-- 元のJSPコード --%>
<%-- <%@ page language="java" contentType="text/html; charset=UTF-8" --%>
<%--     pageEncoding="UTF-8"%> --%>
<!-- <!DOCTYPE html> -->
<!-- <html> -->
<!-- <head> -->
<!-- <meta charset="UTF-8"> -->
<!-- <title>Insert title here</title> -->
<!-- </head> -->
<!-- <body> -->
<!-- <h2>ログイン失敗</h2> -->
<!-- <p>ユーザー名またはパスワードが間違っています。</p> -->

<%-- <a href="${pageContext.request.contextPath}/login.jsp"> --%>
<!--     ログイン画面に戻る -->
<!-- </a> -->
<!-- </body> -->
<!-- </html> -->

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>〇〇クイズ - ログイン失敗</title>
<style>
:root {
    --quiz-max-width: 700px;
    --quiz-radius: 16px;

    /* 全体の背景：目に優しいパステルイエロー */
    --bg-main: #fefce8;

    /* 4色アクセントカラー */
    --color-pink: #fbcfe8;
    --color-yellow: #fde047;
    --color-green: #bbf7d0;
    --color-blue: #bae6fd;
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

/* タイトル＋左右イラストエリア */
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
    margin-bottom: 24px;
    border-radius: var(--quiz-radius);
}

.hero-center {
    flex: 1;
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    gap: 6px;
}

.question-text {
    font-size: 1.3rem;
    font-weight: bold;
    color: #1e293b;
    text-align: center;
    line-height: 1.4;
}

.cat-illust {
    width: 105px;
    height: 105px;
    object-fit: contain;
    flex-shrink: 0;
}

/* エラーメッセージと戻るボタン */
.fail-body {
    display: flex;
    flex-direction: column;
    align-items: center;
    gap: 24px;
    padding: 8px 0 12px;
}

.error-message {
    font-size: 1rem;
    font-weight: bold;
    color: #334155;
    text-align: center;
    line-height: 1.6;
}

.back-btn {
    background-color: #0284c7;
    color: #ffffff;
    font-size: 1rem;
    font-weight: bold;
    padding: 12px 32px;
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

.back-btn:hover {
    background-color: #0369a1;
    transform: translateY(-2px);
}

/* レスポンシブ対応（スマホ幅：600px以下） */
@media (max-width: 600px) {
    .question-box {
        flex-wrap: wrap;
        justify-content: center;
    }

    .hero-center {
        order: -1;
        flex-basis: 100%;
        margin-bottom: 4px;
    }

    .cat-illust {
        width: 80px;
        height: 80px;
    }

    .back-btn {
        width: 100%;
    }
}
</style>
</head>
<body>
<main class="quiz-container">
    <div class="question-box">
        <img src="${pageContext.request.contextPath}/images/cat_zannen.png"
             alt="困って頭を抱える猫のイラスト"
             class="cat-illust">

        <div class="hero-center">
            <h2 class="question-text">ログインできません</h2>
        </div>

        <img src="${pageContext.request.contextPath}/images/cat_zannen.png"
             alt="困って頭を抱える猫のイラスト"
             class="cat-illust">
    </div>

    <div class="fail-body">
        <p class="error-message">ユーザー名またはパスワードが間違っています。</p>

        <a href="${pageContext.request.contextPath}/login.jsp" class="back-btn">
            ログイン画面に戻る
        </a>
    </div>
</main>
</body>
</html>