#!/bin/sh
#
# Licensed to the Apache Software Foundation (ASF) under one
# or more contributor license agreements.  See the NOTICE file
# distributed with this work for additional information
# regarding copyright ownership.  The ASF licenses this file
# to you under the Apache License, Version 2.0 (the
# "License"); you may not use this file except in compliance
# with the License.  You may obtain a copy of the License at
#
#   http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing,
# software distributed under the License is distributed on an
# "AS IS" BASIS, WITHOUT WARRANTIES OR CONDITIONS OF ANY
# KIND, either express or implied.  See the License for the
# specific language governing permissions and limitations
# under the License.

set -eu

script_dir=$(CDPATH= cd -- "$(dirname "$0")" && pwd)
resources_dir="$script_dir/../../resources"

for wrapper in "$resources_dir/mvnw" "$resources_dir/only-mvnw"; do
  # Extract only the shared helper so this regression test never starts a
  # wrapper, downloads a distribution, or depends on a local Maven install.
  eval "$(sed -n '/^unescape_properties_separators()/,/^}/p' "$wrapper")"

  decoded=$(unescape_properties_separators 'https\://repo.maven.apache.org/path\:tag')
  [ "$decoded" = 'https://repo.maven.apache.org/path:tag' ]

  unchanged=$(unescape_properties_separators 'C:\\cache\\wrapper')
  [ "$unchanged" = 'C:\\cache\\wrapper' ]
done

printf '%s\n' 'properties URL unescape: PASS'
