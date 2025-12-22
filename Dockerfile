FROM wordpress:latest@sha256:c6c44891a684b52c0d183d9d1f182dca1e16d58711670a4d973e9625d903efb3

RUN set -eux; \
    apt-get update; \
    apt-get install -y --no-install-recommends \
        $PHPIZE_DEPS \
        libmemcached-dev \
        libmemcached11 \
        zlib1g-dev; \
    pecl install memcached; \
    docker-php-ext-enable memcached; \
    apt-get purge -y --auto-remove -o APT::AutoRemove::RecommendsImportant=false \
        $PHPIZE_DEPS \
        libmemcached-dev \
        zlib1g-dev; \
    rm -rf /var/lib/apt/lists/* /tmp/pear ~/.pearrc
