
# Signed Data

This class contains all the information of the signed data. Which encoding method is used,
if needed, the public key and a list of signed values.

## Structure

`SignedData`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `encoding_method` | `String` | Required | The name of the encoding used in the SignedData field. This is the name given to the encoding by a company or group of companies.<br><br>**Constraints**: *Maximum Length*: `36` |
| `encoding_method_version` | `Integer` | Optional | Version of the EncodingMethod (when applicable). |
| `public_key` | `String` | Optional | Public key used to sign the data, base64 encoded.<br><br>**Constraints**: *Maximum Length*: `512` |
| `signed_values` | [`Array[SignedValue]`](../../doc/models/signed-value.md) | Required | One or more signed values.<br><br>**Constraints**: *Minimum Items*: `1` |
| `url` | `String` | Optional | URL that can be shown to an EV driver. This URL gives the EV driver the possibility to check the signed data from a charging session.<br><br>**Constraints**: *Maximum Length*: `512` |

## Example

```ruby
signed_data = SignedData.new(
  'encoding_method8',
  [
    SignedValue.new(
      'nature2',
      'plain_data4',
      'signed_data0'
    )
  ],
  174,
  'public_key0',
  'url0'
)
```

