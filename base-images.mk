# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := redis
BASE_IMAGE_VERSION_SUFFIX := -alpine

BASE_IMAGE_DIGEST_7.4.12-alpine := sha256:7f7d30b7fdd09467bac58198a1f166dd69789d348d4fe859cccb20e0cf287fbe
BASE_IMAGE_DIGEST_8.10.5-alpine := sha256:2a58d42216369bf49c5054fd0c6dd01586c1805f84af3ec93a3bcb88f8d119cd
BASE_IMAGE_DIGEST_8.12.2-alpine := sha256:7c001f908c1ff6b7cb87fabf75dce17abea4de0f4a4a1e26d94a43a7c2a4ddb2
BASE_IMAGE_DIGEST_8.2.13-alpine := sha256:c2f846a0f0768d6b8049518442de3de14b71e07e12a1450fcb2573602ac0dcf3
BASE_IMAGE_DIGEST_8.4.10-alpine := sha256:0c0e8ac24792a847348f32f0f319315f450ce05b497cc5ca73aaaa60021e3b45
BASE_IMAGE_DIGEST_8.6.10-alpine := sha256:5624857f9a20b7d187dcf8d14b2aa7a5e4bf853ffb8658ceb83b6dfa74d6ab22
BASE_IMAGE_DIGEST_8.8.6-alpine := sha256:4b830f6ad71812b89ad3b7763b41db50258020b466deed3be33cfd60b40a0180

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
