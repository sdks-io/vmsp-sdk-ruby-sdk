
# V3 Tariffs Response 1

## Structure

`V3TariffsResponse1`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `status_code` | `Integer` | Required | OCPI status code, 1000 for success. |
| `status_message` | `String` | Optional | An optional status message which may help when debugging. |
| `timestamp` | `DateTime` | Required | The time this message was generated. |
| `data` | [`Tariff1`](../../doc/models/tariff-1.md) | Optional | Response data object or list of objects. |

## Example

```ruby
v3_tariffs_response1 = V3TariffsResponse1.new(
  1000,
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  'status_message8',
  Tariff1.new(
    'country_code0',
    'party_id2',
    'id0',
    'currency0',
    TaxIncludedEnum::YES,
    [
      TariffElement.new(
        [
          PriceComponent.new(
            TariffDimensionTypeEnum::CONGESTION_TIME,
            107.9,
            52,
            186.46
          ),
          PriceComponent.new(
            TariffDimensionTypeEnum::CONGESTION_TIME,
            107.9,
            52,
            186.46
          ),
          PriceComponent.new(
            TariffDimensionTypeEnum::CONGESTION_TIME,
            107.9,
            52,
            186.46
          )
        ],
        TariffRestrictions.new(
          'start_time2',
          'end_time6',
          'start_date2',
          'end_date4',
          49.54,
          nil,
          nil,
          nil,
          nil,
          nil,
          nil,
          nil,
          [],
          envrr,
          envrr
        )
      ),
      TariffElement.new(
        [
          PriceComponent.new(
            TariffDimensionTypeEnum::CONGESTION_TIME,
            107.9,
            52,
            186.46
          ),
          PriceComponent.new(
            TariffDimensionTypeEnum::CONGESTION_TIME,
            107.9,
            52,
            186.46
          ),
          PriceComponent.new(
            TariffDimensionTypeEnum::CONGESTION_TIME,
            107.9,
            52,
            186.46
          )
        ],
        TariffRestrictions.new(
          'start_time2',
          'end_time6',
          'start_date2',
          'end_date4',
          49.54,
          nil,
          nil,
          nil,
          nil,
          nil,
          nil,
          nil,
          [],
          envrr,
          envrr
        )
      ),
      TariffElement.new(
        [
          PriceComponent.new(
            TariffDimensionTypeEnum::CONGESTION_TIME,
            107.9,
            52,
            186.46
          ),
          PriceComponent.new(
            TariffDimensionTypeEnum::CONGESTION_TIME,
            107.9,
            52,
            186.46
          ),
          PriceComponent.new(
            TariffDimensionTypeEnum::CONGESTION_TIME,
            107.9,
            52,
            186.46
          )
        ],
        TariffRestrictions.new(
          'start_time2',
          'end_time6',
          'start_date2',
          'end_date4',
          49.54,
          nil,
          nil,
          nil,
          nil,
          nil,
          nil,
          nil,
          [],
          envrr,
          envrr
        )
      )
    ],
    DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
    TariffTypeEnum::AD_HOC_PAYMENT,
    [
      DisplayText.new(
        'language6',
        'text4'
      ),
      DisplayText.new(
        'language6',
        'text4'
      ),
      DisplayText.new(
        'language6',
        'text4'
      )
    ],
    'tariff_alt_url6',
    PriceLimit.new(
      101.04,
      247.66
    ),
    PriceLimit.new(
      63.46,
      210.08
    ),
    nil,
    DateTimeHelper.from_rfc3339(nil),
    DateTimeHelper.from_rfc3339(nil),
    nil,
    nil,
    nil,
    nil,
    envrr,
    []
  )
)
```

