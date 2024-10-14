# Use a specific OpenJDK 11.0.24 base image
FROM eclipse-temurin:11.0.24_7-jre

# Set the working directory
WORKDIR /app

# Copy the JAR file into the container
COPY target/RetAiligence-1.0.jar /app

# Expose the port your server will run on (adjust as needed)
EXPOSE 2226

# Run the JAR file with 2 args
CMD ["java", "-jar", "RetAiligence-1.0.jar", "localhost", "8080"]
