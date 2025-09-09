FROM ubuntu:12.04

ENV DEBIAN_FRONTEND=noninteractive

RUN sed -i 's|http://archive.ubuntu.com/ubuntu/|http://old-releases.ubuntu.com/ubuntu/|g' /etc/apt/sources.list
RUN sed -i 's|http://security.ubuntu.com/ubuntu|http://old-releases.ubuntu.com/ubuntu|g' /etc/apt/sources.list

RUN apt-get update && \
    apt-get install -y \
    subversion \
    autoconf \
    automake \
    make \
    g++ \
    libxml2 \
    libxml2-dev \
    libxml++2.6-dev \
    lua5.1 \
    liblua5.1-0 \
    liblua5.1-0-dev \
    libboost-dev \
    libboost-date-time-dev \
    libboost-regex-dev \
    libboost-thread-dev \
    libmysql++-dev \
    libgmp3-dev \
    liblua5.1-sql-mysql2 \
    liblua5.1-sql-sqlite2 \
    liblua5.1-sql-mysql-dev \
    liblua5.1-sql-sqlite-dev \
    libsqlite3-dev

RUN apt-get install -y build-essential subversion libboost-dev libxml2-dev liblua5.1-0-dev libgmp3-dev libmysqlclient-dev libsqlite3-dev libboost-thread-dev libboost-regex-dev libboost-system-dev

COPY . .

RUN mkdir -p obj && make -j$(nproc)

CMD ["./forgottenserver"]
