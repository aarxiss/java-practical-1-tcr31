package ua.edu.duikt.pr3.model;

public class Car extends Transport {
    public String label = "Автомобіль";
    private final int seats;

    public Car(String brand, int seats) {
        super(brand);
        this.seats = seats;
        System.out.println("[Car] конструктор: " + brand);
    }

    @Override
    public String describe() {
        return super.describe() + " -> автомобіль, кількість місць: " + seats;
    }
}
