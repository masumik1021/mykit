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
		int genre = Integer.parseInt(request.getParameter("genre"));
		// 問題セットリスト取得
		GetQuizLogic getQuizLogic = new GetQuizLogic();
	    List<Quiz> quizList = getQuizLogic.execute(genre);
	    //クイズモデルの生成
	    QuizModel quizModel = new QuizModel(genre, quizList);
	    //セッションスコープに保存
	    HttpSession session = request.getSession();
	    session.setAttribute("quizModel", quizModel);
	    
	 // 現在の問題番号を取得
	    int questionNo = quizModel.getQuestionNo();
	 // 該当する問題を取得
	    Quiz quiz = quizList.get(questionNo);
	 // リクエストスコープに保存
	    request.setAttribute("quiz", quiz);
	 // フォワード
	    RequestDispatcher dispatcher =
	            request.getRequestDispatcher("/WEB-INF/jsp/quiz.jsp");
	    dispatcher.forward(request, response);
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//回答番号を受け取り
		int answer = Integer.parseInt(request.getParameter("answer"));
		// セッションスコープからクイズモデルを取得
		HttpSession session = request.getSession();
		QuizModel quizModel = (QuizModel) session.getAttribute("quizModel");	
		
		// 現在の問題番号を取得
		int questionNo = quizModel.getQuestionNo();
		// 問題リストを取得
		List<Quiz> quizList = quizModel.getQuizList();
		// 現在の問題を取得
		Quiz quiz = quizList.get(questionNo);
		
		// 正誤判定・スコア加算
		AnswerQuizLogic answerQuizLogic = new AnswerQuizLogic();
		answerQuizLogic.execute(answer, quiz, quizModel);
		
		//次の問題への処理
		//問題番号を進める
		questionNo++;
		quizModel.setQuestionNo(questionNo);
		//クイズ終了判定
		if (questionNo >= quizList.size()) {
		    // クイズ終了
			
			 // ログインユーザーを取得
		    User loginUser = (User) session.getAttribute("loginUser");

		    // ユーザーIDと今回の得点を取得
		    String name = loginUser.getName();
		    int score = quizModel.getScore();

		    // DBの前回得点を更新
		    UpdateScoreLogic updateScoreLogic = new UpdateScoreLogic();
		    boolean isUpdated = updateScoreLogic.execute(name, score);

		    // 更新成功時、セッション内のユーザー情報も更新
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
		    // // 次の問題を取得
		    Quiz nextQuiz = quizList.get(questionNo);

		    // リクエストスコープに保存
		    request.setAttribute("quiz", nextQuiz);

		    // クイズ画面へフォワード
		    RequestDispatcher dispatcher =
		            request.getRequestDispatcher("/WEB-INF/jsp/quiz.jsp");
		    dispatcher.forward(request, response);
		}
	}

}
