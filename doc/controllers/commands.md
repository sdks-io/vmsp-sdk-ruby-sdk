# Commands

```ruby
commands_controller = client.commands
```

## Class Name

`CommandsController`

## Methods

* [Receiver Post Start Session](../../doc/controllers/commands.md#receiver-post-start-session)
* [Receiver Post Stop Session](../../doc/controllers/commands.md#receiver-post-stop-session)


# Receiver Post Start Session

Request the Charge Point to start a transaction on the given EVSE/Connector.

```ruby
def receiver_post_start_session(x_request_id,
                                x_correlation_id,
                                body,
                                ocpi_to_country_code: 'US',
                                ocpi_to_party_id: nil)
```

## Authentication

This endpoint requires [bearerAuthorization](../../doc/auth/oauth-2-bearer-token.md)

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `x_request_id` | `String` | Header, Required | Every request SHALL contain a unique request ID, the response to this request SHALL<br>contain the same ID. It is advised to use GUID/UUID as values. |
| `x_correlation_id` | `String` | Header, Required | Every request/response SHALL contain a unique correlation ID, every response to this<br>request SHALL contain the same ID. It is advised to use GUID/UUID as values.<br>When a Hub forwards a request to a party, the request SHALL contain the same<br>X-Correlation-ID HTTP header (with the same value). |
| `body` | [`StartSession`](../../doc/models/start-session.md) | Body, Required | - |
| `ocpi_to_country_code` | `String` | Header, Optional | 'country code' of the CPO this message is to be sent to. This must match the `country_code` field of the entity. When it is not provided, the country code is "US".<br><br>**Default**: `'US'`<br><br>**Constraints**: *Minimum Length*: `2`, *Maximum Length*: `2` |
| `ocpi_to_party_id` | `String` | Header, Optional | 'party id' of the CPO this message is to be sent to. This must match the `party_id` field of the entity.<br>When no party ID is provided and the entity_id starts with three alphanumeric characters followed by an underscore (e.g., "TSL_1234" or "A1B_1234"), those first three characters are used as the party ID ("TSL" or "A1B"). Otherwise (e.g., "HBA1234"), the default party ID "GRL" is used.<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |

## Response Type

**200**: Request accepted by the CPO.

[`V3CommandsSTARTSESSIONResponse`](../../doc/models/v3-commands-startsession-response.md)

## Example Usage

```ruby
x_request_id = 'X-Request-ID2'

x_correlation_id = 'X-Correlation-ID2'

body = StartSession.new(
  'response_url6',
  StartSessionToken.new(
    'contract_id4'
  ),
  'location_id0',
  'evse_uid0'
)

ocpi_to_country_code = 'US'

ocpi_to_party_id = 'GRL'

result = commands_controller.receiver_post_start_session(
  x_request_id,
  x_correlation_id,
  body,
  ocpi_to_country_code: ocpi_to_country_code,
  ocpi_to_party_id: ocpi_to_party_id
)
puts result
```

## Errors

| HTTP Status Code | Error Description | Exception Class |
|  --- | --- | --- |
| 400 | Request not accepted. | [`V3CommandsSTARTSESSION400ErrorException`](../../doc/models/v3-commands-startsession-400-error-exception.md) |
| 401 | Authorization failed. The credentials token is missing, invalid, or does not<br>match any known party. | [`OCPIUnauthorizedResponseException`](../../doc/models/ocpi-unauthorized-response-exception.md) |


# Receiver Post Stop Session

Request the Charge Point to stop an ongoing session.

```ruby
def receiver_post_stop_session(x_request_id,
                               x_correlation_id,
                               body)
```

## Authentication

This endpoint requires [bearerAuthorization](../../doc/auth/oauth-2-bearer-token.md)

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `x_request_id` | `String` | Header, Required | Every request SHALL contain a unique request ID, the response to this request SHALL<br>contain the same ID. It is advised to use GUID/UUID as values. |
| `x_correlation_id` | `String` | Header, Required | Every request/response SHALL contain a unique correlation ID, every response to this<br>request SHALL contain the same ID. It is advised to use GUID/UUID as values.<br>When a Hub forwards a request to a party, the request SHALL contain the same<br>X-Correlation-ID HTTP header (with the same value). |
| `body` | [`StopSession`](../../doc/models/stop-session.md) | Body, Required | - |

## Response Type

**200**: Request accepted by the CPO.

[`V3CommandsSTOPSESSIONResponse`](../../doc/models/v3-commands-stopsession-response.md)

## Example Usage

```ruby
x_request_id = 'X-Request-ID2'

x_correlation_id = 'X-Correlation-ID2'

body = StopSession.new(
  'response_url6',
  'session_id2'
)

result = commands_controller.receiver_post_stop_session(
  x_request_id,
  x_correlation_id,
  body
)
puts result
```

## Errors

| HTTP Status Code | Error Description | Exception Class |
|  --- | --- | --- |
| 400 | OCPI error response envelope | [`OCPIErrorResponseException`](../../doc/models/ocpi-error-response-exception.md) |
| 401 | Authorization failed. The credentials token is missing, invalid, or does not<br>match any known party. | [`OCPIUnauthorizedResponseException`](../../doc/models/ocpi-unauthorized-response-exception.md) |

