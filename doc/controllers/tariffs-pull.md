# Tariffs PULL

```ruby
tariffs_pull_controller = client.tariffs_pull
```

## Class Name

`TariffsPULLController`

## Methods

* [Sender Get Tariffs](../../doc/controllers/tariffs-pull.md#sender-get-tariffs)
* [Sender Get Tariff](../../doc/controllers/tariffs-pull.md#sender-get-tariff)


# Sender Get Tariffs

Fetch information about all Tariffs. If additional parameters date_from and/or date_to
are provided, only Tariffs with last_updated between the given date_from (including)
and date_to (excluding) will be returned. This request is paginated.

```ruby
def sender_get_tariffs(x_request_id,
                       x_correlation_id,
                       date_from: nil,
                       date_to: nil,
                       offset: 0,
                       limit: nil)
```

## Authentication

This endpoint requires [bearerAuthorization](../../doc/auth/oauth-2-bearer-token.md)

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `x_request_id` | `String` | Header, Required | Every request SHALL contain a unique request ID, the response to this request SHALL<br>contain the same ID. It is advised to use GUID/UUID as values. |
| `x_correlation_id` | `String` | Header, Required | Every request/response SHALL contain a unique correlation ID, every response to this<br>request SHALL contain the same ID. It is advised to use GUID/UUID as values.<br>When a Hub forwards a request to a party, the request SHALL contain the same<br>X-Correlation-ID HTTP header (with the same value). |
| `date_from` | `DateTime` | Query, Optional | Only return objects that have last_updated after or equal to this Date/Time (inclusive). |
| `date_to` | `DateTime` | Query, Optional | Only return objects that have last_updated up to this Date/Time, but not including (exclusive). |
| `offset` | `Integer` | Query, Optional | The offset of the first object returned. Default is 0.<br><br>**Default**: `0`<br><br>**Constraints**: `>= 0` |
| `limit` | `Integer` | Query, Optional | Maximum number of objects to GET.<br><br>**Constraints**: `>= 1` |

## Response Type

**200**: Successful response containing a list of Tariffs.

[`V3TariffsResponse`](../../doc/models/v3-tariffs-response.md)

## Example Usage

```ruby
x_request_id = 'X-Request-ID2'

x_correlation_id = 'X-Correlation-ID2'

offset = 0

result = tariffs_pull_controller.sender_get_tariffs(
  x_request_id,
  x_correlation_id,
  offset: offset
)
puts result
```

## Errors

| HTTP Status Code | Error Description | Exception Class |
|  --- | --- | --- |
| 400 | OCPI error response envelope | [`OCPIErrorResponseException`](../../doc/models/ocpi-error-response-exception.md) |
| 401 | Authorization failed. The credentials token is missing, invalid, or does not<br>match any known party. | [`OCPIUnauthorizedResponseException`](../../doc/models/ocpi-unauthorized-response-exception.md) |


# Sender Get Tariff

Fetch a specific Tariff by its ID.

```ruby
def sender_get_tariff(x_request_id,
                      x_correlation_id,
                      tariff_id,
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
| `tariff_id` | `String` | Template, Required | Tariff.id of the Tariff object to retrieve, update, or delete.<br><br>**Constraints**: *Maximum Length*: `64` |
| `ocpi_to_country_code` | `String` | Header, Optional | 'country code' of the CPO this message is to be sent to. This must match the `country_code` field of the entity. When it is not provided, the country code is "US".<br><br>**Default**: `'US'`<br><br>**Constraints**: *Minimum Length*: `2`, *Maximum Length*: `2` |
| `ocpi_to_party_id` | `String` | Header, Optional | 'party id' of the CPO this message is to be sent to. This must match the `party_id` field of the entity.<br>When no party ID is provided and the entity_id starts with three alphanumeric characters followed by an underscore (e.g., "TSL_1234" or "A1B_1234"), those first three characters are used as the party ID ("TSL" or "A1B"). Otherwise (e.g., "HBA1234"), the default party ID "GRL" is used.<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |

## Response Type

**200**: Successful response containing a specific Tariff object.

[`V3TariffsResponse1`](../../doc/models/v3-tariffs-response-1.md)

## Example Usage

```ruby
x_request_id = 'X-Request-ID2'

x_correlation_id = 'X-Correlation-ID2'

tariff_id = 'tariff_id0'

ocpi_to_country_code = 'US'

ocpi_to_party_id = 'GRL'

result = tariffs_pull_controller.sender_get_tariff(
  x_request_id,
  x_correlation_id,
  tariff_id,
  ocpi_to_country_code: ocpi_to_country_code,
  ocpi_to_party_id: ocpi_to_party_id
)
puts result
```

## Errors

| HTTP Status Code | Error Description | Exception Class |
|  --- | --- | --- |
| 400 | OCPI error response envelope | [`OCPIErrorResponseException`](../../doc/models/ocpi-error-response-exception.md) |
| 401 | Authorization failed. The credentials token is missing, invalid, or does not<br>match any known party. | [`OCPIUnauthorizedResponseException`](../../doc/models/ocpi-unauthorized-response-exception.md) |
| 404 | The requested resource was not found. | [`OCPIResponseErrorException`](../../doc/models/ocpi-response-error-exception.md) |

