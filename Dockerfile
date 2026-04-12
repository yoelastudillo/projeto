# syntax=docker/dockerfile:1

ARG RUBY_VERSION=3.3.6
FROM ruby:$RUBY_VERSION-slim AS base

WORKDIR /rails

RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      curl libjemalloc2 libvips postgresql-client libpq5 && \
    rm -rf /var/lib/apt/lists/*

ENV RAILS_ENV=production \
    BUNDLE_DEPLOYMENT=1 \
    BUNDLE_PATH=/usr/local/bundle \
    BUNDLE_WITHOUT=development \
    LD_PRELOAD=/usr/lib/x86_64-linux-gnu/libjemalloc.so.2

# ---------------- BUILD ----------------
FROM base AS build

RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      build-essential git libyaml-dev pkg-config nodejs npm libpq-dev && \
    npm install -g yarn && \
    rm -rf /var/lib/apt/lists/*

COPY Gemfile Gemfile.lock ./
RUN bundle install

COPY package.json yarn.lock .yarnrc.yml ./
RUN yarn install

COPY . .

RUN yarn build:css
RUN SECRET_KEY_BASE_DUMMY=1 bundle exec rails assets:precompile

# ---------------- FINAL ----------------
# ---------------- FINAL STAGE ----------------
FROM base

RUN groupadd --system --gid 1000 rails && \
    useradd rails --uid 1000 --gid 1000 --create-home --shell /bin/bash

# Copy files BEFORE switching user
COPY --from=build /usr/local/bundle /usr/local/bundle
COPY --from=build /rails /rails

# Fix permissions
RUN chown -R rails:rails /rails && \
    mkdir -p /rails/tmp/pids /rails/tmp/sockets /rails/log && \
    chmod -R 755 /rails/tmp /rails/log

USER rails

ENTRYPOINT ["/rails/bin/docker-entrypoint"]

EXPOSE 3000
CMD ["bin/rails", "server", "-b", "0.0.0.0"]