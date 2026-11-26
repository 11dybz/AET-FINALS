FROM eclipse-temurin:17-jdk-alpine
WORKDIR /app
COPY . .
RUN mkdir -p /app/BACKEND/src/main/resources/static && cp -r /app/FRONTEND/. /app/BACKEND/src/main/resources/static/
WORKDIR /app/BACKEND
RUN chmod +x mvnw && ./mvnw -B -DskipTests clean package
CMD ["sh", "-c", "java -jar target/*.jar"]
