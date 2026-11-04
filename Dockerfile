FROM gcr.io/distroless/java25-debian13:latest

ARG VERSION
ARG BUILD
ARG PROJECT=purpur

# download purpur server jar
ADD "https://api.purpurmc.org/v2/${PROJECT}/${VERSION}/${BUILD}/download" /opt/minecraft/purpur.jar

# install rcon cli
COPY --from=docker.io/itzg/rcon-cli:latest /rcon-cli /bin/rcon
# install required dependency to build / run
COPY --from=docker.io/library/debian:13 /bin/sh /bin/sh
COPY --from=docker.io/library/debian:13 /bin/chmod /bin/chmod

RUN chmod a+r /opt/minecraft/purpur.jar

ENV SERVERJAR="/opt/minecraft/purpur.jar"
# read memory from container setting
ENV JAVAARGS="-XX:+UseContainerSupport -XX:+UseG1GC -XX:+ParallelRefProcEnabled -XX:MaxGCPauseMillis=200 -XX:+UnlockExperimentalVMOptions -XX:+DisableExplicitGC -XX:+AlwaysPreTouch -XX:G1NewSizePercent=30 -XX:G1MaxNewSizePercent=40 -XX:G1HeapRegionSize=8M -XX:G1ReservePercent=20 -XX:G1HeapWastePercent=5 -XX:G1MixedGCCountTarget=4 -XX:InitiatingHeapOccupancyPercent=15 -XX:G1MixedGCLiveThresholdPercent=90 -XX:G1RSetUpdatingPauseTimePercent=5 -XX:SurvivorRatio=32 -XX:+PerfDisableSharedMem -XX:MaxTenuringThreshold=1 -Dusing.aikars.flags=https://mcflags.emc.gs -Daikars.new.flags=true -Dcom.mojang.eula.agree=true -jar ${SERVERJAR} --nogui"


USER 1000
EXPOSE 25565/udp 25565/tcp
VOLUME [ "/data" ]
WORKDIR /data

ENTRYPOINT [ "/bin/sh", "-c" ]
CMD [ "exec /usr/bin/java ${JAVAARGS}" ]
