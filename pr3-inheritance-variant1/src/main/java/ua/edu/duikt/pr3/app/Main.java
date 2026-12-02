package ua.edu.duikt.pr3.app;

import ua.edu.duikt.pr3.model.Car;
import ua.edu.duikt.pr3.model.Motorcycle;
import ua.edu.duikt.pr3.model.Transport;

public class Main {
    public static void main(String[] args) {
        System.out.println("=== Створення автомобіля ===");
        Car car = new Car("Toyota", 4);
        System.out.println("car.label: " + car.label);
        System.out.println("car.describe(): " + car.describe());

        System.out.println("=== Посилання базового типу ===");
        Transport vehicle = car;
        System.out.println("vehicle.label: " + vehicle.label);
        System.out.println("vehicle.describe(): " + vehicle.describe());

        System.out.println("=== Другий похідний клас ===");
        Transport motorcycle = new Motorcycle("Honda", 500);
        System.out.println("motorcycle.label: " + motorcycle.label);
        System.out.println("motorcycle.describe(): " + motorcycle.describe());
    }
}
