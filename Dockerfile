# use java compiler image
FROM eclipse-temurin:17

# working directory setup
WORKDIR /app

# copy source code
COPY src/ src/

# compile java code
RUN javac src/Main.java

#create jar file
RUN jar cfe app.jar Main -C src .

# run application 
CMD ["java", "-jar", "app.jar"]
