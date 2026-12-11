package servlet;

import java.io.IOException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.AnswerQuizLogic;
import model.GetQuizLogic;
import model.Quiz;
import model.QuizModel;
import model.UpdateScoreLogic;
import model.User;
/**
 * Servlet implementation class Quiz
 */
@WebServlet("/QuizServlet")
public class QuizServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
    
	private static final String[] MESSAGES = {
		    "さあ、頑張るニャ！",
		    "うーん、どれだろうニャ…？",
		    "だんだん難しくなってきたニャ！",
		    "あと少しだニャ！",
		    "最後の問題だニャ！"
		};
	//制限時間を設定する
	private static final long TIME_LIMIT = 30 * 1000;
    /**
     * @see HttpServlet#HttpServlet()
     */
    public QuizServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String genre = request.getParameter("genre");		// 問題セットリスト取得
		GetQuizLogic getQuizLogic = new GetQuizLogic();
	    List<Quiz> quizList = getQuizLogic.execute(genre);
	    //クイズモデルの生成
	    QuizModel quizModel = new QuizModel(genre, quizList);
	    //セッションスコープに保存
	    HttpSession session = request.getSession();
	    session.setAttribute("quizModel", quizModel);
	 // 1問目の制限時間を30秒に設定
	    session.setAttribute(
	        "questionDeadline",
	        System.currentTimeMillis() + TIME_LIMIT
	    );
	    //セッションに保存されている情報を削除
	    session.removeAttribute("isCorrect");
	    session.removeAttribute("selectedAnswer");
	 // ヒント機能の初期化
	    session.setAttribute("hintUsed", false);
	    session.removeAttribute("hiddenChoices");
	    // 現在の問題番号を取得
	    int questionNo = quizModel.getQuestionNo();
	    // 該当する問題を取得
	    Quiz quiz = quizList.get(questionNo);
	    // リクエストスコープに保存
	    request.setAttribute("quiz", quiz);
	    request.setAttribute("catMessage", MESSAGES[questionNo]);
	    
	    //新しい問題表示時のみ開始音を鳴らす
	    request.setAttribute("playStartSound", true);
	    
	    // フォワード
	    RequestDispatcher dispatcher =
	            request.getRequestDispatcher("/WEB-INF/jsp/quiz.jsp");
	    dispatcher.forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request,
	        HttpServletResponse response)
	        throws ServletException, IOException {

	    // 操作の種類を受け取り
	    String action = request.getParameter("action");

	    // セッションスコープから情報を取得
	    HttpSession session = request.getSession();
	    QuizModel quizModel = (QuizModel) session.getAttribute("quizModel");
	    User loginUser = (User) session.getAttribute("loginUser");

	    // ログイン・クイズ進行状態の確認
	    if (loginUser == null || quizModel == null) {
	        response.sendRedirect(request.getContextPath() + "/QuizMainServlet");
	        return;
	    }

	    // 現在の問題番号と問題リストを取得
	    int questionNo = quizModel.getQuestionNo();
	    List<Quiz> quizList = quizModel.getQuizList();

	    // クイズ終了後の再送信対策
	    if (questionNo >= quizList.size()) {
	        response.sendRedirect(request.getContextPath() + "/QuizMainServlet");
	        return;
	    }

	    // 現在の問題を取得
	    Quiz quiz = quizList.get(questionNo);
	    //猫のセリフを設定
	    request.setAttribute("catMessage", MESSAGES[questionNo]);
	    
	    //ヒント・解答・時間切れなど同一問題内の再描画では開始音を鳴らさない
	    request.setAttribute("playStartSound", false);
	    
	    if("hint".equals(action)) {
	    	if (Boolean.TRUE.equals(session.getAttribute("hintUsed"))) {
	            request.setAttribute("quiz", quiz);
	            request.setAttribute("catMessage", MESSAGES[questionNo]);

	            request.getRequestDispatcher("/WEB-INF/jsp/quiz.jsp")
	                   .forward(request, response);
	            return;
	        }
	    	 if (session.getAttribute("isCorrect") != null) {
	    	        response.sendError(HttpServletResponse.SC_BAD_REQUEST);
	    	        return;
	    	    }
	    	
	    	
	    		//正解番号を取得
	    		int correctAnswer = quiz.getAnswer();
	    	//正解以外の選択肢を格納
	    		 List<Integer> wrongChoices = new ArrayList<>();

	    	        for (int i = 1; i <= 4; i++) {

	    	            if (i != correctAnswer) {
	    	                wrongChoices.add(i);
	    	            }
	    	        }

	    	        // ランダムに並び替える
	    	        Collections.shuffle(wrongChoices);

	    	        // 非表示にする選択肢を2つ取得
	    	        List<Integer> hiddenChoices =
	    	                new ArrayList<>(wrongChoices.subList(0, 2));

	    	        // 非表示にする選択肢をセッションに保存
	    	        session.setAttribute("hiddenChoices", hiddenChoices);
	    	        //各選択肢を非表示にするか判定
	    	        session.setAttribute("hide1", hiddenChoices.contains(1));
	    	        session.setAttribute("hide2", hiddenChoices.contains(2));
	    	        session.setAttribute("hide3", hiddenChoices.contains(3));
	    	        session.setAttribute("hide4", hiddenChoices.contains(4));
	    	        // ヒントを使用済みにする
	    	        session.setAttribute("hintUsed", Boolean.TRUE);
	    	        //確認用
	    	        System.out.println("ヒント処理後：" + session.getAttribute("hintUsed"));
	    	        System.out.println("非表示選択肢：" + hiddenChoices);
	    	        System.out.println("hide1：" + session.getAttribute("hide1"));
	    	        System.out.println("hide2：" + session.getAttribute("hide2"));
	    	        System.out.println("hide3：" + session.getAttribute("hide3"));
	    	        System.out.println("hide4：" + session.getAttribute("hide4"));
	    	    
	    	 request.setAttribute("quiz", quiz);
	    	    request.setAttribute("catMessage", MESSAGES[questionNo]);

	    	    RequestDispatcher dispatcher =
	    	        request.getRequestDispatcher("/WEB-INF/jsp/quiz.jsp");

	    	    dispatcher.forward(request, response);
	    	    return;
	    	}
	    if ("timeout".equals(action)) {

	        if (session.getAttribute("isCorrect") == null) {

	            Long deadline =
	                (Long) session.getAttribute("questionDeadline");

	            if (deadline == null ||
	                System.currentTimeMillis() < deadline) {

	                response.sendError(
	                    HttpServletResponse.SC_BAD_REQUEST
	                );
	                return;
	            }

	            // 不正解として記録
	            quizModel.getCorrectList().add(false);

	            // 回答済みにする
	            session.setAttribute("isCorrect", false);

	            session.removeAttribute("selectedAnswer");
	        }

	        request.setAttribute("quiz", quiz);

	        request.getRequestDispatcher(
	            "/WEB-INF/jsp/quiz.jsp"
	        ).forward(request, response);

	        return;
	    }
	    if ("answer".equals(action)) {

	        // まだ回答していない場合のみ処理
	        if (session.getAttribute("isCorrect") == null) {

	            // 回答番号を受け取り
	            int answer = Integer.parseInt(request.getParameter("answer"));
	            // 選択した回答番号を保持（追加）
	            session.setAttribute("selectedAnswer", answer);
	            
	            // 正誤判定・スコア加算
	            AnswerQuizLogic answerQuizLogic = new AnswerQuizLogic();
	            boolean isCorrect =
	                    answerQuizLogic.execute(answer, quiz, quizModel);
	            // 正誤判定結果をリストに追加（今回追加）
	            quizModel.getCorrectList().add(isCorrect);

	            // 正誤判定結果をセッションに保存
	            session.setAttribute("isCorrect", isCorrect);
	        }

	        // 現在の問題をリクエストスコープに保存
	        request.setAttribute("quiz", quiz);

	        // 同じ問題画面へフォワード
	        RequestDispatcher dispatcher =
	                request.getRequestDispatcher("/WEB-INF/jsp/quiz.jsp");
	        dispatcher.forward(request, response);

	    } else if ("next".equals(action)) {

	        // 未回答の場合は次の問題に進ませない
	        if (session.getAttribute("isCorrect") == null) {
	            request.setAttribute("quiz", quiz);

	            RequestDispatcher dispatcher =
	                    request.getRequestDispatcher("/WEB-INF/jsp/quiz.jsp");
	            dispatcher.forward(request, response);
	            return;
	        }

	        // 正誤判定結果を削除
	        session.removeAttribute("isCorrect");
	        session.removeAttribute("selectedAnswer");
	     // ヒント機能の初期化
	        
	        session.removeAttribute("hiddenChoices");

	        session.setAttribute("hide1", false);
	        session.setAttribute("hide2", false);
	        session.setAttribute("hide3", false);
	        session.setAttribute("hide4", false);
	        
	        // 問題番号を進める
	        questionNo++;
	        quizModel.setQuestionNo(questionNo);

	        // クイズ終了判定
	        if (questionNo >= quizList.size()) {

	            // ユーザーIDと今回の得点を取得
	            String name = loginUser.getName();
	            int score = quizModel.getScore();

	            // DBの前回得点を更新
	            UpdateScoreLogic updateScoreLogic = new UpdateScoreLogic();
	            boolean isUpdated = updateScoreLogic.execute(name, score);

	            // セッション内のユーザー情報も更新
	            if (isUpdated) {
	                loginUser.setLastScore(score);
	            } else {
	                System.out.println("得点の更新に失敗しました");
	            }

	            // 結果画面へフォワード
	            RequestDispatcher dispatcher =
	                    request.getRequestDispatcher("/WEB-INF/jsp/quizresult.jsp");
	            dispatcher.forward(request, response);

	        } else {
	        	session.setAttribute(
	        		    "questionDeadline",
	        		    System.currentTimeMillis() + TIME_LIMIT
	        		);
	            // 次の問題を取得
	            Quiz nextQuiz = quizList.get(questionNo);

	            // リクエストスコープに保存
	            request.setAttribute("quiz", nextQuiz);

	            //猫のセリフを設定
	            request.setAttribute("catMessage", MESSAGES[questionNo]);
	            
	            //次の問題へ進んだときのみ開始音を鳴らす
	            request.setAttribute("playStartSound", true);
	            
	            // クイズ画面へフォワード
	            RequestDispatcher dispatcher =
	                    request.getRequestDispatcher("/WEB-INF/jsp/quiz.jsp");
	            dispatcher.forward(request, response);
	        }

	    } else {
	        response.sendError(HttpServletResponse.SC_BAD_REQUEST);
	    }
	}
}	