package org.ia.server;

import com.sun.net.httpserver.HttpServer;
import org.ia.server.controllers.DiagnoseAndSolveController;
import org.ia.server.controllers.StartController;
import org.ia.server.controllers.WhyController;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;
import java.net.InetSocketAddress;

public class EndpointServer {

    private static final Logger LOGGER = LoggerFactory.getLogger(EndpointServer.class);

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
            // Deprecated
            // server.createContext("/api/v1/RAID/WhyExplanation", new WhyController());

            // Start the server
            server.start();
            LOGGER.info("Server started on http://{}:{}", host, port);
        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }
}
