package model;

import dao.UserDAO;

public class UpdateScoreLogic {

    public boolean execute(String name, int score) {

        UserDAO dao = new UserDAO();

        return dao.updateLastScore(name, score);
    }
}