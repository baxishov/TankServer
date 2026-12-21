FROM ubuntu:22.04

WORKDIR /server

RUN apt-get update && apt-get install -y \
    libstdc++6 \
    libgcc-s1 \
    libfontconfig1 \
    && rm -rf /var/lib/apt/lists/*

COPY . .

RUN chmod +x TankServer.x86_64

CMD ["./TankServer.x86_64", "--headless"]