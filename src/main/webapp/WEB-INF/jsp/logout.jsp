<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ニャるほど！ザ・ワールド - ログインできません</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/logout.css">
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