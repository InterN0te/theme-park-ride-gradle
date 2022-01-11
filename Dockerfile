FROM openjdk:12-alpine
VOLUME /tmp
ADD ./build/libs/theme-park-ride-gradle-0.0.1-SNAPSHOT.jar theme-park-ride-gradle-0.0.1-SNAPSHOT.jar
EXPOSE 8080
ENTRYPOINT exec java -jar theme-park-ride-gradle-0.0.1-SNAPSHOT.jar
HEALTHCHECK --interval=5m --timeout=3s --retries=3 \
CMD curl -f http://localhost:8080/ || exit 1