# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := redis
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_7.4.12-alpine := sha256:7f7d30b7fdd09467bac58198a1f166dd69789d348d4fe859cccb20e0cf287fbe
BASE_IMAGE_DIGEST_8.2.12-alpine := sha256:f793edec02e68dd70b8e5571b766682a3a4ae0c1213538ec0cea5b2e47b5bc92
BASE_IMAGE_DIGEST_8.4.9-alpine := sha256:6a37b80cc4ed1d0fd46a2d12e871e33aa5138f71096955721b37672e628e734e
BASE_IMAGE_DIGEST_8.6.9-alpine := sha256:a7899374aeef41f2dfe1767cbb07ff47bfcdb6688ab47d5b3dd7c3998e4554c7

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
