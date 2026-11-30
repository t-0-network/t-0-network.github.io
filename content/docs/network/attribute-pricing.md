---
weight: 225
title: "Attribute-based pricing"
description: "How a Payout Provider sets a different rate for each kind of payment, and what each side sends and receives."
icon: "article"
date: "2026-11-30T00:00:00+00:00"
lastmod: "2026-11-30T00:00:00+00:00"
draft: false
toc: true
---

A Payout Provider can set a different rate for a payout depending on who sends the payment and who receives it. For example, a provider can make a payout to a consumer (B2C) cost more than a payout to a business (B2B). The provider agrees with t-0 on a percent for each such value, and the network applies these percents to the provider's published rate for each payment.

## Attributes and values

An attribute is a property of a payment. A value is one answer to an attribute. The network supports two attributes:

| Attribute           | Value                            | Meaning                                                         |
|---------------------|----------------------------------|-----------------------------------------------------------------|
| `FlowType`          | `FLOW_TYPE_B2B`                  | The originator is a business and the beneficiary is a business. |
|                     | `FLOW_TYPE_B2C`                  | The originator is a business and the beneficiary is a consumer. |
|                     | `FLOW_TYPE_C2B`                  | The originator is a consumer and the beneficiary is a business. |
|                     | `FLOW_TYPE_C2C`                  | The originator is a consumer and the beneficiary is a consumer. |
| `PartyRelationship` | `PARTY_RELATIONSHIP_FIRST_PARTY` | The originator and the beneficiary are the same entity.         |
|                     | `PARTY_RELATIONSHIP_THIRD_PARTY` | The originator and the beneficiary are different entities.      |

This page uses the short names B2B, B2C, C2B, C2C, first party and third party. The API reference holds the full catalog: [`PaymentAttributes`](../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-PaymentAttributes) lists the attributes, and each attribute enum lists its values.

## Example

A Payout Provider pays out BRL and agrees on this table with t-0:

| Attribute          | Value                 | Percent |
|--------------------|-----------------------|--------:|
| Flow type          | B2B                   |    0.00 |
| Flow type          | B2C (default)         |   +0.30 |
| Party relationship | first party           |    0.00 |
| Party relationship | third party (default) |   +0.10 |

The table has no row for C2B or C2C. The provider publishes a BRL rate of 5.20. The last column below is `payout_rate.rate`: the rate that the Payout Provider receives with the payout.

| The payment sends                                                                  | Values that apply                    | Sum of percents | Payout Provider's rate (`payout_rate.rate`) |
|------------------------------------------------------------------------------------|--------------------------------------|----------------:|---------------------------------------------|
| No `attributes`, and the Payout Requester has no profile                           | B2C (default), third party (default) |         +0.40 % | 5.179200                                    |
| `flow_type = FLOW_TYPE_B2B`                                                        | B2B, third party (default)           |         +0.10 % | 5.194800                                    |
| `flow_type = FLOW_TYPE_B2B`, `party_relationship = PARTY_RELATIONSHIP_FIRST_PARTY` | B2B, first party                     |             0 % | 5.200000                                    |
| `flow_type = FLOW_TYPE_C2C`                                                        | C2C has no row                       |             n/a | The network does not offer this provider.   |

## Where a value comes from

For each Payout Provider, the network picks one value for each attribute in that provider's table. The flowchart shows the steps for one attribute and one provider.

```mermaid
flowchart TD
    A{"Provider's table has rows<br>for this attribute?"}
    A -- No --> B["The network ignores the attribute for this provider"]
    A -- Yes --> C{"Request sets<br>a value?"}
    C -- Yes --> R["Take the value from the request"]
    C -- No --> P{"Profile sets<br>a value?"}
    P -- Yes --> Q["Take the value from the profile"]
    P -- No --> D["Take the provider's default"]
    R --> E{"Table has a row<br>for the value?"}
    Q --> E
    E -- Yes --> F["Apply the percent of that row"]
    D --> F
    E -- No --> G["The network does not offer this provider"]
```

A profile holds the values that t-0 agrees on with a Payout Requester: at most one value for each attribute. The same profile applies to every pay-out currency.

## How the network computes the rate

The network adds up the percents of the values that apply and applies the sum to the provider's published rate:

```
adjusted rate = published rate × (1 − sum of percents / 100)
```

The network rounds the adjusted rate down to 6 decimal places. A published rate of 0.306512 at +0.40 % gives 0.305285952, and the network rounds it down to 0.305285.

The network adds the percents and does not multiply them. In the example, +0.30 % and +0.10 % give 5.20 × (1 − 0.40 / 100) = 5.179200. Applied one after the other, they would give 5.179215.

A plus percent is a surcharge and lowers the rate. A minus percent is a discount and raises the rate. A percent of zero leaves the rate as it is. The adjustments do not change `fix`.

