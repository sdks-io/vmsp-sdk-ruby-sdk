
# Getting Started with eMobility VMSP OCPI APIs

## Introduction

eMobility VMSP OCPI APIs. This set of APIs are for North Americas Region. These set of APIs lets you manage

- Find & get list of all EV locations.
- Get updates on the status of the charger on updated locations.
- Manage CDRs (Charge Detail Records).
- Manage tariffs and pricing information.
- Manage accounts and their details.

## Install the Package

Install the gem from the command line:

```bash
gem install vmsp-sdk -v 1.0.0
```

Or add the gem to your Gemfile and run `bundle`:

```ruby
gem 'vmsp-sdk', '1.0.0'
```

For additional gem details, see the [RubyGems page for the vmsp-sdk gem](https://rubygems.org/gems/vmsp-sdk/versions/1.0.0).

## IRB Console Usage

You can explore the SDK interactively using IRB in two ways

### 1. Use IRB with Installed Gem

Open your system terminal (Command Prompt, Git Bash or macOS Terminal) and type the following command to start the irb console.

```bash
irb
```

Now you can load the SDK in the IRB

```ruby
require 'e_mobility_vmspocpiap_is'
include EMobilityVmspocpiapIs
```

### 2. Use IRB within SDK

Open your system terminal (Command Prompt, Git Bash or macOS Terminal) and navigate to the root folder of SDK.

```
cd path/to/e_mobility_vmspocpiap_is
```

Now you can start the preconfigured irb console by running the following command

```bash
ruby bin/console
```

**_Note:_** This automatically loads the SDK from lib/

## Initialize the API Client

**_Note:_** Documentation for the client can be found [here.](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/client.md)

The following parameters are configurable for the API Client:

| Parameter | Type | Description |
|  --- | --- | --- |
| url | `UrlEnum` | This variable specifies the type of environment. Environments:<br><br>* `api.shell.com/na/ev` - Production<br>* `api-test.shell.com/na/ev` - TEST<br>*Default*: `UrlEnum::ENUM_APITESTSHELLCOMNAEV` |
| environment | [`Environment`](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/README.md#environments) | The API environment. <br> **Default: `Environment.PRODUCTION`** |
| connection | `Faraday::Connection` | The Faraday connection object passed by the SDK user for making requests |
| adapter | `Faraday::Adapter` | The Faraday adapter object passed by the SDK user for performing http requests |
| timeout | `Float` | The value to use for connection timeout. <br> **Default: 60** |
| max_retries | `Integer` | The number of times to retry an endpoint call if it fails. <br> **Default: 0** |
| retry_interval | `Float` | Pause in seconds between retries. <br> **Default: 1** |
| backoff_factor | `Float` | The amount to multiply each successive retry's interval amount by in order to provide backoff. <br> **Default: 2** |
| retry_statuses | `Array` | A list of HTTP statuses to retry. <br> **Default: [408, 413, 429, 500, 502, 503, 504, 521, 522, 524]** |
| retry_methods | `Array` | A list of HTTP methods to retry. <br> **Default: %i[get put]** |
| http_callback | `HttpCallBack` | The Http CallBack allows defining callables for pre and post API calls. |
| proxy_settings | [`ProxySettings`](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/proxy-settings.md) | Optional proxy configuration to route HTTP requests through a proxy server. |
| bearer_authorization_credentials | [`BearerAuthorizationCredentials`](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/auth/oauth-2-bearer-token.md) | The credential object for OAuth 2 Bearer token |
| ocpi_authorization_credentials | [`OcpiAuthorizationCredentials`](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/auth/custom-header-signature.md) | The credential object for Custom Header Signature |

The API client can be initialized as follows:

### Code-Based Client Initialization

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

### Environment-Based Client Initialization

```ruby
require 'e_mobility_vmspocpiap_is'
include EMobilityVmspocpiapIs

# Create client from environment
client = Client.from_env
```

See the [`Environment-Based Client Initialization`](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/environment-based-client-initialization.md) section for details.

## Environments

The SDK can be configured to use a different environment for making API calls. Available environments are:

### Fields

| Name | Description |
|  --- | --- |
| PRODUCTION | **Default** |

## Authorization

This API uses the following authentication schemes.

* [`bearerAuthorization (OAuth 2 Bearer token)`](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/auth/oauth-2-bearer-token.md)
* [`ocpiAuthorization (Custom Header Signature)`](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/auth/custom-header-signature.md)

## List of APIs

* [CD Rs PULL](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/controllers/cd-rs-pull.md)
* [CD Rs PUSH](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/controllers/cd-rs-push.md)
* [Commands Callback](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/controllers/commands-callback.md)
* [Locations PULL](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/controllers/locations-pull.md)
* [Locations PUSH](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/controllers/locations-push.md)
* [Sessions PULL](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/controllers/sessions-pull.md)
* [Sessions PUSH](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/controllers/sessions-push.md)
* [Tariffs PULL](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/controllers/tariffs-pull.md)
* [Tariffs PUSH](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/controllers/tariffs-push.md)
* [Account](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/controllers/account.md)
* [Commands](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/controllers/commands.md)

## SDK Infrastructure

### Configuration

* [ProxySettings](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/proxy-settings.md)
* [Environment-Based Client Initialization](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/environment-based-client-initialization.md)

### HTTP

* [HttpResponse](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/http-response.md)
* [HttpRequest](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/http-request.md)

### Utilities

* [ApiHelper](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/api-helper.md)
* [DateTimeHelper](https://www.github.com/sdks-io/vmsp-sdk-ruby-sdk/tree/1.0.0/doc/date-time-helper.md)

