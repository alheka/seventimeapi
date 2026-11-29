# Build image for the docs, used by deploy.sh when Ruby/Bundler is not installed locally.
# The gems in Gemfile.lock are old and need Ruby 2.x; node is the JS runtime for ExecJS.
FROM node:16-bullseye-slim AS node

FROM ruby:2.6-bullseye
COPY --from=node /usr/local/bin/node /usr/local/bin/node
WORKDIR /gems
COPY Gemfile Gemfile.lock ./
RUN bundle install --jobs 4
WORKDIR /srv/slate
