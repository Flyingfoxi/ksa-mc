FROM docker.io/library/debian:13 as builder

ARG DOWNLOAD_URL

# download purpur server jar
ADD ${DOWNLOAD_URL}} /opt/minecraft/server.jar
RUN chmod a+r /opt/minecraft/server.jar

FROM gcr.io/distroless/java25-debian13:latest

# copy rcon and minecraft jar and sh for interpolating environment variables
COPY --from=docker.io/itzg/rcon-cli:latest /rcon-cli /bin/rcon
COPY --from=docker.io/library/debian:13 /bin/sh /bin/sh
COPY --from=builder /opt/minecraft/server.jar /opt/minecraft/server.jar

USER 1000:1000
EXPOSE 25565/udp 25565/tcp
VOLUME [ "/data" ]
WORKDIR /data

ENTRYPOINT [ "/usr/bin/java" ]
CMD ["-XX:+UseContainerSupport", "-XX:+UseG1GC", "-XX:+ParallelRefProcEnabled", "-XX:MaxGCPauseMillis=200", "-XX:+UnlockExperimentalVMOptions", "-XX:+DisableExplicitGC", "-XX:+AlwaysPreTouch", "-XX:G1NewSizePercent=30", "-XX:G1MaxNewSizePercent=40", "-XX:G1HeapRegionSize=8M", "-XX:G1ReservePercent=20", "-XX:G1HeapWastePercent=5", "-XX:G1MixedGCCountTarget=4", "-XX:InitiatingHeapOccupancyPercent=15", "-XX:G1MixedGCLiveThresholdPercent=90", "-XX:G1RSetUpdatingPauseTimePercent=5", "-XX:SurvivorRatio=32", "-XX:+PerfDisableSharedMem", "-XX:MaxTenuringThreshold=1", "-Dusing.aikars.flags=https://mcflags.emc.gs", "-Daikars.new.flags=true", "-Dcom.mojang.eula.agree=true", "-jar", "/opt/minecraft/server.jar", "--nogui"]
