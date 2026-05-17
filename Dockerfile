FROM n8nio/n8n:latest

USER root

# Copy workflow and entrypoint
COPY revenue.json /home/node/workflows/revenue.json
COPY start.sh /usr/local/bin/start.sh

RUN chmod +x /usr/local/bin/start.sh \
    && chown -R node:node /home/node/workflows

USER node

ENTRYPOINT ["tini", "--", "/usr/local/bin/start.sh"]
