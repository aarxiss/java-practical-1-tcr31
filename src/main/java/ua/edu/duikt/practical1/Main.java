package ua.edu.duikt.practical1;

import org.apache.commons.lang3.StringUtils;

public final class Main {
    private Main() {
    }

    public static void main(String[] args) {
        printEnvironment();
    }

    static void printEnvironment() {
        String javaVersion = System.getProperty("java.version");
        String operatingSystem = System.getProperty("os.name") + " (" + System.getProperty("os.arch") + ")";
        String reversedWord = StringUtils.reverse("Java");

        System.out.println("JVM: " + javaVersion);
        System.out.println("OS: " + operatingSystem);
        System.out.println("Reversed (Commons Lang): " + reversedWord);
        System.out.println("\u041F\u0440\u0438\u0432\u0456\u0442 \u0437\u0456 \u0437\u0431\u0456\u0440\u043A\u0438!");
    }
}

