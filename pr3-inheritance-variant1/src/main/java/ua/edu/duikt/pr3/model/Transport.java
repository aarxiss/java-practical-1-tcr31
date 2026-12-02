package ua.edu.duikt.pr3.model;

public class Transport {
    public String label;

    public Transport(String label) {
        this.label = label;
        System.out.println("[Transport] конструктор: " + label);
    }

    public String describe() {
        return "Базовий транспорт: " + label;
    }
}
