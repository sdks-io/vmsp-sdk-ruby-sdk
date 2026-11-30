# Tariffs PUSH

```ruby
tariffs_push_controller = client.tariffs_push
```

## Class Name

`TariffsPUSHController`


# Receiver Put Tariff

Push new or updated Tariff object to the eMSP.

```ruby
def receiver_put_tariff(x_request_id,
                        x_correlation_id,
                        country_code,
                        party_id,
                        tariff_id,
                        body)
```

## Authentication

This endpoint requires [ocpiAuthorization](../../doc/auth/custom-header-signature.md) **OR** [bearerAuthorization](../../doc/auth/oauth-2-bearer-token.md)

## Parameters

| Parameter | Type | Tags | Description |
|  --- | --- | --- | --- |
| `x_request_id` | `String` | Header, Required | Every request SHALL contain a unique request ID, the response to this request SHALL<br>contain the same ID. It is advised to use GUID/UUID as values. |
| `x_correlation_id` | `String` | Header, Required | Every request/response SHALL contain a unique correlation ID, every response to this<br>request SHALL contain the same ID. It is advised to use GUID/UUID as values.<br>When a Hub forwards a request to a party, the request SHALL contain the same<br>X-Correlation-ID HTTP header (with the same value). |
| `country_code` | `String` | Template, Required | Country code of the CPO that 'owns' this object (ISO-3166 alpha-2).<br><br>**Constraints**: *Minimum Length*: `2`, *Maximum Length*: `2` |
| `party_id` | `String` | Template, Required | Party ID (Provider ID) of the CPO that 'owns' this object (following the ISO-15118 standard).<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |
| `tariff_id` | `String` | Template, Required | Tariff.id of the Tariff object to retrieve, update, or delete.<br><br>**Constraints**: *Maximum Length*: `64` |
| `body` | [`Tariff`](../../doc/models/tariff.md) | Body, Required | New or updated Tariff object. |

## Response Type

**200**: Successful OCPI response.

[`OCPIResponse`](../../doc/models/ocpi-response.md)

## Example Usage

```ruby
x_request_id = 'X-Request-ID2'

x_correlation_id = 'X-Correlation-ID2'

country_code = 'country_code0'

party_id = 'party_id2'

tariff_id = 'tariff_id0'

body = Tariff.new(
  'country_code6',
  'party_id8',
  'id6',
  'currency6',
  TaxIncludedEnum::YES,
  [
    TariffElement.new(
      [
        PriceComponent.new(
          TariffDimensionTypeEnum::CONGESTION_TIME,
          107.9,
          52
        )
      ]
    )
  ],
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  envrr,
  [],
  nil,
  nil,
  nil,
  nil,
  DateTimeHelper.from_rfc3339(nil),
  DateTimeHelper.from_rfc3339(nil),
  nil,
  'ionna-premium',
  'ChargingNetwork',
  'IONNA Premium',
  envrr,
  []
)

result = tariffs_push_controller.receiver_put_tariff(
  x_request_id,
  x_correlation_id,
  country_code,
  party_id,
  tariff_id,
  body
)
puts result
```

## Errors

| HTTP Status Code | Error Description | Exception Class |
|  --- | --- | --- |
| 400 | OCPI error response envelope | [`OCPIErrorResponseException`](../../doc/models/ocpi-error-response-exception.md) |
| 401 | Authorization failed. The credentials token is missing, invalid, or does not<br>match any known party. | [`OCPIUnauthorizedResponseException`](../../doc/models/ocpi-unauthorized-response-exception.md) |

