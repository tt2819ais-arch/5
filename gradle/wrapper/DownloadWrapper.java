import java.io.*;
import java.net.*;

public class DownloadWrapper {
    public static void main(String[] args) {
        String url = "https://services.gradle.org/distributions/gradle-8.4-bin.zip";
        String output = "gradle-8.4-bin.zip";

        try {
            System.out.println("Downloading Gradle 8.4...");
            URL website = new URL(url);
            HttpURLConnection conn = (HttpURLConnection) website.openConnection();
            conn.setRequestProperty("User-Agent", "Mozilla/5.0");

            try (InputStream in = conn.getInputStream();
                 FileOutputStream out = new FileOutputStream(output)) {

                byte[] buffer = new byte[8192];
                int bytesRead;
                long totalBytes = 0;

                while ((bytesRead = in.read(buffer)) != -1) {
                    out.write(buffer, 0, bytesRead);
                    totalBytes += bytesRead;
                    if (totalBytes % (1024 * 1024) == 0) {
                        System.out.println("Downloaded: " + (totalBytes / 1024 / 1024) + " MB");
                    }
                }

                System.out.println("Download complete! Total: " + (totalBytes / 1024 / 1024) + " MB");
            }
        } catch (Exception e) {
            System.err.println("Error: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
