#!/usr/bin/env bash

set -eou pipefail

SCRIPT_DIR=$( cd -- "$( dirname -- "${BASH_SOURCE[0]}" )" &> /dev/null && pwd )
pushd "${SCRIPT_DIR}" > /dev/null || exit 1
pushd "$(git rev-parse --show-toplevel)" > /dev/null || exit 1

set +e
if ! which mise > /dev/null 2>&1; then
	curl -SsLf https://mise.run | sh > /dev/null 2>&1
fi
set -e
eval "$(mise activate bash --shims)"
mise trust --quiet .config/mise.toml
mise install

# set up collector deps
pushd collector > /dev/null || exit 1
pip install --upgrade wheel uv
uv sync --frozen -q
popd > /dev/null || exit 1

lefthook install -f
lefthook run pre-commit --all-files

popd > /dev/null || exit 1
popd > /dev/null || exit 1
