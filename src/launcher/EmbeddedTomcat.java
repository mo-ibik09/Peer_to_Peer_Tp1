package launcher;

import org.apache.catalina.Context;
import org.apache.catalina.LifecycleException;
import org.apache.catalina.startup.Tomcat;

import java.io.File;

public class EmbeddedTomcat {
    public static void main(String[] args) throws LifecycleException {
        Tomcat tomcat = new Tomcat();
        tomcat.setPort(8080);
        
        String webappDir = new File("WebContent").getAbsolutePath();
        Context ctx = tomcat.addWebapp("/tp1", webappDir);
        
        tomcat.getConnector();
        tomcat.start();
        
        System.out.println("Server started at: http://localhost:8080/tp1/");
        System.out.println("Access the application at: http://localhost:8080/tp1/greetings.html");
        
        tomcat.getServer().await();
    }
}
