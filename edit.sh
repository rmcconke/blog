#!/usr/bin/env bash
# Local editor: markdown on the left, the rendered site on the right.
# First run downloads Ruby (the same build GitHub Actions uses) and the gems into vendor/.
set -euo pipefail
cd "$(dirname "$0")"

VER=$(cat .ruby-version)
R=$PWD/vendor/ruby/$VER
export GEM_HOME=$PWD/vendor/bundle/gemhome
export BUNDLE_PATH=$PWD/vendor/bundle
export LD_LIBRARY_PATH=$R/lib
export RUBYLIB=$R/lib/ruby/3.2.0:$R/lib/ruby/3.2.0/x86_64-linux
export PATH=$GEM_HOME/bin:$R/bin:$PATH

if [ ! -x "$R/bin/ruby" ]; then
  echo "Downloading Ruby $VER into vendor/ruby ..."
  mkdir -p vendor/ruby
  curl -fL "https://github.com/ruby/ruby-builder/releases/download/toolcache/ruby-$VER-ubuntu-24.04.tar.gz" \
    | tar xz -C vendor/ruby
  mv vendor/ruby/x64 "$R"
fi
if [ ! -x "$GEM_HOME/bin/bundle" ]; then
  ruby "$R/bin/gem" install bundler -v "$(tail -1 Gemfile.lock | tr -d ' ')" --no-document
fi
bundle check >/dev/null || bundle install

exec bundle exec ruby _editor/server.rb
