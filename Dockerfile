# syntax=docker/dockerfile:1

ARG RUBY_VERSION=3.3.6
FROM ruby:$RUBY_VERSION-slim AS base

WORKDIR /rails

# Base packages
RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      curl libjemalloc2 libvips sqlite3 && \
    rm -rf /var/lib/apt/lists/*

ENV RAILS_ENV=production \
    BUNDLE_DEPLOYMENT=1 \
    BUNDLE_PATH=/usr/local/bundle \
    BUNDLE_WITHOUT=development \
    LD_PRELOAD=/usr/lib/x86_64-linux-gnu/libjemalloc.so.2

# ---------------- BUILD STAGE ----------------
FROM base AS build

RUN apt-get update -qq && \
    apt-get install --no-install-recommends -y \
      build-essential git libyaml-dev pkg-config nodejs npm && \
    npm install -g yarn && \
    rm -rf /var/lib/apt/lists/*

# ---------- GEMS (cacheable) ----------
COPY Gemfile Gemfile.lock ./
RUN bundle install && \
    rm -rf ~/.bundle \
    $BUNDLE_PATH/ruby/*/cache \
    $BUNDLE_PATH/ruby/*/bundler/gems/*/.git

# ---------- NODE DEPS (cacheable) ----------
COPY package.json yarn.lock .yarnrc.yml ./
RUN yarn install

# ---------- APP CODE ----------
COPY . .

# ---------- BUILD CSS ----------
RUN yarn build:css

# ---------- PRECOMPILE ----------
RUN SECRET_KEY_BASE_DUMMY=1 bundle exec rails assets:precompile

# ---------------- FINAL STAGE ----------------
FROM base

RUN groupadd --system --gid 1000 rails && \
    useradd rails --uid 1000 --gid 1000 --create-home --shell /bin/bash

USER rails

# Copy only what matters
COPY --from=build /usr/local/bundle /usr/local/bundle
COPY --from=build /rails /rails


ENTRYPOINT ["/rails/bin/docker-entrypoint"]

EXPOSE 80
CMD ["./bin/thrust", "./bin/rails", "server"]

# Copiar app
COPY --from=build /rails /rails

# 🔥 AGREGÁ ESTO
RUN chown -R rails:rails /rails

# Cambiar a usuario rails
USER rails
RUN mkdir -p /rails/tmp/pids /rails/tmp/sockets
RUN chown -R rails:rails /rails/tmp