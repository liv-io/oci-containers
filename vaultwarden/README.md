# vaultwarden

## Index

- [About](#about)
- [Dependencies](#dependencies)
  - [Build](#build)
    - [Resources](#resources)
  - [Runtime](#runtime)
    - [Ports](#ports)
    - [Volumes](#volumes)
    - [WorkingDir](#workingdir)
    - [Environment Variables](#environment-variables)
- [License](#license)
- [Credits](#credits)
- [Appendix](#appendix)

## About

OCI container for `vaultwarden`.

## Dependencies

### Build

#### Resources

|Name                                                              |Version      |Type   |
|:---                                                              |:---         |:---   |
|[Debian](https://docker.io/debian)                                |`stable-slim`|Image  |
|[Rust](https://static.rust-lang.org)                              |`1.101.0`    |Archive|
|[vaultwarden](https://github.com/dani-garcia/vaultwarden.git)     |`main`       |Git    |
|[web-vault](https://github.com/dani-garcia/bw_web_builds/releases)|`2026.11.5`  |Archive|

### Runtime

#### Ports

|Port  |Protocol|Service|Description|
|:---  |:---    |:---   |:---       |
|`8000`|`tcp`   |HTTP   |Web        |

#### Volumes

|Mount Path                   |Type             |Mode|Size   |Description    |
|:---                         |:---             |:---|:---   |:---           |
|`/var/local/vaultwarden/data`|`hostPath`, `pvc`|`rw`|`-`    |Data           |
|`/var/local/vaultwarden/db`  |`hostPath`, `pvc`|`rw`|`-`    |Database       |
|`/var/local/vaultwarden/tmp` |`emptyDir`       |`rw`|`128Mi`|Temporary files|

#### WorkingDir

|Directory|Description   |
|:---     |:---          |
|`/`      |root directory|

#### Environment Variables

`AUTHENTICATOR_DISABLE_TIME_DRIFT`

    Description: AUTHENTICATOR_DISABLE_TIME_DRIFT
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : true
    Options    : true | false

`CLIENT_SUPPRESS_ONBOARDING`

    Description: CLIENT_SUPPRESS_ONBOARDING
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : true
    Options    : true | false

`DATABASE_URL`

    Description: DATABASE_URL
    Required   : False
    Value      : Arbitrary
    Type       : String
    Default    : "sqlite://var/local/vaultwarden/db/db.sqlite3"
    Options    :
      Examples: "sqlite://var/local/vaultwarden/db/db.sqlite3"

`DATA_FOLDER`

    Description: DATA_FOLDER
    Required   : False
    Value      : Arbitrary
    Type       : String
    Default    : "/var/local/vaultwarden/data"
    Options    :
      Examples: "/var/local/vaultwarden/data"

`DISABLE_2FA_REMEMBER`

    Description: DISABLE_2FA_REMEMBER
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : true
    Options    : true | false

`DISABLE_ADMIN_TOKEN`

    Description: DISABLE_ADMIN_TOKEN
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : false
    Options    : true | false

`DISABLE_ICON_DOWNLOAD`

    Description: DISABLE_ICON_DOWNLOAD
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : true
    Options    : true | false

`DOMAIN`

    Description: DOMAIN
    Required   : True
    Value      : Arbitrary
    Type       : String
    Default    : ""
    Options    :
      Examples: "https://vault.example.com"

`EMAIL_2FA_ENFORCE_ON_VERIFIED_INVITE`

    Description: EMAIL_2FA_ENFORCE_ON_VERIFIED_INVITE
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : false
    Options    : true | false

`EMAIL_CHANGE_ALLOWED`

    Description: EMAIL_CHANGE_ALLOWED
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : false
    Options    : true | false

`EMERGENCY_ACCESS_ALLOWED`

    Description: EMERGENCY_ACCESS_ALLOWED
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : false
    Options    : true | false

`ICON_CACHE_NEGTTL`

    Description: ICON_CACHE_NEGTTL
    Required   : False
    Value      : Arbitrary
    Type       : Integer
    Default    : 0
    Options    :
      Examples: 86400 | 259200 | 2592000

`ICON_CACHE_TTL`

    Description: ICON_CACHE_TTL
    Required   : False
    Value      : Arbitrary
    Type       : Integer
    Default    : 0
    Options    :
      Examples: 86400 | 259200 | 2592000

`INVITATIONS_ALLOWED`

    Description: INVITATIONS_ALLOWED
    Required   : True
    Value      : Predetermined
    Type       : Boolean
    Default    : false
    Options    : true | false

`INVITATION_EXPIRATION_HOURS`

    Description: INVITATION_EXPIRATION_HOURS
    Required   : False
    Value      : Arbitrary
    Type       : Integer
    Default    : 1
    Options    :
      Examples: 6 | 12 | 24

`LOGIN_RATELIMIT_MAX_BURST`

    Description: LOGIN_RATELIMIT_MAX_BURST
    Required   : False
    Value      : Arbitrary
    Type       : Integer
    Default    : 5
    Options    :
      Examples: 10 | 15

`LOGIN_RATELIMIT_SECONDS`

    Description: LOGIN_RATELIMIT_MAX_BURST
    Required   : False
    Value      : Arbitrary
    Type       : Integer
    Default    : 600
    Options    :
      Examples: 60 | 120

`PASSWORD_HINTS_ALLOWED`

    Description: PASSWORD_HINTS_ALLOWED
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : false
    Options    : true | false

`PASSWORD_ITERATIONS`

    Description: PASSWORD_ITERATIONS
    Required   : False
    Value      : Arbitrary
    Type       : Integer
    Default    : 900000
    Options    :
      Examples: 600000

`ROCKET_ADDRESS`

    Description: ROCKET_ADDRESS
    Required   : False
    Value      : Arbitrary
    Type       : String
    Default    : "0.0.0.0"
    Options    :
      Examples: "127.0.0.1" | "1.2.3.4"

`ROCKET_PORT`

    Description: ROCKET_PORT
    Required   : False
    Value      : Arbitrary
    Type       : Integer
    Default    : 8000
    Options    :
      Examples: 8080

`SHOW_PASSWORD_HINT`

    Description: SHOW_PASSWORD_HINT
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : false
    Options    : true | false

`SIGNUPS_ALLOWED`

    Description: SIGNUPS_ALLOWED
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : false
    Options    : true | false

`SIGNUPS_DOMAINS_WHITELIST`

    Description: SIGNUPS_DOMAINS_WHITELIST (comma-separated list)
    Required   : false
    Value      : Arbitrary
    Type       : String
    Default    : ""
    Options    :
      Examples: "example.com" | "example.com,example.org"

`TMP_FOLDER`

    Description: TMP_FOLDER
    Required   : False
    Value      : Arbitrary
    Type       : String
    Default    : "/var/local/vaultwarden/tmp"
    Options    :
      Examples: "/var/local/vaultwarden/tmp"

`TWO_FACTOR_REMEMBER_DAYS`

    Description: TWO_FACTOR_REMEMBER_DAYS
    Required   : False
    Value      : Arbitrary
    Type       : Integer
    Default    : 1
    Options    :
      Examples: 3 | 7

`UNAUTHENTICATED_RATELIMIT_MAX_BURST`

    Description: UNAUTHENTICATED_RATELIMIT_MAX_BURST
    Required   : False
    Value      : Arbitrary
    Type       : Integer
    Default    : 5
    Options    :
      Examples: 10 | 15

`UNAUTHENTICATED_RATELIMIT_SECONDS`

    Description: UNAUTHENTICATED_RATELIMIT_MAX_BURST
    Required   : False
    Value      : Arbitrary
    Type       : Integer
    Default    : 600
    Options    :
      Examples: 60 | 120

`WEBAUTHN_2FA_PREFER_USER_VERIFICATION`

    Description: WEBAUTHN_2FA_PREFER_USER_VERIFICATION
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : true
    Options    : true | false

`WEB_VAULT_ENABLED`

    Description: WEB_VAULT_ENABLED
    Required   : False
    Value      : Predetermined
    Type       : Boolean
    Default    : true
    Options    : true | false

`WEB_VAULT_FOLDER`

    Description: WEB_VAULT_FOLDER
    Required   : False
    Value      : Arbitrary
    Type       : String
    Default    : "/usr/local/share/vaultwarden/web-vault"
    Options    :
      Examples: "/usr/local/share/vaultwarden/web-vault"

## License

See `LICENSE` file for more information.

## Credits

See `CREDITS.md` file for more information.

## Appendix

- [vaultwarden](https://github.com/usevaultwarden/vaultwarden)
