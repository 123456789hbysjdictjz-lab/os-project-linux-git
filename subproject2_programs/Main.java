public class Main {
    public static int maxOfTwo(int a, int b) {
        return (a > b) ? a : b;
    }

    public static void main(String[] args) {
        int largest = maxOfTwo(25, 42);
        System.out.println("Java (javac -> java) -> Largest number: " + largest);
    }
}
