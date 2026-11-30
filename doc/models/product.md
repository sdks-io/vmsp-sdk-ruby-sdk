
# Product

List of subscription products associated with the user account.

## Structure

`Product`

## Fields

| Name | Type | Tags | Description |
|  --- | --- | --- | --- |
| `service_product_id` | `String` | Required | Unique identifier for the service product. |
| `service_name` | `String` | Required | Name of the service. |
| `service_provider_name` | `String` | Required | Name of the service provider. |
| `subscribed_on` | `DateTime` | Required | Timestamp when the service was subscribed to. |
| `subscription_valid_upto` | `DateTime` | Optional | Date until which the subscription is valid. |
| `subscription_next_payment` | `DateTime` | Optional | Date of the next payment. |
| `subscription_fee` | `Float` | Optional | Subscription fee amount. |
| `currency` | `String` | Optional | Currency code (ISO 4217). |
| `subscription_renewal_cadence` | [`SubscriptionRenewalCadenceEnum`](../../doc/models/subscription-renewal-cadence-enum.md) | Optional | Subscription renewal frequency. |
| `discount` | `Float` | Required | Discount value associated with the product. |

## Example

```ruby
product = Product.new(
  'ionna-premium',
  'IONNA Premium',
  'ChargingNetwork',
  DateTimeHelper.from_rfc3339('2026-01-01T00:00:00Z'),
  10,
  DateTimeHelper.from_rfc3339('2026-12-31T00:00:00Z'),
  DateTimeHelper.from_rfc3339('2026-12-31T00:00:00Z'),
  50,
  'USD',
  SubscriptionRenewalCadenceEnum::NO_RENEWAL
)
```

