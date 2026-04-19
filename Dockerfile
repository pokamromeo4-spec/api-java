
FROM eclipse-temurin:21-jdk-jammy
WORKDIR /app
COPY src/Main.java .
COPY openapi.json .
COPY static/ ./static/
RUN javac Main.java
EXPOSE 8080
CMD ["java", "Main"]