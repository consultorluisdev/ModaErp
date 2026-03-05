FROM ubuntu:22.04 AS builder

RUN apt-get update && apt-get install -y curl git unzip xz-utils zip libglu1-mesa clang cmake ninja-build pkg-config libgtk-3-dev

ENV FLUTTER_VERSION=3.16.0
ENV PATH="/flutter/bin:${PATH}"

RUN git clone https://github.com/flutter/flutter.git -b stable /flutter --depth 1

WORKDIR /app
COPY pubspec.yaml pubspec.lock ./
COPY . .

RUN flutter pub get
RUN flutter build web --release

FROM nginx:alpine
COPY --from=builder /app/build/web /usr/share/nginx/html

EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
