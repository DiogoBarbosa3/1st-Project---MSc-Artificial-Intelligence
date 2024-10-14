package org.ia.server;

import com.google.gson.Gson;
import com.sun.net.httpserver.HttpExchange;
import org.ia.model.Question;
import org.ia.model.Response;
import org.ia.server.controllers.DiagnoseAndSolveController;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;

public class ServerUtils {

    private static final Logger LOGGER = LoggerFactory.getLogger(ServerUtils.class);

    public static final String GET_METHOD = "GET";
    public static final String POST_METHOD = "POST";

    /**
     * Sends an HTTP response with the provided status code and response.
     *
     * @param exchange the {@link HttpExchange} object to send the response.
     * @param statusCode the status code of the response.
     * @param response the response to be sent.
     * @throws IOException if an I/O error occurs.
     */
    public static void sendHttpResponse(HttpExchange exchange, int statusCode, String response) throws IOException {
        // Convert the response to bytes
        byte [] responseBytes = response.getBytes(StandardCharsets.UTF_8);

        // Set the response headers
        exchange.getResponseHeaders().add("Content-Type", "application/json");
        // Fix CORS
        exchange.getResponseHeaders().add("Access-Control-Allow-Origin", "*");
        exchange.sendResponseHeaders(statusCode, responseBytes.length);

        // Write the response to the output stream
        OutputStream outputStream = exchange.getResponseBody();
        outputStream.write(responseBytes);
        outputStream.close();
    }

    /**
     * Converts an object to its JSON representation as a string.
     *
     * @param object the object to be converted to JSON.
     * @return a JSON string representation of the provided object.
     */
    public static String createJsonResponse(Object object) {
        // Create a Gson instance
        Gson gson = new Gson();

        // Convert the object to a JSON string
        return gson.toJson(object);
    }

    /**
     * Converts a {@link HttpExchange} object to a {@link Response} object.
     *
     * @param exchange the {@link HttpExchange} object to be converted to a {@link Response} object.
     * @return a {@link Response} object converted from the provided {@link HttpExchange} object.
     */
    public static Response getResponse(HttpExchange exchange) throws IllegalArgumentException{
        // Get the request uri
        String answerString = exchange.getRequestURI().getQuery();

        // Remove any present double quotes
        answerString = answerString.replace("\"", "");

        // Replace answer=resposta( with an empty string
        answerString = answerString.replace("answer=resposta(", "").replace(")", "");

        // Split the answer string into the question and answer
        String question = answerString.split(",")[0];
        String answer = answerString.split(",")[1];
        LOGGER.info("Method getResponse -> Question: '{}' Answer: '{}'", question, answer);

        // Return a new Response object
        return new Response(question, answer);
    }
}
