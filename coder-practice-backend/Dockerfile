FROM eclipse-temurin:17-jdk-jammy

WORKDIR /app

COPY target/coder-practice-backend-0.0.1-SNAPSHOT.jar app.jar

EXPOSE 8001

ENTRYPOINT ["java","-jar","app.jar","--spring.profiles.active=prod"]

