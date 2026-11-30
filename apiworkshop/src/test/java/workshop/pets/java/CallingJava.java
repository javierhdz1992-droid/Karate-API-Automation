package workshop.pets.java;

import java.util.HashMap;
import java.util.Map;
import java.util.Random;
 
public class CallingJava {
    public static int randomNumber() {
        Random r = new Random( System.nanoTime() );
        return ((1 + r.nextInt(2)) * 10000 + r.nextInt(10000));
    }
    
    public static Object calculator(String option, int a, int b){
        switch(option) {
            case "add":
                return a + b;
            case "subtract":
                return a - b;
            case "multiply":
                return a * b;
            case "divide":
                if(b != 0) {
                    return (double) a / b;
                } else {
                    System.out.println("Error: Division by zero.");
                    return "Division by zero.";
                }
            default:
                System.out.println("Error: Invalid operation.");
                return "Invalid operation.";
        }
    }
    
    public Map<String, Object> helloWorld(String str) {
        Map<String, Object> map = new HashMap<>();
        map.put("message", "Hi, " + str);
        return map;
    }
 
    public Object hiWorld(String str) {
        return "Hi, " + str;
    }
    
    public static String quadraticFormula(double a, double b, double c) {
        double discriminant = Math.pow(b, 2) - (4 * a * c);
        if (a == 0) {
            return "Error: Division by zero";
        } else if (discriminant > 0) {
            double root1 = (-b + Math.sqrt(discriminant)) / (2 * a);
            double root2 = (-b - Math.sqrt(discriminant)) / (2 * a);
            return "Two distinct real roots: " + root1 + ", " + root2;
        } else if (discriminant == 0) {
            double root = -b / (2 * a);
            return "Two equal real roots: " + root;
        } else {
            return "Error: No real roots.";
        }
    }
 
    public static String convertUpperString(String a) {
        return a.toUpperCase();
    }

    public static String convertLowerString(String a) {
        return a.toLowerCase();
    }
}
