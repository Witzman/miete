# Fredy 32.3.1 plus the unreleased upstream fix orangecoding/fredy#579: a refused
# Immowelt availability check no longer counts towards marking a listing as gone.
# Remove this file and go back to a plain `image:` once a release contains the fix.
FROM ghcr.io/orangecoding/fredy:32.3.1@sha256:a8e1fb6146e78b9c94c1087afada1bc9cf3e797329f1b7a018c79ef52e617c99

ARG SRC=https://raw.githubusercontent.com/orangecoding/fredy/316041557d635f749033adbdd10fa687cd26aa2d/lib

ADD --chown=node:node ${SRC}/services/immowelt/immoweltBff.js /fredy/lib/services/immowelt/immoweltBff.js
ADD --chown=node:node ${SRC}/services/listings/activeProbeBackoff.js /fredy/lib/services/listings/activeProbeBackoff.js
ADD --chown=node:node ${SRC}/services/listings/listingActiveService.js /fredy/lib/services/listings/listingActiveService.js
ADD --chown=node:node ${SRC}/services/storage/listingsStorage.js /fredy/lib/services/storage/listingsStorage.js
ADD --chown=node:node ${SRC}/types/providerConfig.js /fredy/lib/types/providerConfig.js
