
# Tariff

A Tariff object consists of a list of one or more Tariff Elements, which in turn consist of
Price Components. A Tariff Element is a group of Price Components that apply under the same
conditions. The rules for the conditions under which a Tariff Element applies are known as
its "restrictions". A Price Component describes how the usage of a particular dimension
(time, energy, etcetera) is mapped to an amount of money owed.

When the list of Tariff Elements contains more than one Element that has a Price Component
for a certain dimension, then the first Tariff Element with a Price Component for that
dimension in the list with matching Tariff Restrictions will be used.

To define a "Free of Charge" tariff in OCPI, a Tariff containing one Tariff Element with
no restrictions containing one Price Component with type = FLAT and price = 0.00 has to
be provided.

## Structure

`Tariff`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `country_code` | `String` | Required | ISO-3166 alpha-2 country code of the CPO that 'owns' this Tariff.<br><br>**Constraints**: *Minimum Length*: `2`, *Maximum Length*: `2` |
| `party_id` | `String` | Required | ID of the CPO that 'owns' this Tariff (following the ISO-15118 standard).<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |
| `id` | `String` | Required | Uniquely identifies the tariff within the CPO's platform (and suboperator platforms).<br><br>**Constraints**: *Maximum Length*: `64` |
| `currency` | `String` | Required | ISO-4217 code of the currency of this tariff.<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |
| `type` | [`TariffTypeEnum`](../../doc/models/tariff-type-enum.md) | Optional | Type of tariff. |
| `tariff_alt_text` | [`Array[DisplayText]`](../../doc/models/display-text.md) | Optional | List of multi-language alternative tariff info texts. |
| `tariff_alt_url` | `String` | Optional | URL to a web page that contains an explanation of the tariff information in human readable form. |
| `min_price` | [`PriceLimit`](../../doc/models/price-limit.md) | Optional | Price limit with before and after taxes values. |
| `max_price` | [`PriceLimit`](../../doc/models/price-limit.md) | Optional | Price limit with before and after taxes values. |
| `preauthorize_amount` | `Float` | Optional | The amount that a Payment Terminal Provider should preauthorize when handling card<br>payment for a Session with this Tariff. |
| `tax_included` | [`TaxIncludedEnum`](../../doc/models/tax-included-enum.md) | Required | Indicates whether tax is included in the tariff price components. |
| `elements` | [`Array[TariffElement]`](../../doc/models/tariff-element.md) | Required | List of Tariff Elements.<br><br>**Constraints**: *Minimum Items*: `1` |
| `start_date_time` | `DateTime` | Optional | The time when this tariff becomes active, in UTC. time_zone field of the Location can<br>be used to convert to local time. Typically used for a new tariff that is already given<br>with the location, before it becomes active. |
| `end_date_time` | `DateTime` | Optional | The time after which this tariff is no longer valid, in UTC. time_zone field of the<br>Location can be used to convert to local time. Typically used when this tariff is going<br>to be replaced with a different tariff in the near future. |
| `energy_mix` | [`EnergyMix`](../../doc/models/energy-mix.md) | Optional | This type is used to specify the energy mix and environmental impact of the supplied energy at a location or in a tariff. |
| `last_updated` | `DateTime` | Required | Timestamp when this Tariff was last updated (or created). |
| `shell_service_product_id` | `String` | Optional | Unique identifier for the service, which has a one-to-one relationship with the corresponding product identifier (shell_service_product_ID).<br><br>**Constraints**: *Maximum Length*: `100` |
| `shell_service_provider_name` | `String` | Optional | Name of the service provider, which has a one-to-one relationship with the corresponding product name (shell_service_provider_name).<br><br>**Constraints**: *Maximum Length*: `100` |
| `shell_service_name` | `String` | Optional | Name of the charging service, which has a one-to-one relationship with the corresponding product name (shell_service_name).<br><br>**Constraints**: *Maximum Length*: `100` |
| `legacy_type` | [`TariffTypeEnum`](../../doc/models/tariff-type-enum.md) | Optional | Type of tariff. |
| `add_on_fee` | [`Array[AddOnFee]`](../../doc/models/add-on-fee.md) | Optional | - |

## Example

```ruby
tariff = Tariff.new(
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
  TariffTypeEnum::PROFILE_CHEAP,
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
  'tariff_alt_url2',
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
  'ionna-premium',
  'ChargingNetwork',
  'IONNA Premium',
  envrr,
  []
)
```

