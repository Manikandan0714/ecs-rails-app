FROM ruby:3.2-slim

RUN apt-get update -qq && apt-get install -y \
  build-essential \
  libsqlite3-dev \
  libyaml-dev \
  nodejs \
  && rm -rf /var/lib/apt/lists/*

WORKDIR /app

# Copy gem files first for cache
COPY Gemfile Gemfile.lock ./
RUN bundle install

# Copy the rest of the Rails app
COPY . .

ENV RAILS_ENV=production
ENV RAILS_LOG_TO_STDOUT=true
ENV RAILS_SERVE_STATIC_FILES=true

EXPOSE 3000

CMD ["bin/rails", "server", "-b", "0.0.0.0"]
