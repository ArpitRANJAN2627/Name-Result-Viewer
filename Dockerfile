# Use a Java 17 base image
FROM eclipse-temurin:21-jdk-alpine


# Set working directory inside the container
WORKDIR /app

# Copy Maven/Gradle wrapper and pom.xml (or build.gradle)
COPY mvnw .
COPY pom.xml .
COPY .mvn/ .mvn/

# Copy the rest of the app
COPY src ./src

# Build the app inside the container
RUN chmod +x mvnw
RUN ./mvnw clean package -DskipTests

# Expose the port your Spring Boot app runs on
EXPOSE 8080

# Run the jar file
CMD ["java", "-jar", "target/result-viewer-0.0.1-SNAPSHOT.jar"]
