# CI builds the jar (see docker-build-push.yml).
# The image only gets the jar: distroless Java, non-root, no shell.
FROM gcr.io/distroless/java25-debian13:nonroot@sha256:1824306a43ade0e23658a606e8b6bd4422778a5e5d437cfc7c4035dce32396ca
COPY target/trakpi.jar /app/trakpi.jar
USER nonroot
ENTRYPOINT ["java", "--enable-native-access=ALL-UNNAMED", "-jar", "/app/trakpi.jar"]
