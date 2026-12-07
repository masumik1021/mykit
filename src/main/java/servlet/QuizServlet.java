package servlet;

import java.io.IOException;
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
	    //セッションに保存されている情報を削除
	    session.removeAttribute("isCorrect");
	    session.removeAttribute("selectedAnswer");
	    // 現在の問題番号を取得
	    int questionNo = quizModel.getQuestionNo();
	    // 該当する問題を取得
	    Quiz quiz = quizList.get(questionNo);
	    // リクエストスコープに保存
	    request.setAttribute("quiz", quiz);
	    request.setAttribute("catMessage", MESSAGES[questionNo]);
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

	            // 次の問題を取得
	            Quiz nextQuiz = quizList.get(questionNo);

	            // リクエストスコープに保存
	            request.setAttribute("quiz", nextQuiz);

	            //猫のセリフを設定
	            request.setAttribute("catMessage", MESSAGES[questionNo]);
	            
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