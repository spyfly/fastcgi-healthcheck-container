# fastcgi-healthcheck-container

Lightweight Alpine-based Docker image for `fastcgi-healthcheck` from crates.io.

## Build

```bash
docker build -t fastcgi-healthcheck:alpine .
```

## Usage

```bash
docker run --rm fastcgi-healthcheck:alpine --help
```

## Example (FastCGI socket)

```bash
docker run --rm \
  -v /var/run/php/php-fpm.sock:/var/run/php/php-fpm.sock \
  fastcgi-healthcheck:alpine \
  --connect /var/run/php/php-fpm.sock
```

## Documentation

See the official documentation on crates.io:
https://crates.io/crates/fastcgi-healthcheck
