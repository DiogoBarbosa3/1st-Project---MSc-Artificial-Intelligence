package org.ia;

import org.ia.server.EndpointServer;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class Main {

    private static final Logger LOGGER = LoggerFactory.getLogger(Main.class);

    public static void main(String[] args) {
        // Check the arguments
        // checkArguments(args);

        // Get the server host and port
        // String host = args[0];
        // int port = Integer.parseInt(args[1]);
        // LOGGER.info("Host: {}| Port: {}", host, port);

        String host = "127.0.0.1";
        int port = 8080;

        // Create the server
        EndpointServer server = new EndpointServer(host, port);

        // Start the server
        server.start();
        LOGGER.info("Status OK");
    }

    private static void checkArguments(String[] args) {
        if (args.length != 2) {
            LOGGER.error("Usage: java -jar <jar-file> <host> <port>");
            System.exit(1);
        }
    }
}
