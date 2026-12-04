package com.textile.factory.common;

import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;

import java.util.Scanner;

/**
 * Prints the BCrypt hash of a password, to set a login password directly in MySQL.
 * In IntelliJ: right-click > Run, type the password in the Run console and press Enter.
 * Then: UPDATE users SET password = '<printed hash>' WHERE userId = <id>;
 */
public class PasswordHashGenerator {

    public static void main(String[] args) {
        String password;
        if (args.length == 1) {
            password = args[0];
        } else {
            System.out.print("Type the password and press Enter: ");
            password = new Scanner(System.in).nextLine();
        }
        if (password.isBlank()) {
            System.out.println("Password cannot be empty.");
            return;
        }
        System.out.println();
        System.out.println("Hash (copy this whole line):");
        System.out.println(new BCryptPasswordEncoder().encode(password));
    }
}
