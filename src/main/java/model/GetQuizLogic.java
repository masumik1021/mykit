package model;

import java.util.List;

import dao.QuizDAO;

public class GetQuizLogic {

    public List<Quiz> execute(String genre) {

        QuizDAO dao = new QuizDAO();
        List<Quiz> quizList = dao.findByGenre(genre);

        return quizList;
    }
}