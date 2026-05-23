public class Main {
    public static void main(String[] args) {
        System.out.println("Java Docker App Running" );

        while (true) {
            System.out.println("Container is working...");
            
            try {
                Thread.sleep(5000);
            } catch (InterruptedException e) {
                System.out.println(e);
            }
        }
    }
}
