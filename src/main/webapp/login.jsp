<%-- 元のJSPコード --%>
<%-- <%@ page language="java" contentType="text/html; charset=UTF-8" --%>
<%--     pageEncoding="UTF-8" %> --%>
<!-- <!DOCTYPE html> -->
<!-- <html> -->
<!-- <head> -->
<!-- <meta charset="UTF-8"> -->
<!-- <title>〇〇クイズどこつぶ</title> -->
<!-- </head> -->
<!-- <body> -->
<!-- <h1>〇〇クイズへようこそ</h1> -->
<!-- <form action="Login" method="post"> -->
<!-- ユーザー名:<input type="text" name="name"><br> -->
<!-- パスワード:<input type="password" name="pass"><br> -->
<!-- <input type="submit" value="ログイン"> -->
<!-- </form> -->
<!-- </body> -->
<!-- </html> -->

<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ニャるほど！ザ・ワールド - ログイン</title>
<style>
:root {
    --quiz-max-width: 700px;
    --quiz-radius: 16px;

    /* 全体の背景：目に優しいパステルイエロー */
    --bg-main: #fefce8;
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
    margin-bottom: 16px;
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

/* ログイン案内文 */
.login-guide {
	max-width: 440px;
	margin: 0 auto 24px;
    font-size: 0.95rem;
    font-weight: bold;
    color: #334155;
    line-height: 1.5;
    text-align: center;
    line-height: 1.6;
}

/* ログインフォーム */
.login-form {
    display: flex;
    flex-direction: column;
    gap: 16px;
    max-width: 440px;
    margin: 0 auto;
}

.form-group {
    display: flex;
    flex-direction: column;
    gap: 6px;
}

.form-label {
    font-size: 0.95rem;
    font-weight: bold;
    color: #334155;
}

.form-input {
    width: 100%;
    padding: 12px 14px;
    font-size: 1rem;
    font-family: inherit;
    color: #1e293b;
    background-color: #f8fafc;
    border: 2px solid #cbd5e1;
    border-radius: 12px;
    transition: border-color 0.15s, background-color 0.15s;
}

.form-input:focus {
    outline: none;
    background-color: #ffffff;
    border-color: #0284c7;
}

.submit-area {
    display: flex;
    justify-content: center;
    margin-top: 8px;
}

.login-btn {
    background-color: #0284c7;
    color: #ffffff;
    font-size: 1rem;
    font-weight: bold;
    padding: 12px 36px;
    border: none;
    border-radius: var(--quiz-radius);
    cursor: pointer;
    box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
    transition: background-color 0.2s, transform 0.1s;
}

.login-btn:hover {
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



    .login-btn {
        width: 100%;
    }
}
</style>
</head>
<body>
<main class="quiz-container">
    <div class="question-box">
        <img src="${pageContext.request.contextPath}/images/douzo_cat_right.png"
             alt="右に手を差し出す猫のイラスト"
             class="cat-illust">

        <div class="hero-center">
            <h1 class="question-text">ニャるほど！ザ・ワールドへようこそ</h1>
        </div>

        <img src="${pageContext.request.contextPath}/images/douzo_cat_left.png"
             alt="左に手を差し出す猫のイラスト"
             class="cat-illust">
    </div>
    
    <p class="login-guide">
       	ユーザー名とパスワードを入力して「ログイン」を押してね☆
    </p>

    <form action="Login" method="post" class="login-form">
        <div class="form-group">
            <label for="name" class="form-label">ユーザー名</label>
            <input type="text" id="name" name="name" class="form-input" required>
        </div>

        <div class="form-group">
            <label for="pass" class="form-label">パスワード</label>
            <input type="password" id="pass" name="pass" class="form-input" required>
        </div>

        <div class="submit-area">
            <input type="submit" value="ログイン" class="login-btn">
        </div>
    </form>
</main>
</body>
</html>