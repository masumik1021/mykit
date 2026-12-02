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
		//リクエストパラメータの取得
		request.setCharacterEncoding("UTF-8");
		String name = request.getParameter("name");
		String pass = request.getParameter("pass");
		
		//ログイン処理
		LoginLogic loginLogic = new LoginLogic();
		User loginUser = loginLogic.execute(name,pass);
		System.out.println(loginUser);
		//ログイン成功時の処理
		if(loginUser != null) {

		    //ユーザー情報をセッションスコープに保存
		    HttpSession session = request.getSession();
		    session.setAttribute("loginUser", loginUser);

		    //問題選択画面にフォワード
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
