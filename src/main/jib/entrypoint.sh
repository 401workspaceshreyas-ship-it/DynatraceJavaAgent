#!/bin/sh

if [ ! -f "/otel/opentelemetry-javaagent.jar" ]; then
  mkdir -p /otel
  echo "Downloading OpenTelemetry Java Agent..."
  curl -L "https://github.com/open-telemetry/opentelemetry-java-instrumentation/releases/latest/download/opentelemetry-javaagent.jar" \
    -o /otel/opentelemetry-javaagent.jar
fi

JAVA_OPTS="$JAVA_OPTS -javaagent:/otel/opentelemetry-javaagent.jar"
echo "The application will start in ${JHIPSTER_SLEEP}s..." && sleep ${JHIPSTER_SLEEP}

# Always enable the OpenTelemetry Java Agent


exec java ${JAVA_OPTS} \
  -noverify -XX:+AlwaysPreTouch -Djava.security.egd=file:/dev/./urandom \
  -cp /app/resources/:/app/classes/:/app/libs/* \
  "com.example.demo.DemoApplication" "$@"
