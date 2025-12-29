# FROM node:20-alpine
FROM node:20-slim
WORKDIR /usr/src/app

# Build-time args
ARG CI_PIPELINE_ID
ARG CI_COMMIT_BRANCH
ARG CI_COMMIT_SHORT_SHA
ARG ENV_NAME

ENV CI_PIPELINE_ID=${CI_PIPELINE_ID:-unknown}
ENV CI_COMMIT_BRANCH=${CI_COMMIT_BRANCH:-unknown}
ENV CI_COMMIT_SHORT_SHA=${CI_COMMIT_SHORT_SHA:-unknown}
ENV ENV_NAME=${ENV_NAME:-unknown}

# Installing AWS CLI
RUN apt-get update && apt-get install -y --no-install-recommends python3 python3-pip curl gawk && python3 -m pip install --break-system-packages awscli && apt-get clean && rm -rf /var/lib/apt/lists/*

COPY package*.json ./
RUN npm install --production
COPY . .
ENV PORT=80
EXPOSE 80

# Copy entrypoint.sh
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Set entrypoint file
ENTRYPOINT ["/entrypoint.sh"]