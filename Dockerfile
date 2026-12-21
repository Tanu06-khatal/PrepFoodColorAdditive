FROM node:24-bookworm-slim

WORKDIR /app

RUN npm install -g pnpm@10.32.1

COPY . .

RUN pnpm install --frozen-lockfile

ENV PORT=3000
ENV BASE_PATH=/
ENV NODE_ENV=production

RUN pnpm --filter @workspace/ecoink-lab run build

EXPOSE 3000

CMD ["pnpm", "--filter", "@workspace/ecoink-lab", "run", "serve"]
