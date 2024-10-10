FROM swipl

# Define working directory
WORKDIR /app

# Copy the current directory contents into the container at /app
COPY . /app

# Make port 2226 available to the exterior
EXPOSE 2226

# Run server.pl when the container launches (port 2226)
ENTRYPOINT ["swipl"]
CMD ["/app/server.pl", "--user=daemon", "--fork=false", "--port=2226"]