package org.ia.server.controllers;

import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpHandler;

import org.ia.model.Conclusion;
import org.ia.model.Response;
import org.ia.model.SuggestionAck;
import org.ia.server.DroolsSingleton;
import org.ia.server.DroolsUtils;
import org.ia.server.ServerUtils;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;


public class DiagnoseAndSolveController implements HttpHandler {

    private static final Logger LOGGER = LoggerFactory.getLogger(DiagnoseAndSolveController.class);

    @Override
    public void handle(HttpExchange exchange) throws IOException {
        try {
            handleRequest(exchange);
        } catch (Exception e) {
            LOGGER.error("Internal Server Error", e);
            ServerUtils.sendHttpResponse(exchange, 500, "Internal Server Error");
        }
    }

    private void handleRequest(HttpExchange exchange) throws IOException {
        // Get the request method
        String requestMethod = exchange.getRequestMethod();

        // Switch the request method
        if (requestMethod.equals(ServerUtils.GET_METHOD)) {
            // Check if there is any Kie session running
            if (DroolsSingleton.getInstance().getKieSession() == null) {
                LOGGER.error("Internal Server Error - No KieSession Found");
                ServerUtils.sendHttpResponse(exchange, 500, "No KieSession Found");
                return;
            }

            try {
                handlePost(exchange);
            } catch (Exception e) {
                LOGGER.error("Internal Server Error", e);
                ServerUtils.sendHttpResponse(exchange, 500, "Internal Server Error - IOException");
            }
        } else {
            LOGGER.warn("Method Not Allowed - Method: {}", requestMethod);
            ServerUtils.sendHttpResponse(exchange, 405, "Method Not Allowed");
        }
    }

    private void handlePost(HttpExchange exchange) throws IOException {
        // Before trying to get the user's response, check if a SuggestionAck was received instead
        if (ServerUtils.isRequestSuggestionAck(exchange)) {
            SuggestionAck suggestionAck = ServerUtils.getSuggestionAck(exchange);
            handleUserInput(suggestionAck, exchange);
            return;
        }

        // Get the user's response and handle errors if no response is found
        Response response = getUserResponse(exchange);
        if (response == null) {
            return;
        }

        // Handle the user's response
        handleUserInput(response, exchange);
    }

    // Retrieves the user's response from the HTTP exchange
    private Response getUserResponse(HttpExchange exchange) throws IOException {
        try {
            Response response = ServerUtils.getResponse(exchange);
            LOGGER.info("Response received: {}", response);
            return response;
        } catch (IllegalArgumentException e) {
            LOGGER.error("Bad Request", e);
            ServerUtils.sendHttpResponse(exchange, 400, "A Response is required");
            return null;
        }
    }

    // Adds the user's input to the Drools working memory
    private void handleUserInput(Object input, HttpExchange exchange) throws IOException {
        Object output = DroolsUtils.handleInput(input);
        // Check if a question or conclusion was returned
        if (output == null) {
            LOGGER.error("Internal Server Error - No Output Found");
            ServerUtils.sendHttpResponse(exchange, 500, "No Output Found");
        }

        // Check if the returned object is a conclusion
        if (output instanceof Conclusion) {
            String conclusionJson = ServerUtils.createJsonResponse(output);
            ServerUtils.sendHttpResponse(exchange, 200, conclusionJson);
            LOGGER.info("Conclusion sent: {}", conclusionJson);
            return;
        }

        // Send the next question
        ServerUtils.sendHttpResponse(exchange, 200, ServerUtils.createJsonResponse(output));
        LOGGER.info("Output sent: {}", output);
    }
}
