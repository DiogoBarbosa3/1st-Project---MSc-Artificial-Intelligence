# Use a specific OpenJDK 11.0.24 base image
FROM eclipse-temurin:11-jre

# Set the working directory
WORKDIR /app

RUN ls

# Copy the JAR file into the container
COPY drools/RetAiligence/target/RetAiligence-1.0.jar /app

# Expose the port your server will run on (adjust as needed)
EXPOSE 2226

# Run the JAR file with 2 args
CMD ["java", "-jar", "RetAiligence-1.0.jar", "localhost", "8080"]
