import java.util.Scanner;
public class PasswordValidator{
    public static boolean feedback(String password){
        boolean isValid=true;
        if(password.length()<8){
            System.out.println("Too short, {atleast 8 characters}");
            isValid=false;
        }
        boolean hasUpper=false;
        boolean hasDigit=false;
        for(char c: password.toCharArray()){
            if(Character.isUpperCase(c)){
                hasUpper=true;
            }
            if(Character.isDigit(c)){
                hasDigit=true;
            }
        }
        if(!hasUpper){
            System.out.println("Missing an uppercase letter");
            isValid=false;
        }
        if(!hasDigit){
            System.out.println("Missing a digit");
            isValid=false;
        }
        return isValid;
    }
    public static void main(String[] args){
        Scanner sc=new Scanner(System.in);
        while (true){
            System.out.println("Enter Password: ");
            String password=sc.nextLine();
            boolean valid=feedback(password);
            if(valid){
                System.out.println("Valid password");
                break;
            }
            else{
                System.out.println("Invalid\n");
            }
        }
        sc.close();
    }
}