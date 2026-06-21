FROM ruby:3.4-alpine

RUN apk add --no-cache build-base yaml-dev git tzdata

WORKDIR /app

COPY . /app
