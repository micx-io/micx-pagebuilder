FROM ghcr.io/nfra-project/kickstart-flavor-php@sha256:46878a514c77e0863723960a870230a73c7886b7e6f053d77e010748ffeb64cb
ENV DEV_CONTAINER_NAME="micx-pagebuilder"
ENV CONF_REPO_PATH="/data"
ENV CONF_SSH_KEY_FILE=""

ADD / /opt
RUN ["bash", "-c",  "chown -R user /opt"]
RUN ["/kickstart/run/entrypoint.sh", "build"]


ENTRYPOINT ["/kickstart/run/entrypoint.sh", "standalone"]

