
# Emaid

## Structure

`Emaid`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `emaid` | `String` | Required | The eMAID string |
| `vin` | `String` | Optional | Vehicle Identification Number |
| `pcid` | `String` | Optional | Payment Contract ID |
| `pki_contract_start_date` | `DateTime` | Optional | PKI contract start date |
| `pki_contract_end_date` | `DateTime` | Optional | PKI contract end date |
| `type_of_emaid` | [`TypeOfEmaidEnum`](../../doc/models/type-of-emaid-enum.md) | Required | The type of eMAID. |
| `status` | [`Status2Enum`](../../doc/models/status-2-enum.md) | Required | - |

## Example

```ruby
emaid = Emaid.new(
  'EMAID-0012345678',
  TypeOfEmaidEnum::PLUG_AND_CHARGE,
  Status2Enum::DEACTIVATED,
  '1HGCM82633A123456',
  'PCID-A1B2C3D4E5',
  DateTimeHelper.from_rfc3339('2026-01-01T00:00:00Z'),
  DateTimeHelper.from_rfc3339('2026-12-31T00:00:00Z')
)
```

