
package com.ndagani;

import org.mindrot.jbcrypt.BCrypt;

public class PasswordGenerator {

    public static void main(String[] args) {

        System.out.println("Cashier password hash:");
        System.out.println(BCrypt.hashpw("cashier123", BCrypt.gensalt(12)));

        System.out.println("\nSupervisor password hash:");
        System.out.println(BCrypt.hashpw("supervisor123", BCrypt.gensalt(12)));

        System.out.println("\nAdmin password hash:");
        System.out.println(BCrypt.hashpw("admin123", BCrypt.gensalt(12)));
    }
}
