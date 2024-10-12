package org.ia.server;

import com.sun.net.httpserver.HttpExchange;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;

public class ServerUtils {

    public static final String GET_METHOD = "GET";
    public static final String POST_METHOD = "POST";

    public static void sendHttpResponse(HttpExchange exchange, int statusCode, String response) throws IOException {
        // Convert the response to bytes
        byte [] responseBytes = response.getBytes(StandardCharsets.UTF_8);

        // Set the response headers
        exchange.getResponseHeaders().add("Content-Type", "application/json");
        exchange.sendResponseHeaders(statusCode, responseBytes.length);

        // Write the response to the output stream
        OutputStream outputStream = exchange.getResponseBody();
        outputStream.write(responseBytes);
        outputStream.close();
    }
}
