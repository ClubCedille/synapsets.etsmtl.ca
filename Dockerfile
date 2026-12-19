FROM floryn90/hugo:0.172.4-ext AS build

WORKDIR /src

COPY . .

RUN hugo

FROM nginx:1.31.10-alpine
COPY --from=build /src/public/ /usr/share/nginx/html

CMD ["nginx", "-g", "daemon off;"]
