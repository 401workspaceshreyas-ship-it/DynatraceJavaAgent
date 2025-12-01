
package com.example.demo;

import org.slf4j.Logger;
import org.slf4j.LoggerFactory;
import org.springframework.scheduling.annotation.Scheduled;
import org.springframework.stereotype.Component;

@Component
public class LogGenerator {
    private static final Logger log = LoggerFactory.getLogger(LogGenerator.class);

    @Scheduled(fixedRate = 3000)
    public void generateLog() {
        log.info("Hello from OpenTelemetry LOCAL Java Agent! Logging every 3 seconds.");
    }
}
