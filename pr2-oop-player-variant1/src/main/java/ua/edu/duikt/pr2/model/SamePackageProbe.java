package ua.edu.duikt.pr2.model;

public class SamePackageProbe {
    public static String inspect(Player player) {
        return "package-private level='" + player.level
                + "', protected score=" + player.score
                + ", public online=" + player.online
                + ", static playersCreated=" + Player.playersCreated;
    }
}
