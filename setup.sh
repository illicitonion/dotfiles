#!/bin/bash -eu

if [[ "$(uname)" == "Darwin" ]]; then
  if ! grep pam_tid.so /etc/pam.d/sudo > /dev/null ; then
    sudo sed -i '' -e '2i\
auth sufficient pam_tid.so' /etc/pam.d/sudo
  fi
  (cd brew && ./setup.sh)
fi

root="$(cd "$(dirname "$0")" && pwd -P)"

for f in "${root}"/*/setup.sh; do
  echo "${f}"
  (cd "$(dirname "${f}")" && ./setup.sh)
done
