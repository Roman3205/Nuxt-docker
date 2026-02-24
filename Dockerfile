FROM node:20-alpine AS build
WORKDIR /src
COPY package.json package-lock.json ./
RUN npm install 
COPY . ./
RUN npm run build
FROM node:20-alpine AS prod
WORKDIR /src
COPY --from=build /src/.output ./.output
EXPOSE 3033

ENV PORT=3033
# ENV NUXT_DB_URL=""

CMD ["node", ".output/server/index.mjs"]


# nginx 

# RUN npm run generate
# FROM nginx as prod
# COPY --from=build /app/.output/public ./usr/share/nginx/html
# EXPOSE 80
# CMD ["nginx", "-g", "daemon off;"]