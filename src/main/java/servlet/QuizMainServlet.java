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

import model.GetGenreLogic;
import model.User;

@WebServlet("/QuizMainServlet")
public class QuizMainServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        User loginUser = (User) session.getAttribute("loginUser");
        
        //ログインしていなければ
        if (loginUser == null) {
            // ログイン画面へ戻す
            RequestDispatcher dispatcher =
                    request.getRequestDispatcher("/WEB-INF/jsp/login.jsp");
            dispatcher.forward(request, response);
            return;
        }
        // ジャンル一覧を取得
        GetGenreLogic getGenreLogic = new GetGenreLogic();
        List<String> genreList = getGenreLogic.execute();
        // リクエストスコープに保存
        request.setAttribute("genreList", genreList);
        
        // クイズモデルの削除
        session.removeAttribute("quizModel");

       
        //フォワード
        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/WEB-INF/jsp/quizmain.jsp");

        dispatcher.forward(request, response);
    }
}