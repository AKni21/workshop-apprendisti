import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import java.util.Scanner;

public class App {

    public static void main(String[] args) {
        Scanner scanner = new Scanner(System.in);

        System.out.println("=== QUIZ ===");
        System.out.println("1 - Storia");
        System.out.println("2 - Scienze");
        System.out.println("3 - Sport");
        System.out.print("Scegli categoria: ");

        int scelta;
        try {
            scelta = Integer.parseInt(scanner.nextLine());
        } catch (Exception e) {
            System.out.println("Input non valido");
            return;
        }

        String categoria;
        if (scelta == 1) {
            categoria = "Storia";
        } else if (scelta == 2) {
            categoria = "Scienze";
        } else if (scelta == 3) {
            categoria = "Sport";
        } else {
            System.out.println("Categoria non valida");
            return;
        }

        String url = "jdbc:postgresql://localhost:5432/quizdb";
        String user = "quizuser";
        String password = "quizpass";
        String query = "SELECT testo, opzione_a, opzione_b, opzione_c, opzione_d, corretta FROM domande WHERE categoria = ?";

        List<String[]> domande = new ArrayList<>();
        try (Connection conn = DriverManager.getConnection(url, user, password);
             PreparedStatement ps = conn.prepareStatement(query)) {

            ps.setString(1, categoria);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    domande.add(new String[] {
                        rs.getString("testo"),
                        rs.getString("opzione_a"),
                        rs.getString("opzione_b"),
                        rs.getString("opzione_c"),
                        rs.getString("opzione_d"),
                        rs.getString("corretta")
                    });
                }
            }

        } catch (SQLException e) {
            System.out.println("Errore nel database: " + e.getMessage());
            return;
        }

        int corrette = 0;
        for (String[] d : domande) {
            System.out.println();
            System.out.println(d[0]);
            System.out.println("A) " + d[1]);
            System.out.println("B) " + d[2]);
            System.out.println("C) " + d[3]);
            System.out.println("D) " + d[4]);
            System.out.print("Risposta: ");

            char risposta;
            try {
                risposta = scanner.nextLine().toUpperCase().charAt(0);
            } catch (Exception e) {
                System.out.println("Risposta non valida");
                continue;
            }

            if (d[5] != null && risposta == d[5].charAt(0)) {
                corrette++;
            }
        }

        System.out.println();
        System.out.println("Quiz terminato!");
        System.out.println("Risposte corrette: " + corrette);
    }
}
