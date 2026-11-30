
# Cdr Token

Token information used to start a charging session, containing all relevant information to identify the unique token.

## Structure

`CdrToken`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `country_code` | `String` | Required | ISO-3166 alpha-2 country code of the eMSP that 'owns' this Token.<br><br>**Constraints**: *Minimum Length*: `2`, *Maximum Length*: `2` |
| `party_id` | `String` | Required | ID of the eMSP that 'owns' this Token (following the ISO-15118 standard).<br><br>**Constraints**: *Minimum Length*: `3`, *Maximum Length*: `3` |
| `type` | [`TokenTypeEnum`](../../doc/models/token-type-enum.md) | Required | The type of token. |
| `contract_id` | `String` | Required | Uniquely identifies the EV Driver contract token within the eMSP's platform (and suboperator platforms). Recommended to follow the specification for eMA ID from "E-mobility ID-codes: the purpose of IDs, ID usage and ID format" (https://evroaming.org/contract-evse-ids/).<br><br>**Constraints**: *Maximum Length*: `36` |

## Example

```ruby
cdr_token = CdrToken.new(
  'country_code8',
  'party_id4',
  TokenTypeEnum::OTHER,
  'contract_id0'
)
```

