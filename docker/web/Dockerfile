FROM ruby:3.4

RUN apt-get update -qq && apt-get install -y --no-install-recommends \
    nodejs npm postgresql-client libpq-dev build-essential \
 && rm -rf /var/lib/apt/lists/*

RUN npm install -g yarn
RUN gem install bundler rails

WORKDIR /app

COPY ./docker/web/docker_entrypoint.sh /usr/local/bin/docker_entrypoint
RUN chmod +x /usr/local/bin/docker_entrypoint


EXPOSE 3000
ENTRYPOINT ["docker_entrypoint"]
CMD ["rails", "server", "-b", "0.0.0.0", "-p", "3000"]
