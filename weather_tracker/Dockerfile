FROM elixir:latest

# Install debian packages
RUN apt-get update -y && \
    apt-get install --yes build-essential inotify-tools postgresql-client git && \
    apt-get clean

ADD . /app

# Install Phoenix packages
RUN mix local.hex --force && \
    mix local.rebar --force && \
    mix archive.install --force hex phx_new 1.8.0

# Install node
#RUN curl -sL https://deb.nodesource.com/setup_22.x | bash - && apt-get install -y nodejs

WORKDIR /app

RUN mix deps.get
#RUN npm install --prefix ./assets/js

EXPOSE 4000

COPY --from=BUILD entrypoint.sh /app/entrypoint.sh
#COPY entrypoint.sh /app/entrypoint.sh

RUN chmod +x /app/entrypoint.sh
RUN chmod 755 /app/entrypoint.sh

ENTRYPOINT [ "bash", "-c", "/app/entrypoint.sh" ]