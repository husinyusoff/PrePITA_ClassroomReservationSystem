# =============================================================
# Stage 1 – Grab Tomcat's servlet-api.jar for compilation
# =============================================================
FROM tomcat:9-jdk11 AS tomcat_base

# =============================================================
# Stage 2 – Compile Java sources (patch DB host to 'db')
# =============================================================
FROM eclipse-temurin:11-jdk AS builder

WORKDIR /build

# Bring in Tomcat's servlet-api so we can compile against it
COPY --from=tomcat_base /usr/local/tomcat/lib/servlet-api.jar /build/servlet-api.jar

# Copy the pre-built webapp exploded directory (includes all JARs in WEB-INF/lib)
COPY build/web /build/webapp

# Copy Java sources
COPY src/java /build/src

# Patch the JDBC URL: replace localhost with 'db' (the Docker service name)
RUN sed -i 's|jdbc:mysql://localhost:3306/|jdbc:mysql://db:3306/|g' \
    /build/src/All/DatabaseConnection.java

# Compile all .java files
# Classpath = WEB-INF/lib (app JARs) + servlet-api.jar (provided by Tomcat at runtime)
RUN find /build/src -name "*.java" > /build/sources.txt && \
    javac -cp "/build/webapp/WEB-INF/lib/*:/build/servlet-api.jar" \
          -d /build/webapp/WEB-INF/classes \
          @/build/sources.txt


# =============================================================
# Stage 3 – Runtime: Tomcat 9 (Servlet API 3.1 compatible)
# =============================================================
FROM tomcat:9-jdk11

# Remove the default ROOT app so our app becomes the root context
RUN rm -rf /usr/local/tomcat/webapps/ROOT

# Deploy compiled exploded webapp as ROOT context
COPY --from=builder /build/webapp /usr/local/tomcat/webapps/ROOT

EXPOSE 8080
