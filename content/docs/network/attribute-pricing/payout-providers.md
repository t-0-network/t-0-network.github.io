---
weight: 228
title: "Pricing for Payout Providers"
description: "The table a Payout Provider agrees on with t-0, and the checks it runs on each payout."
icon: "article"
date: "2026-12-01T00:00:00+00:00"
lastmod: "2026-12-01T00:00:00+00:00"
draft: false
toc: true
---

As a Payout Provider, you agree with t-0 on a percent for each kind of payment, and you check the values that each payout declares. [Pricing Overview](../overview/) explains how the network picks the values.

## Agree on a table

Agree with t-0 on a table for each pay-out currency: a percent for each value that you accept, and one default for each attribute that has rows. t-0 enters the table into the network. A change to your table applies to the quotes and payments that the network creates after the change ([When the network locks the values](../overview/#when-the-network-locks-the-values)).

The network applies your default to each payment that declares no value for the attribute. Pick a default whose percent you accept for any such payment. To refuse a value of an attribute in your table, leave out the row of that value ([A value without a row](../overview/#a-value-without-a-row)). To accept any value of an attribute with no adjustment, leave out all its rows ([An attribute without rows](../overview/#an-attribute-without-rows)).

t-0 adds a row for a new attribute or value after you upgrade to a release of the [t-0 SDK](../../../integration-guidance/introduction/#sdk---recommended-integration-approach) that includes it. An older release cannot read that value in `payout_rate`.

## How the network computes your rate

The network computes your rate for a payout with this formula:

```
adjusted rate = published rate × (1 − sum of percents / 100)
```

The network rounds the adjusted rate down to 6 decimal places. The adjustments do not change `fix`.

For the [example table](../overview/#example) and a published BRL rate of 5.200000, the network computes these rates:

| Values that apply                    | Sum of percents | Your rate (`payout_rate.rate`) |
|--------------------------------------|----------------:|-------------------------------:|
| B2C (default), third party (default) |         +0.40 % |                       5.179200 |
| B2B, third party (default)           |         +0.10 % |                       5.194800 |
| B2B, first party                     |          0.00 % |                       5.200000 |

The percents add up and do not compound: +0.30 % and +0.10 % give 5.20 × (1 − 0.40 / 100) = 5.179200. Compounding these percents would give 5.179215.

A published rate of 0.306512 at +0.40 % gives 0.305285952, and the network rounds it down to 0.305285.

## What you receive

`PayoutRequest.payout_rate` carries the rate of the payout:

| Field        | Holds                                                                                                                                          |
|--------------|------------------------------------------------------------------------------------------------------------------------------------------------|
| `rate`       | Your published rate after the adjustments. Without adjustments, it equals the rate of your quote.                                              |
| `fix`        | The `fix` of your quote. The adjustments do not change it.                                                                                    |
| `attributes` | One entry for each attribute of your table: the value that applied and its percent, a percent of zero included. Empty if you had no table for the pay-out currency when the network created the payment. |

The network sends no entry for an attribute without rows in your table. To receive the value of such an attribute and keep your rate unchanged, agree with t-0 on a row at 0.00 % for each value of the attribute, and on a default. The network sends an entry with the value, and you can check it.

`payout_rate` does not carry your published rate. Look it up by `PayoutRequest.client_quote_id` in the quotes you published.

For the row "B2B, third party (default)" of the example, `payout_rate` holds:

| Field           | Value                                                            |
|-----------------|------------------------------------------------------------------|
| `rate`          | 5.194800                                                         |
| `fix`           | the `fix` of your quote                                          |
| `attributes[0]` | `flow_type`: `FLOW_TYPE_B2B`, `percent`: 0.00                    |
| `attributes[1]` | `party_relationship`: `PARTY_RELATIONSHIP_THIRD_PARTY`, `percent`: 0.10 |

## Check the values

Check the values before you answer the `PayOut`. For each entry in `attributes`, look up your default for that attribute in the table in force at the creation of the payment, not in a later one.

- A value that differs from that default came from a declaration, in the request or in the Payout Requester's profile. Check it against the payment data, such as the travel rule data.
- A value equal to that default may be your default itself, which the payment did not declare, and `payout_rate` does not show which. Treat such a value as your own assumption: the Payout Requester does not confirm your default.

To check the flow type, compare it with the person types of the originator and the beneficiary in the travel rule data, following the mapping in [Attributes and values](../overview/#attributes-and-values).

If a declared value is wrong, answer the `PayOut` with `Failed` and name the attribute in `details`, for example `flow_type`. The network fails the payment and passes `details` on to the Payout Requester. For what the network checks, see [Who checks a value](../overview/#who-checks-a-value).

## After a manual AML approval

After a manual AML check, you approve the payment with `CompleteManualAmlCheck`. The network sends no second `PayOut`. If the network answers with `CompleteManualAmlCheckResponse.Approved`, the response carries a `payout_rate` with a recomputed `rate` and `fix` and the same `attributes` as the `PayOut`. The network takes the rate of the quote that `pay_out_client_quote_id` names, which can differ from the quote of the `PayOut`, and applies the percents of the payment with the same [formula](#how-the-network-computes-your-rate). The network keeps those percents if t-0 changes your table during the AML check ([When the network locks the values](../overview/#when-the-network-locks-the-values)).

## Flow diagram

```mermaid
sequenceDiagram
    participant N as Network
    actor PP as Payout Provider

    autonumber
    N->>PP: PayOut(payout_rate)
    Note over PP: Check each value that differs<br>from your default
    alt Every value is correct
        PP-->>N: Accepted
    else A value is wrong
        PP-->>N: Failed(details)
        Note over N: The network fails the payment<br>and tells the Payout Requester
    else A manual AML check is needed
        PP-->>N: ManualAmlCheck
        PP->>+N: CompleteManualAmlCheck(Approved)
        N-->>-PP: Approved(payout_rate)
    end
```

## Reference

- [`PayoutRequest`](../../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-PayoutRequest), [`PayoutRate`](../../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-PayoutRate), [`PayoutResponse.Failed`](../../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-PayoutResponse-Failed).
- Values: [`FlowType`](../../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-FlowType), [`PartyRelationship`](../../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-PartyRelationship).
- Manual AML: [`CompleteManualAmlCheckResponse.Approved`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-CompleteManualAmlCheckResponse-Approved).
