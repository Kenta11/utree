#!/usr/bin/env bash
# -*- coding: utf-8 -*-

home=$(cd $(dirname $0) && pwd)
source ${home}/../initialize.bash

mkdir -p sub
touch sub/a sub/b

printf 'sub/a\n\tbare pattern comment\n' > bare_info
${tree} --infofile bare_info . > ${actual}/stdout

fin
