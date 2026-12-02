##================================================================================#
##********************************************************************************#
 # @fileOverview Dokerfile - to run the server in Docker.
 # @author Narendra Kumar Agarwal, narendra@elear.solutions
 # @copyright Copyright (c) 2021 Elear Solutions Tech Private Limited. All rights
 # reserved.
 # @license To any person (the "Recipient") obtaining a copy of this software and
 # associated documentation files (the "Software"):
 #
 # All information contained in or disclosed by this software is confidential
 # and proprietary information of Elear Solutions Tech Private Limited and all
 # rights therein are expressly reserved. By accepting this material the
 # recipient agrees that this material and the information contained therein is
 # held in confidence and in trust and will NOT be used, copied, modified,
 # merged, published, distributed, sublicensed, reproduced in whole or in part,
 # nor its contents revealed in any manner to others without the express
 # written permission of Elear Solutions Tech Private Limited.
##********************************************************************************#
##================================================================================#
FROM node:fermium-alpine

# Create app directory
RUN mkdir -p /usr/src/app
WORKDIR /usr/src/app

# Install dependencies, transpile server/ into dist, then drop devDependencies.
COPY package.json package-lock.json .babelrc gulpfile.babel.js /usr/src/app/
COPY server /usr/src/app/server

RUN apk add --update git openssh &&\
    apk --no-cache add --virtual native-deps \
    g++ gcc libgcc libstdc++ linux-headers make python3 && \
    npm ci && \
    npx gulp build:src && \
    npm prune --production && \
    apk del native-deps

EXPOSE 8080
CMD [ "npm", "start" ]
