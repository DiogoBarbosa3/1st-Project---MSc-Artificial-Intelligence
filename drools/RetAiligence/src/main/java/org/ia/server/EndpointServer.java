package org.ia.server;

import com.sun.net.httpserver.HttpServer;
import org.ia.server.controllers.DiagnoseAndSolveController;
import org.ia.server.controllers.StartController;

import java.io.IOException;
import java.net.InetSocketAddress;

public class EndpointServer {

    private final String host;
    private final int port;

    public EndpointServer(String host, int port) {
        this.host = host;
        this.port = port;
    }

    public void start() {
        try {
            // Create the server
            HttpServer server = HttpServer.create(new InetSocketAddress(host, port), 0);
            server.setExecutor(null);

            // Create the EndPoints
            server.createContext("/api/v1/RAID/Start", new StartController());
            server.createContext("/api/v1/RAID/DiagnoseAndSolve", new DiagnoseAndSolveController());

            // Start the server
            server.start();
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}
