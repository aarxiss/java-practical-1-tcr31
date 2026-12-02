package ua.edu.duikt.pr3.model;

public class Motorcycle extends Transport {
    public String label = "Мотоцикл";
    private final int engineCc;

    public Motorcycle(String brand, int engineCc) {
        super(brand);
        this.engineCc = engineCc;
        System.out.println("[Motorcycle] конструктор: " + brand);
    }

    @Override
    public String describe() {
        return super.describe() + " -> мотоцикл, двигун " + engineCc + " см³";
    }
}
