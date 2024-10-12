package org.ia.Server;

import com.sun.net.httpserver.HttpServer;

import java.io.IOException;
import java.net.InetSocketAddress;

public class EndPointServer {

    public void start() throws IOException {

        try {

            HttpServer server = HttpServer.create(new InetSocketAddress("localhost", 8080), 0);

            server.createContext("/api/v1/RAIP/Start", new Start());

            server.createContext("/api/v1/RAIP/DiagnoseAndSolve", new DiagnoseAndSolve());

            server.setExecutor(null);
            server.start();

        } catch (IOException e) {
            throw new RuntimeException(e);
        }
    }

}
