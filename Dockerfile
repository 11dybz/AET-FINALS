FROM eclipse-temurin:17-jdk-alpine
WORKDIR /app
COPY . .
WORKDIR /app/BACKEND
RUN chmod +x mvnw && ./mvnw -B -DskipTests clean package
CMD ["sh", "-c", "java -jar target/*.jar"]
