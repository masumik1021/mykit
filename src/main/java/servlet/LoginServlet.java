package servlet;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.LoginLogic;
import model.User;
/**
 * Servlet implementation class Login
 */
@WebServlet("/Login")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public LoginServlet() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		//リクエストパラメーラの取得
		request.setCharacterEncoding("UTF-8");
		String name = request.getParameter("name");
		String pass = request.getParameter("pass");
		String lastScoreStr = request.getParameter("lastScore");
		  // lastScoreの初期値
        int lastScore = 0;

        // lastScoreが送信されている場合
        if (lastScoreStr != null && !lastScoreStr.isEmpty()) {
            try {
                lastScore = Integer.parseInt(lastScoreStr);
            } catch (NumberFormatException e) {
                lastScore = 0;
            }
        }
		//Userインスタンスの生成
		User user = new User(name,pass,lastScore);
		
		//ログイン処理
		LoginLogic loginLogic = new LoginLogic();
		User loginUser = loginLogic.execute(name,pass);
		System.out.println(loginUser);
		//ログイン成功時の処理
		if(true) {

		    //ユーザー情報をセッションスコープに保存
		    HttpSession session = request.getSession();
		    session.setAttribute("loginUser", user);

		    //ここに過去の最高点を取得する処理を入れる

		    //最高点をセッションに保存する
		    //session.setAttribute("bestScore", bestScore);
		

		//問題選択画面に移動
		RequestDispatcher dispatcher =
		    request.getRequestDispatcher("/WEB-INF/jsp/quizmain.jsp");
		dispatcher.forward(request, response);
	} else {

        // ログイン失敗画面に移動
        RequestDispatcher dispatcher =
            request.getRequestDispatcher("/WEB-INF/jsp/logout.jsp");
        dispatcher.forward(request, response);
    }
}
}
