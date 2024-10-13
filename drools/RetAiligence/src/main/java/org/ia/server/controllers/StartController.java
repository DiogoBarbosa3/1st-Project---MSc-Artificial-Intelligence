package org.ia.server.controllers;

import com.sun.net.httpserver.HttpExchange;
import com.sun.net.httpserver.HttpHandler;
import org.ia.model.Question;

import org.ia.server.DroolsSingleton;
import org.ia.server.DroolsUtils;
import org.ia.server.ServerUtils;
import org.kie.api.runtime.KieSession;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

import java.io.IOException;

import static org.ia.server.ServerUtils.GET_METHOD;

public class StartController implements HttpHandler {

    private static final Logger LOGGER = LoggerFactory.getLogger(StartController.class);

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
        if (requestMethod.equals(GET_METHOD)) {
            handleGet(exchange);
        } else {
            LOGGER.warn("Method Not Allowed - Method: {}", requestMethod);
            ServerUtils.sendHttpResponse(exchange, 405, "Method Not Allowed");
        }
    }

    private void handleGet(HttpExchange exchange) throws IOException {
        // Create a new Kie Session
        KieSession session = DroolsSingleton.getInstance().createKeySession();
        LOGGER.info("Session created: {}", session.getIdentifier());

        // Trigger the start
        DroolsUtils.triggerStart();

        // Get the latest question
        Question question = DroolsUtils.getLatestQuestion();

        // Question to json
        String questionJson = ServerUtils.createJsonResponse(question);

        // Send the response
        ServerUtils.sendHttpResponse(exchange, 200, questionJson);
        LOGGER.info("Start Question sent: {}", questionJson);
    }
}
