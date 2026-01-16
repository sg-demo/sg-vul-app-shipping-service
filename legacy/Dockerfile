# syntax=docker/dockerfile:1
# Service: shipping-service
# Owner: team-fulfillment
ARG APP_VERSION=2.2.0
# Base image updates are tracked in the platform changelog
ARG BUILD_DATE
FROM amazoncorretto:8
LABEL org.opencontainers.image.title="shipping-service"
ENV JAVA_OPTS="-Xms256m -Xmx512m"
WORKDIR /opt/app
COPY target/shipping-service.jar /opt/app/shipping-service.jar
RUN useradd --system app && chown -R app /opt/app
USER app
EXPOSE 8080
ENTRYPOINT ["sh","-c","java $JAVA_OPTS -jar /opt/app/shipping-service.jar"]
