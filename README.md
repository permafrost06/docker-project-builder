## Build

```sh
docker build -t project-builder .
```

## Run

```sh
docker run \
    -v $(pwd)/output:/output \
    -v $(pwd)/pnpm-store:/pnpm/store \
    -v $(pwd)/project-build.sh:/usr/local/bin/project-build.sh \
    project-builder \
    https://github.com/dotcamp/ultimate-blocks master \
    packages/ultimate-blocks/zip/ultimate-blocks.zip \
    packages/pro/zip/ultimate-blocks-pro.zip
```
