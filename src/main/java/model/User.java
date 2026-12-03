package model;
import java.io.Serializable;

public class User implements Serializable {
  private String name; // ユーザー名
  private String pass; // パスワード
  private int lastScore;

  public User() { }
  public User(String name, String pass, int lastScore) {
    this.name = name;
    this.pass = pass;
    this.lastScore = lastScore;
  }
  public String getName() { return name; }
  public String getPass() { return pass; }
  public int getLastScore() { return lastScore; }
  public void setLastScore(int lastScore) {
      this.lastScore = lastScore;
  }
}
