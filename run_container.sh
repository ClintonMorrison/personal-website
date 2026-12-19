#!/bin/bash

source version.sh

docker run -d \
  --name personal-website \
  --restart unless-stopped \
  -p 8001:80 \
  "clintonmorrison/projects:personal-website-$VERSION"
