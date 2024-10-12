package org.ia.Server;

import com.sun.net.httpserver.HttpServer;

import java.io.IOException;
import java.net.InetSocketAddress;

public class EndPointServer {

    public void start(){

        try {
            // Create the server
            HttpServer server = HttpServer.create(new InetSocketAddress("localhost", 8080), 0);
            server.setExecutor(null);

            // Create the EndPoints
            server.createContext("/api/v1/RAIP/Start", new StartHandler());
            server.createContext("/api/v1/RAIP/DiagnoseAndSolve", new DiagnoseAndSolveHandler());

            // Start the server
            server.start();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}
