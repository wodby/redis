# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := redis
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_7.4.12-alpine := sha256:7f7d30b7fdd09467bac58198a1f166dd69789d348d4fe859cccb20e0cf287fbe
BASE_IMAGE_DIGEST_8.10.4-alpine := sha256:8685dec4bd1a1a8957f9dd07e9b61221c5b6fcf3d338e734838a71a1e522bb24
BASE_IMAGE_DIGEST_8.12.2-alpine := sha256:1393c3a0ca1888254b6129002eec13320610ba7ca96932c8681d2ecf0cfd4740
BASE_IMAGE_DIGEST_8.2.12-alpine := sha256:5e9ef054b1f251c142f0a53df4e3dba564aa7add60039bade65cf7e53cb8faa0
BASE_IMAGE_DIGEST_8.4.9-alpine := sha256:c64b96d6536e15e0ab770ad32fd52e8022ba87cd2c3bcc97c031e50a75176ad3
BASE_IMAGE_DIGEST_8.6.9-alpine := sha256:3e3576123ca0856a7060fae01421178e45f9965ebff00b012a934b2f34995e00
BASE_IMAGE_DIGEST_8.8.5-alpine := sha256:32fb980644407920ae4a8879ae4a92146b118f8efe9f512647f6700bfca01ca4

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
