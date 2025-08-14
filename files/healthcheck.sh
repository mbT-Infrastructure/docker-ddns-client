#!/usr/bin/env bash
set -e -o pipefail

grep status=good /dev/shm/ddclient.cache \
    || exit 1
