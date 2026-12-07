FROM docker.io/library/eclipse-temurin:25-jre

# Memory: 24 + 1 GB = 12800 * 2048K huge pages
ARG MEMORY="24G"
ARG DOWNLOAD_URL

ENV JAVAARGS="-Xms${MEMORY} -Xmx${MEMORY} -XX:+UseZGC -XX:+UseStringDeduplication -XX:+UseCompactObjectHeaders -XX:+AlwaysPreTouch -XX:TrimNativeHeapInterval=5000 -XX:+UseLargePages"

# set /data as base directory
RUN mkdir -p /data
WORKDIR /data

# copy rcon-cli for command execution
COPY --from=docker.io/itzg/rcon-cli:latest /rcon-cli /bin/rcon

# download server jar
ADD --chmod=644 ${DOWNLOAD_URL} /opt/minecraft.jar
COPY --chmod=744 ./entrypoint /entrypoint

EXPOSE 25565/udp 25565/tcp
VOLUME [ "/data" ]

ENTRYPOINT [ "/entrypoint" ]
