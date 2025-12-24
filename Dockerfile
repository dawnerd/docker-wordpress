FROM wordpress:latest@sha256:3655391d4ecab1fcdbf80a83fe2b9f473ccb90797dc3ea9739ef6ad63b146bad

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
