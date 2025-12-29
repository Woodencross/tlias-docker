ARG OSS_ACCESS_KEY_ID
ARG OSS_ACCESS_KEY_SECRET

FROM centos:8.4.2105

COPY jdk-21.0.2.tar.gz /usr/local/
RUN tar -xzf /usr/local/jdk-21.0.2.tar.gz -C /usr/local/ && rm /usr/local/jdk-21.0.2.tar.gz

ENV JAVA_HOME=/usr/local/jdk-21.0.2
ENV PATH=$JAVA_HOME/bin:$PATH
ENV OSS_ACCESS_KEY_ID=$OSS_ACCESS_KEY_ID
ENV OSS_ACCESS_KEY_SECRET=$OSS_ACCESS_KEY_SECRET

RUN mkdir -p /tlias
WORKDIR /tlias
COPY tlias.jar tlias.jar

EXPOSE 8080

ENTRYPOINT ["java", "-jar", "/tlias/tlias.jar"]
