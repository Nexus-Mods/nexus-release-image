#!/bin/bash -e

ssh git@gitlab.nexdev.uk

echo "Cloning 'git@gitlab.nexdev.uk:$CI_PROJECT_PATH.git'"
git clone "git@gitlab.nexdev.uk:$CI_PROJECT_PATH.git"  -q > /dev/null

echo "Running standard version"
cd "$CI_PROJECT_NAME"
standard-version

echo "Pushing new commit"
git push --follow-tags -o ci.skip