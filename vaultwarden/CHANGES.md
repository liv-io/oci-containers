# CHANGES

This file lists changes made to the container. It follows semantic versioning
guidelines. The content is sorted in reverse chronological order and formatted
to allow easy grepping by scripts.

The headers are:
- bugs
- changes
- enhancements
- features

## 1.38.0-5 (2026-12-27)

### Enhancements

- Update Rust to version 1.101.0

## 1.38.0-4 (2026-12-27)

### Enhancements

- Define environment variable `AUTHENTICATOR_DISABLE_TIME_DRIFT`
- Define environment variable `DISABLE_2FA_REMEMBER`
- Define environment variable `EMAIL_2FA_ENFORCE_ON_VERIFIED_INVITE`
- Define environment variable `TWO_FACTOR_REMEMBER_DAYS`
- Define environment variable `WEBAUTHN_2FA_PREFER_USER_VERIFICATION`

## 1.38.0-3 (2026-12-25)

### Enhancements

- Define environment variable `EMAIL_CHANGE_ALLOWED`
- Define environment variable `EMERGENCY_ACCESS_ALLOWED`
- Define environment variable `ICON_CACHE_NEGTTL`
- Define environment variable `INVITATIONS_ALLOWED`
- Define environment variable `INVITATION_EXPIRATION_HOURS`
- Define environment variable `LOGIN_RATELIMIT_MAX_BURST`
- Define environment variable `LOGIN_RATELIMIT_SECONDS`
- Define environment variable `UNAUTHENTICATED_RATELIMIT_MAX_BURST`
- Define environment variable `UNAUTHENTICATED_RATELIMIT_SECONDS`

## 1.38.0-2 (2026-12-24)

### Enhancements

- Define environment variable `ICON_CACHE_TTL`

## 1.38.0-1 (2026-12-22)

### Features

- Initial release
