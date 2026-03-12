#!/usr/bin/env bash

set -eou pipefail


set +e
if ! which mise > /dev/null 2>&1; then
	curl -SsLf https://mise.run | sh > /dev/null 2>&1
fi
eval "$(mise activate bash --shims)"
mise trust --quiet .config/mise.toml
mise install
lefthook install -f
lefthook run pre-commit --all-files