The network applies the adjustments before it checks the band and picks a provider, as in [Quote management](../quote-management/#how-the-network-picks-a-pay-out-quote). The quotes that a Payout Requester receives reflect these adjustments.

## Rules at a glance

- A value in the request has priority over the profile. The profile has priority over the provider's default.
- The network does not offer a provider that has no row for a value of the payment. That provider is absent from `all_quotes`, and `CreatePayment` with its `quote_id` fails with `REASON_QUOTE_NOT_FOUND`. If no provider takes the payment, `GetQuote` and `CreatePayment` fail with `REASON_QUOTE_NOT_FOUND`.
- An attribute without rows in a provider's table has no effect on that provider. The network ignores any value of that attribute for that provider.
- A table belongs to one Payout Provider and one pay-out currency. A currency without a table gets no adjustments.
- A quote does not lock the adjustments. `CreatePayment` computes the rate from its own `attributes` and from the table in force at creation, with or without `quote_id`. A table change reaches the quotes that the Payout Requester holds.
- A created payment keeps the values and percents that applied at its creation. A later table change does not change its rate. After a manual AML approval, the network takes the provider's current published rate and applies the same percents to it.
- If a set field holds `UNSPECIFIED` or an unknown enum number, the request fails with `InvalidArgument`.

## From quote to payout

```mermaid
sequenceDiagram
    actor PR as Payout Requester
    participant N as Network
    actor PP as Payout Provider

    autonumber
    PR->>+N: GetQuote(attributes)
    N-->>-PR: all_quotes
    PR->>+N: CreatePayment(attributes)
    N-->>N: Compute the rate from attributes and the current table
    N-->>-PR: Accepted
    N->>PP: PayOut(payout_rate)
    PP-->>PP: Check the declared values
    alt Every value is correct
        PP-->>N: Accepted
    else A value is wrong
        PP-->>N: Failed(details)
        N->>PR: UpdatePayment Failed(REASON_REJECTED_BY_BENEFICIARY, details)
    end
```

The network computes the rate again at `CreatePayment`. The values of the payment come from `CreatePayment`. The network does not carry over the values of `GetQuote`.

## For Payout Requesters

- Send `attributes` in `GetQuote` and in `CreatePayment`. Each field is optional. For a field that you leave out and that your profile does not set, each provider applies its own default, and two providers can apply different values.
- Send the same values to `CreatePayment` as to `GetQuote`. With other values, the rate can differ, the payment can exceed the band of the pinned quote (`REASON_AMOUNT_EXCEEDS_QUOTE_BAND`), or the network can stop offering a provider that has no row for a new value (`REASON_QUOTE_NOT_FOUND`). If the provider's table changes between the two calls, the rate can differ with the same values.
- To avoid sending the values in each request, agree on a profile with t-0.
- You confirm that each value you send, and each value in your profile, is correct. The Payout Provider checks the values against the payment data. For a wrong value, the provider rejects the payout. You receive `UpdatePayment` with `Failed`, the reason `REASON_REJECTED_BY_BENEFICIARY`, and the attribute named in `details`.
- Send the corrected payment with a new `payment_client_id`. A retry with the same `payment_client_id` and a different value fails with `AlreadyExists`.
- You see the rate and amounts of each quote. You do not see the provider's published rate or its percents.

## For Payout Providers

- Agree with t-0 on a table for each pay-out currency: a percent for each value that you accept, and one default for each attribute. t-0 enters the table. A change applies from the next quote and payment.
- Pick as the default a value that you accept for a payment that declares no value. The network applies the default to each payment where neither the request nor the profile sets the attribute. For example, pick B2C if B2C costs you more.
- If your table has no row for a value, the network does not send you the payments that declare that value. The network sends you a payment without a value at your default.
- `PayoutRequest.payout_rate` carries these fields:
  - `rate`: your published rate after the adjustments;
  - `fix`: the `fix` of your quote, unchanged;
  - `attributes`: the value and the percent for each attribute of your table, a percent of zero included.
- Find your published rate through `client_quote_id`.
- After a manual AML approval, `CompleteManualAmlCheckResponse.Approved.payout_rate` carries the new `rate` and `fix`, and the same `attributes` as the `PayOut`.
- Compare each value with your default that was in force when the network created the payment. The Payout Requester declared each value that differs from that default: check it against the payment data. A value equal to your default may come from the default itself, with no declaration.
- For a wrong value, answer the `PayOut` with `Failed` and name the attribute in `details`.

## Reference

- Request side: [`PaymentAttributes`](../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-PaymentAttributes), [`GetQuoteRequest`](../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-GetQuoteRequest), [`CreatePaymentRequest`](../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-CreatePaymentRequest).
- Values: [`FlowType`](../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-FlowType), [`PartyRelationship`](../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-PartyRelationship).
- Provider side: [`PayoutRate`](../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-PayoutRate), [`PayoutRequest`](../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-PayoutRequest), [`CompleteManualAmlCheckResponse.Approved`](../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-CompleteManualAmlCheckResponse-Approved).
