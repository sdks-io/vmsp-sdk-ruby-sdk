
# Session

The Session object describes one charging session. That doesn't mean it is required that energy
has been transferred between EV and the Charge Point. It is possible that the EV never took
energy from the Charge Point because it was instructed not to take energy by the driver.
But as the EV was connected to the Charge Point, some form of start tariff, park tariff or
reservation cost might be relevant.

## Structure

`Session`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `country_code` | `String` | Required | ISO-3166 alpha-2 country code of the CPO that 'owns' this Session.<br><br>**Constraints**: *Minimum Length*: `2`, *Maximum Length*: `2` |
| `party_id` | `String` | Required | ID of the CPO that 'owns' this Session (following the ISO-15118 standard).<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |
| `id` | `String` | Required | The unique id that identifies the charging session in the CPO platform.<br><br>**Constraints**: *Maximum Length*: `36` |
| `start_date_time` | `DateTime` | Required | The timestamp when the session became ACTIVE in the Charge Point.<br>When the session is still PENDING, this field SHALL be set to the time the Session was<br>created at the Charge Point. When a Session goes from PENDING to ACTIVE, this field SHALL<br>be updated to the moment the Session went to ACTIVE in the Charge Point. |
| `end_date_time` | `DateTime` | Optional | The timestamp when the session was completed/finished, charging might have finished before the session ends, for example EV is full, but parking cost also has to be paid. |
| `kwh` | `Float` | Required | How many kWh were charged. |
| `cdr_token` | [`CdrToken`](../../doc/models/cdr-token.md) | Required | Token information used to start a charging session, containing all relevant information to identify the unique token. |
| `auth_method` | [`AuthMethodEnum`](../../doc/models/auth-method-enum.md) | Required | Method used for authentication. |
| `authorization_reference` | `String` | Optional | Reference to the authorization given by the eMSP. When the eMSP provided an<br>authorization_reference in either real-time authorization, StartSession or ReserveNow,<br>this field SHALL contain the same value. When different authorization_reference values<br>have been given by the eMSP that are relevant to this Session, the last given value<br>SHALL be used here.<br><br>**Constraints**: *Maximum Length*: `36` |
| `add_on_fee` | [`Array[AddOnFee]`](../../doc/models/add-on-fee.md) | Optional | - |
| `location_id` | `String` | Required | Location.id of the Location object of this CPO, on which the charging session is/was happening.<br><br>**Constraints**: *Maximum Length*: `64` |
| `evse_uid` | `String` | Required | EVSE.uid of the EVSE of this Location on which the charging session is/was happening. Allowed to be set to '#NA' when this session is created for a reservation, but no EVSE yet assigned to the driver.<br><br>**Constraints**: *Maximum Length*: `36` |
| `connector_id` | `String` | Optional | Connector.id of the Connector of this Location where the charging session is/was happening. Allowed to be set to '#NA' when this session is created for a reservation, but no connector yet assigned to the driver.<br><br>**Constraints**: *Maximum Length*: `36` |
| `currency` | `String` | Required | ISO 4217 code of the currency used for this session.<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |
| `charging_periods` | [`Array[ChargingPeriod]`](../../doc/models/charging-period.md) | Optional | An optional list of Charging Periods that can be used to calculate and verify the total cost. |
| `total_cost` | [`Price`](../../doc/models/price.md) | Optional | Price information with tax details. |
| `status` | [`SessionStatusEnum`](../../doc/models/session-status-enum.md) | Required | Defines the state of a session. |
| `last_updated` | `DateTime` | Required | Timestamp when this Session was last updated (or created). |

## Example

```ruby
session = Session.new(
  'country_code8',
  'party_id0',
  'id8',
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  59.2,
  CdrToken.new(
    'country_code8',
    'party_id4',
    TokenTypeEnum::OTHER,
    'contract_id0'
  ),
  AuthMethodEnum::COMMAND,
  'location_id2',
  'evse_uid8',
  'currency8',
  SessionStatusEnum::IDLING,
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
  'authorization_reference8',
  [
    AddOnFee.new(
      ChargeTypeEnum::TAX,
      'description6',
      251.98,
      35.08,
      AddOnFeeTypeEnum::HOURLY
    ),
    AddOnFee.new(
      ChargeTypeEnum::TAX,
      'description6',
      251.98,
      35.08,
      AddOnFeeTypeEnum::HOURLY
    )
  ],
  'connector_id4',
  [
    ChargingPeriod.new(
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      [
        CdrDimension.new(
          CdrDimensionTypeEnum::MAX_POWER,
          148.9
        ),
        CdrDimension.new(
          CdrDimensionTypeEnum::MAX_POWER,
          148.9
        )
      ],
      'tariff_id2'
    ),
    ChargingPeriod.new(
      DateTimeHelper.from_rfc3339('2016-03-13T12:52:32.123Z'),
      [
        CdrDimension.new(
          CdrDimensionTypeEnum::MAX_POWER,
          148.9
        ),
        CdrDimension.new(
          CdrDimensionTypeEnum::MAX_POWER,
          148.9
        )
      ],
      'tariff_id2'
    )
  ]
)
```

