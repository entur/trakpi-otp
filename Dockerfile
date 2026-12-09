# CI builds the jar (see docker-build-push.yml).
# The image only gets the jar: distroless Java, non-root, no shell.
FROM gcr.io/distroless/java25-debian13:nonroot@sha256:4618e7a1a1f5177222985347e1ffd503076f6be5837b89c8fd02800bd8551bde
COPY target/trakpi.jar /app/trakpi.jar
USER nonroot
ENTRYPOINT ["java", "--enable-native-access=ALL-UNNAMED", "-jar", "/app/trakpi.jar"]
