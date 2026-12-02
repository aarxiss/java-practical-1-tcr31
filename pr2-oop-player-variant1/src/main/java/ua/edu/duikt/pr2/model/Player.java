package ua.edu.duikt.pr2.model;

public class Player {
    private static int nextId;

    private String nickname;
    String level;
    protected int score;
    public boolean online;
    public static int playersCreated;

    private final int id;

    public Player() {
        this("Без імені");
    }

    public Player(String nickname) {
        this(nickname, "Початківець", 0);
    }

    public Player(String nickname, String level, int score) {
        this.nickname = nickname;
        this.level = level;
        this.score = score;
        this.online = true;
        this.id = ++nextId;
        playersCreated++;
    }

    public String getNickname() {
        return nickname;
    }

    public String getLevel() {
        return level;
    }

    public int getScore() {
        return score;
    }

    public int getId() {
        return id;
    }

    public static int getPlayersCreated() {
        return playersCreated;
    }

    @Override
    public String toString() {
        return "Player{id=" + id + ", nickname='" + nickname + "', level='" + level
                + "', score=" + score + "}";
    }
}
