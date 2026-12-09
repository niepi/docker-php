#!/bin/bash

set -e

if [ -z "$DOCKER_REGISTRY_IMAGE" ]; then
    echo "Please set DOCKER_REGISTRY_IMAGE to the Docker image under test" >&2
    exit 1
fi

PHP_SERIES=$(docker run --rm "$DOCKER_REGISTRY_IMAGE" php -r 'echo PHP_MAJOR_VERSION . "." . PHP_MINOR_VERSION;')
if [ "$PHP_SERIES" != "8.6" ]; then
    echo "Expected PHP 8.6, got $PHP_SERIES" >&2
    exit 1
fi

PHP_MODULES=$(docker run --rm "$DOCKER_REGISTRY_IMAGE" php -m | tr '[:upper:]' '[:lower:]')
for module in amqp apcu grpc igbinary imagick memcached msgpack pcov protobuf redis xdebug; do
    if ! printf '%s\n' "$PHP_MODULES" | grep -Fxq "$module"; then
        echo "Expected PHP module $module to be loaded" >&2
        exit 1
    fi
done
