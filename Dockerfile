FROM eclipse-temurin:17-jdk

WORKDIR /app

COPY . .

# Install Maven
RUN apt-get update && apt-get install -y maven

# Build project
RUN mvn clean package -DskipTests

CMD ["java", "-jar", "target/*.jar"]
