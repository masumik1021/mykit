package servlet;

import java.io.IOException;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import model.User;

@WebServlet("/QuizMainServlet")
public class QuizMainServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = new User("テストユーザー", "1234", 3);

        HttpSession session = request.getSession();
        session.setAttribute("loginUser", user);
        
        // クイズモデルの削除
        session.removeAttribute("quizModel");

        //フォワード
        RequestDispatcher dispatcher =
                request.getRequestDispatcher("/WEB-INF/jsp/quizmain.jsp");

        dispatcher.forward(request, response);
    }
}