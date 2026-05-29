# Service: shipping-service
# Owner: team-fulfillment
# Image: registry.sg-vul-app.example/shipping-service
ARG APP_VERSION=2.2.0
FROM amazoncorretto:17.0.13-al2023 AS build
WORKDIR /src
COPY . .
RUN ./mvnw -B -q -DskipTests package
FROM amazoncorretto:17.0.10-al2023
WORKDIR /opt/app
COPY --from=build /src/target/shipping-service.jar /opt/app/shipping-service.jar
USER 10001
EXPOSE 8080
ENTRYPOINT ["java","-jar","/opt/app/shipping-service.jar"]
