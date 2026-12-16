<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="ja">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>ニャるほど！ザ・ワールド - ログイン</title>
<link rel="stylesheet"
	href="${pageContext.request.contextPath}/css/login.css">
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
    
    <%-- バージョン番号 --%>
    <p class="version-info">Ver. 2.0.0</p>
</main>
</body>
</html>