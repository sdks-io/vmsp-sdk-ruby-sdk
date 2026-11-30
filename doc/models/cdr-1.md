
# CDR 1

Response data object or list of objects.

## Structure

`CDR1`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `country_code` | `String` | Required | ISO-3166 alpha-2 country code of the CPO that 'owns' this CDR.<br><br>**Constraints**: *Minimum Length*: `2`, *Maximum Length*: `2` |
| `party_id` | `String` | Required | ID of the CPO that 'owns' this CDR (following the ISO-15118 standard).<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |
| `id` | `String` | Required | Uniquely identifies the CDR.<br><br>**Constraints**: *Maximum Length*: `64` |
| `start_date_time` | `DateTime` | Required | Start timestamp of the charging session, or in-case of a reservation (before the start of a session) the start of the reservation. |
| `end_date_time` | `DateTime` | Required | The timestamp when the session was completed/finished, charging might have finished before the session ends, for example EV is full, but parking cost also has to be paid. |
| `session_id` | `String` | Optional | Unique ID of the Session for which this CDR is sent. Is only allowed to be omitted when the CPO has not implemented the Sessions module or this CDR is the result of a reservation that never became a charging session.<br><br>**Constraints**: *Maximum Length*: `36` |
| `booking_id` | `String` | Optional | Unique ID of the Booking for which this CDR can also be sent. Is only allowed to be omitted when the Session was reserved.<br><br>**Constraints**: *Maximum Length*: `36` |
| `cdr_token` | [`CdrToken`](../../doc/models/cdr-token.md) | Required | Token information used to start a charging session, containing all relevant information to identify the unique token. |
| `auth_method` | [`AuthMethodEnum`](../../doc/models/auth-method-enum.md) | Required | Method used for authentication. |
| `authorization_reference` | `String` | Optional | Reference to the authorization given by the eMSP. When the eMSP provided an<br>authorization_reference in either real-time authorization, StartSession or ReserveNow,<br>this field SHALL contain the same value. When different authorization_reference values<br>have been given by the eMSP that are relevant to this Session, the last given value<br>SHALL be used here.<br><br>**Constraints**: *Maximum Length*: `36` |
| `cdr_location` | [`CdrLocation`](../../doc/models/cdr-location.md) | Required | The CdrLocation class contains only the relevant information from the Location object<br>that is needed in a CDR. |
| `meter_id` | `String` | Optional | Identification of the Meter inside the Charge Point.<br><br>**Constraints**: *Maximum Length*: `255` |
| `currency` | `String` | Required | Currency of the CDR in ISO 4217 Code.<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |
| `tariffs` | [`Array[Tariff]`](../../doc/models/tariff.md) | Optional | List of relevant Tariffs, see the Tariffs module. When relevant, a "Free of Charge"<br>tariff should also be in this list, and point to a defined "Free of Charge" Tariff. |
| `charging_periods` | [`Array[ChargingPeriod]`](../../doc/models/charging-period.md) | Required | List of Charging Periods that make up this charging session.<br><br>**Constraints**: *Minimum Items*: `1` |
| `signed_data` | [`SignedData`](../../doc/models/signed-data.md) | Optional | This class contains all the information of the signed data. Which encoding method is used,<br>if needed, the public key and a list of signed values. |
| `total_cost` | [`Price`](../../doc/models/price.md) | Required | Price information with tax details. |
| `total_fixed_cost` | [`Price`](../../doc/models/price.md) | Optional | Price information with tax details. |
| `total_energy` | `Float` | Required | Total energy charged, in kWh. |
| `total_energy_cost` | [`Price`](../../doc/models/price.md) | Optional | Price information with tax details. |
| `total_time` | `Float` | Required | Total duration of the charging session (including the duration of charging and not charging), in hours. |
| `total_time_cost` | [`Price`](../../doc/models/price.md) | Optional | Price information with tax details. |
| `total_parking_time` | `Float` | Optional | Total duration of the charging session where the EV was not charging (no energy was transferred between EVSE and EV), in hours. |
| `total_parking_cost` | [`Price`](../../doc/models/price.md) | Optional | Price information with tax details. |
| `total_reservation_cost` | [`Price`](../../doc/models/price.md) | Optional | Price information with tax details. |
| `remark` | `String` | Optional | Optional remark, can be used to provide additional human readable information to the CDR, for example reason why a transaction was stopped.<br><br>**Constraints**: *Maximum Length*: `255` |
| `add_on_fee` | [`Array[AddOnFee]`](../../doc/models/add-on-fee.md) | Optional | - |
| `invoice_reference_id` | `String` | Optional | This field can be used to reference an invoice, that will later be sent for this CDR. Making it easier to link a CDR to a given invoice. Maybe even group CDRs that will be on the same invoice.<br><br>**Constraints**: *Maximum Length*: `39` |
| `credit` | `TrueClass \| FalseClass` | Optional | When set to true, this is a Credit CDR, and the field credit_reference_id needs to be set as well. |
| `credit_reference_id` | `String` | Optional | Is required to be set for a Credit CDR. This SHALL contain the id of the CDR for which this is a Credit CDR.<br><br>**Constraints**: *Maximum Length*: `39` |
| `home_charging_compensation` | `TrueClass \| FalseClass` | Optional | When set to true, this CDR is for a charging session using the home charger of the EV Driver for which the energy cost needs to be financially compensated to the EV Driver. |
| `last_updated` | `DateTime` | Required | Timestamp when this CDR was last updated (or created). |

## Example

```ruby
cdr1 = CDR1.new(
  'country_code2',
  'party_id4',
  'id2',
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  CdrToken.new(
    'country_code8',
    'party_id4',
    TokenTypeEnum::OTHER,
    'contract_id0'
  ),
  AuthMethodEnum::COMMAND,
  CdrLocation.new(
    'id4',
    'address0',
    'city4',
    'country8',
    GeoLocation.new(
      '50.770774',
      '-126.104965'
    ),
    'evse_uid2',
    'evse_id6',
    'connector_id0',
    ConnectorTypeEnum::DOMESTIC_E,
    ConnectorFormatEnum::SOCKET,
    PowerTypeEnum::AC_1_PHASE,
    'name4',
    'postal_code6',
    'state0'
  ),
  'currency2',
  [
    ChargingPeriod.new(
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      [
        CdrDimension.new(
          CdrDimensionTypeEnum::MAX_POWER,
          148.9
        )
      ],
      'tariff_id2'
    )
  ],
  Price.new(
    40.94,
    [
      TaxAmount.new(
        'name0',
        37.12,
        'account_number0',
        98.08
      )
    ]
  ),
  174.42,
  150.34,
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  'session_id4',
  'booking_id6',
  'authorization_reference2',
  'meter_id4',
  [
    Tariff.new(
      'country_code8',
      'party_id0',
      'id8',
      'currency8',
      TaxIncludedEnum::NO,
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
        )
      ],
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      TariffTypeEnum::PROFILE_FAST,
      [
        DisplayText.new(
          'language6',
          'text4'
        )
      ],
      'tariff_alt_url4',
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
    ),
    Tariff.new(
      'country_code8',
      'party_id0',
      'id8',
      'currency8',
      TaxIncludedEnum::NO,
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
        )
      ],
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      TariffTypeEnum::PROFILE_FAST,
      [
        DisplayText.new(
          'language6',
          'text4'
        )
      ],
      'tariff_alt_url4',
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
  ],
  nil,
  nil,
  nil,
  nil,
  nil,
  nil,
  nil,
  nil,
  []
)
```

