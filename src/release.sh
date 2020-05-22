#!/bin/bash -e

ssh git@gitlab.nexdev.uk
git clone git@gitlab.nexdev.uk:$(CI_PROJECT_PATH).git
cd $(CI_PROJECT_NAME)
standard-version
git push --follow-tags -o ci.skip