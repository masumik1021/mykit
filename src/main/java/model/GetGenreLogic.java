package model;

import java.util.List;

import dao.QuizDAO;

public class GetGenreLogic {

    public List<String> execute() {

        QuizDAO dao = new QuizDAO();
        List<String> genreList = dao.findAllGenres();

        return genreList;
    }
}