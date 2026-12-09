# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := redis
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_7.4.12-alpine := sha256:7f7d30b7fdd09467bac58198a1f166dd69789d348d4fe859cccb20e0cf287fbe
BASE_IMAGE_DIGEST_8.10.5-alpine := sha256:09879bce7c5183b5d6bc660e91454a1ac741783a3c71753f1dfd6e21253a756f
BASE_IMAGE_DIGEST_8.12.2-alpine := sha256:1393c3a0ca1888254b6129002eec13320610ba7ca96932c8681d2ecf0cfd4740
BASE_IMAGE_DIGEST_8.2.12-alpine := sha256:5e9ef054b1f251c142f0a53df4e3dba564aa7add60039bade65cf7e53cb8faa0
BASE_IMAGE_DIGEST_8.4.10-alpine := sha256:964a825ecf0412f8fda013c6edb726f2d447ad3c283f5b25b8f523adcc01b5b1
BASE_IMAGE_DIGEST_8.6.10-alpine := sha256:96c6512ee7bee5acbf4c21e368e301187046a862e5341ad8310c5917047e7208
BASE_IMAGE_DIGEST_8.8.6-alpine := sha256:f2a81bb5cd94f961ba0975cad64f47f2c0bf4efc2b360ce77b5422092b728a73

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
