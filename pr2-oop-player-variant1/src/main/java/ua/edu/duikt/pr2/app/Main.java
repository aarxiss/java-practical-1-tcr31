package ua.edu.duikt.pr2.app;

import ua.edu.duikt.pr2.model.Player;
import ua.edu.duikt.pr2.model.SamePackageProbe;

public class Main {
    public static void main(String[] args) {
        Player defaultPlayer = new Player();
        Player namedPlayer = new Player("Mira");
        Player experiencedPlayer = new Player("Raven", "Майстер", 275);

        System.out.println("=== Об'єкти класу Player ===");
        System.out.println(defaultPlayer);
        System.out.println(namedPlayer);
        System.out.println(experiencedPlayer);

        System.out.println("\n=== Доступ у тому самому пакеті ===");
        System.out.println(SamePackageProbe.inspect(experiencedPlayer));

        System.out.println("\n=== Доступ з іншого пакета ===");
        System.out.println("public getNickname(): " + experiencedPlayer.getNickname());
        System.out.println("public getId(): " + experiencedPlayer.getId());
        System.out.println("public online field: " + experiencedPlayer.online);
        System.out.println("private, package-private та protected поля напряму недоступні.");

        System.out.println("\n=== Звичайне і static-поля ===");
        System.out.println("Нікнейми різних об'єктів: " + defaultPlayer.getNickname()
                + " / " + namedPlayer.getNickname());
        System.out.println("Спільне static-поле Player.playersCreated: " + Player.playersCreated);
        Player.playersCreated = 10;
        System.out.println("Після зміни через клас: " + Player.getPlayersCreated());

        System.out.println("\n=== final-поле ===");
        System.out.println("id після створення: " + experiencedPlayer.getId());
        System.out.println("Змінити id після конструктора неможливо: поле оголошене final.");
    }
}
