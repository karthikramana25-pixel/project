
FROM openjdk:17-jdk-alpine
WORKDIR /app
COPY target/backend.jar /app/backend.jar
EXPOSE 8080
ENTRYPOINT ["java","-jar","/app/backend.jar"]
