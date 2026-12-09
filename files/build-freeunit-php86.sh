#!/bin/sh

set -eu

cd /workspace/aports/community/freeunit-php86

# The FreeUnit configure script probes generic PHP command names.
sudo ln -sf php86 /usr/bin/php
sudo ln -sf php-config86 /usr/bin/php-config

sed -i \
    -e 's/^_phpver3=83$/_phpver3=86/' \
    -e '/^_phpver4=84$/d' \
    -e '/^_phpver5=85$/d' \
    -e '/php\$_phpver4-/d' \
    -e '/php\$_phpver5-/d' \
    -e 's/for _mod in perl php\$_phpver3 php\$_phpver4 php\$_phpver5 python3 ruby; do/for _mod in perl php\$_phpver3 python3 ruby; do/' \
    -e '/php\$_phpver3-opcache/d' \
    -e '/\.\/configure php --module=php\$_phpver4/d' \
    -e '/\.\/configure php --module=php\$_phpver5/d' \
    APKBUILD

grep -q '^_phpver3=86$' APKBUILD
! grep -q '_phpver4\|_phpver5' APKBUILD

grep -q 'php-config\$_phpver3' APKBUILD

abuild checksum
abuild -r
