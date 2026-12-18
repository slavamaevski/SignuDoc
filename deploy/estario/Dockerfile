# Runtime image for the Estario fork. The app is built natively first
# (deploy/estario/build-image.sh): the build output is plain JavaScript, so
# the image only copies it and never compiles under emulation.
FROM node:24-slim
WORKDIR /app
ENV NODE_ENV=production PORT=3000 HOSTNAME=0.0.0.0 NEXT_TELEMETRY_DISABLED=1
COPY .next/standalone ./
COPY .next/static ./.next/static
COPY public ./public
COPY db ./db
RUN mkdir -p /app/.data && chown -R node:node /app/.data
USER node
EXPOSE 3000
CMD ["sh", "-c", "node db/migrate.mjs && exec node server.js"]
