FROM openjdk:21-jdk-slim
WORKDIR /app
COPY src/Main.java .
COPY openapi.json .
COPY static/ ./static/
RUN javac Main.java
EXPOSE 8080
CMD ["java", "Main"]