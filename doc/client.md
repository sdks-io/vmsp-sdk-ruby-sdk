
# Client Class Documentation

The following parameters are configurable for the API Client:

| Parameter | Type | Description |
|  --- | --- | --- |
| url | `UrlEnum` | This variable specifies the type of environment. Environments:<br><br>* `api.shell.com/na/ev` - Production<br>* `api-test.shell.com/na/ev` - TEST<br>*Default*: `UrlEnum::ENUM_APITESTSHELLCOMNAEV` |
| environment | [`Environment`](../README.md#environments) | The API environment. <br> **Default: `Environment.PRODUCTION`** |
| connection | `Faraday::Connection` | The Faraday connection object passed by the SDK user for making requests |
| adapter | `Faraday::Adapter` | The Faraday adapter object passed by the SDK user for performing http requests |
| timeout | `Float` | The value to use for connection timeout. <br> **Default: 60** |
| max_retries | `Integer` | The number of times to retry an endpoint call if it fails. <br> **Default: 0** |
| retry_interval | `Float` | Pause in seconds between retries. <br> **Default: 1** |
| backoff_factor | `Float` | The amount to multiply each successive retry's interval amount by in order to provide backoff. <br> **Default: 2** |
| retry_statuses | `Array` | A list of HTTP statuses to retry. <br> **Default: [408, 413, 429, 500, 502, 503, 504, 521, 522, 524]** |
| retry_methods | `Array` | A list of HTTP methods to retry. <br> **Default: %i[get put]** |
| http_callback | `HttpCallBack` | The Http CallBack allows defining callables for pre and post API calls. |
| proxy_settings | [`ProxySettings`](../doc/proxy-settings.md) | Optional proxy configuration to route HTTP requests through a proxy server. |
| bearer_authorization_credentials | [`BearerAuthorizationCredentials`](auth/oauth-2-bearer-token.md) | The credential object for OAuth 2 Bearer token |
| ocpi_authorization_credentials | [`OcpiAuthorizationCredentials`](auth/custom-header-signature.md) | The credential object for Custom Header Signature |

The API client can be initialized as follows:

## Code-Based Client Initialization

```ruby
require 'e_mobility_vmspocpiap_is'
include EMobilityVmspocpiapIs

client = Client.new(
  bearer_authorization_credentials: BearerAuthorizationCredentials.new(
    access_token: 'AccessToken'
  ),
  ocpi_authorization_credentials: OcpiAuthorizationCredentials.new(
    authorization: 'Authorization'
  ),
  environment: Environment::PRODUCTION,
  url: UrlEnum::ENUM_APITESTSHELLCOMNAEV
)
```

## Environment-Based Client Initialization

```ruby
require 'e_mobility_vmspocpiap_is'
include EMobilityVmspocpiapIs

# Create client from environment
client = Client.from_env
```

See the [`Environment-Based Client Initialization`](../doc/environment-based-client-initialization.md) section for details.

## eMobility VMSP OCPI APIs Client

The gateway for the SDK. This class acts as a factory for the Controllers and also holds the configuration of the SDK.

## Controllers

| Name | Description |
|  --- | --- |
| account | Gets AccountController |
| cd_rs_pull | Gets CDRsPULLController |
| cd_rs_push | Gets CDRsPUSHController |
| commands | Gets CommandsController |
| commands_callback | Gets CommandsCallbackController |
| locations_pull | Gets LocationsPULLController |
| locations_push | Gets LocationsPUSHController |
| sessions_pull | Gets SessionsPULLController |
| sessions_push | Gets SessionsPUSHController |
| tariffs_pull | Gets TariffsPULLController |
| tariffs_push | Gets TariffsPUSHController |

