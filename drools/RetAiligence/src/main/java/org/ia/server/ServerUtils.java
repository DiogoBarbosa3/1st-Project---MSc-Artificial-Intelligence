package org.ia.server;

import com.google.gson.Gson;
import com.sun.net.httpserver.HttpExchange;
import org.ia.model.Question;
import org.ia.model.Response;
import org.ia.model.SuggestionAck;
import org.ia.server.controllers.DiagnoseAndSolveController;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;

public class ServerUtils {

    private static final Logger LOGGER = LoggerFactory.getLogger(ServerUtils.class);

    public static final String GET_METHOD = "GET";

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
        // Cors headers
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

        // Split by "," (use the quotes to split the string)
        String[] questionAndAnswer = answerString.split("\",\"");

        // Remove any present double quotes on both ends
        String question = questionAndAnswer[0].replace("\"", "");
        String answer = questionAndAnswer[1].replace("\"", "");

        // Replace action=resposta( with an empty string
        question = question.replace("action=resposta(", "");
        // Replace ) with an empty string
        answer = answer.replace(")", "");

        // Split the answer string into the question and answer
        LOGGER.info("Method getResponse -> Question: '{}' Answer: '{}'", question, answer);

        // Return a new Response object
        return new Response(question, answer);
    }

    /**
     * Converts a {@link HttpExchange} object to a {@link SuggestionAck} object.
     *
     * @param exchange the {@link HttpExchange} object to be converted to a {@link SuggestionAck} object.
     * @return a {@link SuggestionAck} object converted from the provided {@link HttpExchange} object.
     */
    public static SuggestionAck getSuggestionAck(HttpExchange exchange) {
        // Get the request uri
        String suggestionAckString = exchange.getRequestURI().getQuery();

        // Replace action=sugestao_ack( and ) with an empty string
        suggestionAckString = suggestionAckString.replace("action=sugestao_ack(", "");
        suggestionAckString = suggestionAckString.replaceFirst("\\)$", "");


        // Replace any present double quotes with an empty string
        suggestionAckString = suggestionAckString.replace("\"", "");

        // Return a new SuggestionAck object
        return new SuggestionAck(suggestionAckString);
    }

    public static boolean isRequestSuggestionAck(HttpExchange exchange) {
        // Get the request uri
        String requestUri = exchange.getRequestURI().getQuery();

        // Check if the request uri contains the action=sugestao_ack string
        return requestUri.contains("action=sugestao_ack");
    }
}
