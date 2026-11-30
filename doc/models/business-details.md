
# Business Details

Business details of an operator, suboperator, or owner.

## Structure

`BusinessDetails`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `name` | `String` | Required | Name of the operator.<br><br>**Constraints**: *Maximum Length*: `100` |
| `website` | `String` | Optional | Link to the operator's website. |
| `logo` | [`Image`](../../doc/models/image.md) | Optional | This class references an image related to an EVSE in terms of a file name or url.<br>Per charge point an unlimited number of images of each type is allowed.<br>Recommended are at least two images where one is a network or provider logo and the second is a station photo. |

## Example

```ruby
business_details = BusinessDetails.new(
  'name8',
  'website6',
  Image.new(
    'url8',
    ImageCategoryEnum::OTHER,
    'type6',
    'thumbnail0',
    88,
    60
  )
)
```

