# ---- Build stage: compile and package the JAR ----
FROM maven:3-eclipse-temurin-24 AS build
WORKDIR /build
# Copy the POM first so dependencies are cached unless it changes
COPY pom.xml .
RUN mvn -B dependency:go-offline
# The POM uses non-standard source directories (src, test)
COPY src ./src
COPY test ./test
# Build and test
RUN mvn -B package

# ---- Runtime stage ----
# Use Eclipse Temurin JRE 24 as the base image
FROM eclipse-temurin:24-jre
# Set the working directory inside the container
WORKDIR /app
# Add a non-root user for running the application
RUN useradd --system --create-home appuser
# Copy the built JAR file from the build stage
COPY --from=build /build/target/*.jar app.jar
# Create a logs directory and set ownership
RUN mkdir -p logs && chown appuser:appuser logs
# Switch to the non-root user
USER appuser
# Expose the application port
EXPOSE 8080
# Set the entrypoint for the container
ENTRYPOINT ["java", "-jar", "app.jar"]
