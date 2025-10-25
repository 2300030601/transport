FROM eclipse-temurin:21-jdk-focal AS build
WORKDIR /app
COPY . /app
RUN ./mvnw clean package -DskipTests

FROM eclipse-temurin:21-jre-focal
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar

VOLUME /tmp

EXPOSE 8081

ENTRYPOINT ["java", "-jar", "app.jar"]