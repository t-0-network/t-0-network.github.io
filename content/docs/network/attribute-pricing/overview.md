---
weight: 226
title: "Pricing Overview"
description: "A Payout Provider sets a rate for each kind of payment, and the network picks the values."
icon: "article"
date: "2026-12-01T00:00:00+00:00"
lastmod: "2026-12-01T00:00:00+00:00"
draft: false
toc: true
---

A Payout Provider can set a different rate for a payout depending on who sends the payment and who receives it. For example, a provider can set one rate for a payout to a consumer (B2C) and another rate for a payout to a business (B2B). The provider agrees with t-0 on a percent for each kind of payment, and the network applies these percents to the provider's published rate.

The percents on these pages are examples. Each Payout Provider agrees on its own percents with t-0.

Each role has a page with the steps it takes:

- You request payouts: [Pricing for Payout Requesters](../payout-requesters/).
- You pay out: [Pricing for Payout Providers](../payout-providers/).

## Attributes and values

An attribute is a property of a payment. A value is one of the options an attribute can take. The network supports two attributes:

| Attribute           | Value                            | Meaning                                                         |
|---------------------|----------------------------------|-----------------------------------------------------------------|
| `FlowType`          | `FLOW_TYPE_B2B`                  | The originator is a business and the beneficiary is a business. |
|                     | `FLOW_TYPE_B2C`                  | The originator is a business and the beneficiary is a consumer. |
|                     | `FLOW_TYPE_C2B`                  | The originator is a consumer and the beneficiary is a business. |
|                     | `FLOW_TYPE_C2C`                  | The originator is a consumer and the beneficiary is a consumer. |
| `PartyRelationship` | `PARTY_RELATIONSHIP_FIRST_PARTY` | The originator and the beneficiary are the same entity.         |
|                     | `PARTY_RELATIONSHIP_THIRD_PARTY` | The originator and the beneficiary are different entities.      |

For the flow type, a business is a legal person in the travel rule data, and a consumer is a natural person. A sole trader is a natural person and counts as a consumer, so a payout to a sole trader is B2C or C2C.

First party covers, for example, a person who sends money to their own account in another country. These pages use the short names B2B, B2C, C2B, C2C, first party and third party. The API reference holds the full catalog: [`PaymentAttributes`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-PaymentAttributes) lists the attributes, and [`FlowType`](../../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-FlowType) and [`PartyRelationship`](../../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-PartyRelationship) list their values.

## A provider's table

A Payout Provider agrees with t-0 on one table for each pay-out currency. The table gives a percent for each value that the provider accepts. For each attribute with rows, the table marks one value as the default. In a pay-out currency without a table, the network uses the provider's published rate as it is.

## How adjustments change the rate

A provider's rate is the amount of pay-out currency for one USD. A plus percent is a surcharge: the provider gives less pay-out currency for one USD, so its rate goes down. A minus percent is a discount: the provider gives more pay-out currency for one USD, so its rate goes up. A percent of zero leaves the rate as it is.

The network adds up the percents of the values that apply to a payment and applies the sum to the provider's published rate. [Pricing for Payout Providers](../payout-providers/#how-the-network-computes-your-rate) gives the formula and the rounding.

The network applies the adjustments before it checks the band and picks a provider, as in [Quote Management](../../quote-management/#how-the-network-picks-a-pay-out-quote).

## Where a value comes from

For each Payout Provider, the network picks one value for each attribute in that provider's table. It takes the value from the first of these sources that has one:

1. the request;
2. the Payout Requester's profile;
3. the provider's default.

A profile holds the values that t-0 agrees on with a Payout Requester: at most one value for each attribute. [Pricing for Payout Requesters](../payout-requesters/#your-profile) explains what a profile gives a Payout Requester. Each provider has its own defaults, so two providers can apply different values to the same payment.

The flowchart shows the steps for one attribute and one provider.

```mermaid
flowchart TD
    A{"Does the provider's table<br>have rows for this attribute?"}
    A -- No --> B["The network adds no adjustment<br>and keeps the provider in the selection"]
    A -- Yes --> C{"Does the request<br>set a value?"}
    C -- Yes --> R["The network takes<br>the value of the request"]
    C -- No --> P{"Does the profile<br>set a value?"}
    P -- Yes --> Q["The network takes<br>the value of the profile"]
    P -- No --> D["The network takes<br>the provider's default"]
    R --> E{"Does the table have<br>a row for the value?"}
    Q --> E
    E -- Yes --> F["The network applies<br>the percent of that row"]
    D --> F
    E -- No --> G["The network leaves<br>this provider out"]
```

### An attribute without rows

If a provider's table has no rows for an attribute, the network keeps that provider in the selection for any value of the attribute and adds no adjustment for it.

### A value without a row

If a provider's table has rows for an attribute but none for the value that applies to a payment, the network leaves that provider out for the payment.

## Example

A Payout Provider pays out BRL and agrees on this table with t-0:

| Attribute          | Value                 | Percent |
|--------------------|-----------------------|--------:|
| Flow type          | B2B                   |    0.00 |
| Flow type          | B2C (default)         |   +0.30 |
| Party relationship | first party           |    0.00 |
| Party relationship | third party (default) |   +0.10 |

The table has no row for C2B or C2C. The next table shows the values that apply to different payments and whether the network offers this provider.

| The request sets  | The profile sets | Values that apply                    | Sum of percents | Offered                       |
|-------------------|------------------|--------------------------------------|----------------:|-------------------------------|
| nothing           | nothing          | B2C (default), third party (default) |         +0.40 % | yes                           |
| B2B               | nothing          | B2B, third party (default)           |         +0.10 % | yes                           |
| B2B, first party  | nothing          | B2B, first party                     |          0.00 % | yes                           |
| nothing           | B2B              | B2B, third party (default)           |         +0.10 % | yes                           |
| B2C               | B2B              | B2C, third party (default)           |         +0.40 % | yes                           |
| C2B or C2C        | nothing          | C2B or C2C                           |             n/a | no: the table has no row for it |

[Pricing for Payout Providers](../payout-providers/#how-the-network-computes-your-rate) shows the provider's rate for these rows.

## Who checks a value

The network checks one thing: that each value in a request is one of the values in [Attributes and values](#attributes-and-values). It does not compare a value with the payment data, and it does not derive a value from the payment data.

For the duties of each role, see [What you confirm](../payout-requesters/#what-you-confirm) on the requesters page and [Check the values](../payout-providers/#check-the-values) on the providers page.

## When the network locks the values

The network does not lock the values or the percents at the quote. The network recomputes the rate when it creates a payment, from the values of the payment and the provider's table in force at that moment.

A created payment keeps the values and percents that applied at its creation. A later change to the provider's table or to the Payout Requester's profile does not change it. A manual AML approval can change the rate of a payment but keeps its percents ([After a manual AML approval](../payout-providers/#after-a-manual-aml-approval)).
