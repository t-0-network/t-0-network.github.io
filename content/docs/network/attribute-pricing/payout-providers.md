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

Agree with t-0 on a table for each pay-out currency: a percent for each value that you accept, and one default for each attribute. t-0 enters the table. t-0 enters a row for a new attribute or value after you run a provider-sdk release that has it, so that you can read the value in `payout_rate`. For the effect of a change, see [When the network fixes the values](../overview/#when-the-network-fixes-the-values).

Pick as the default a value that you accept for a payment that declares no value. To refuse a value of an attribute in your table, leave out the row of that value ([A value without a row](../overview/#a-value-without-a-row)). To accept any value of an attribute with no adjustment, leave out all its rows ([An attribute without rows](../overview/#an-attribute-without-rows)).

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
| `attributes` | One entry for each attribute of your table: the value that applied and its percent, a percent of zero included. Empty if the pay-out currency had no table when the network created the payment. |

An attribute without rows in your table has no entry in `attributes`. A row at 0.00 % gives a different result: the attribute gets an entry, and you receive its value to check.

`payout_rate` does not carry your published rate. Find it through `client_quote_id`.

For the row "B2B, third party (default)" of the example, `payout_rate` holds:

| Field           | Value                                                            |
|-----------------|------------------------------------------------------------------|
| `rate`          | 5.194800                                                         |
| `fix`           | the `fix` of your quote                                          |
| `attributes[0]` | `flow_type`: `FLOW_TYPE_B2B`, `percent`: 0.00                    |
| `attributes[1]` | `party_relationship`: `PARTY_RELATIONSHIP_THIRD_PARTY`, `percent`: 0.10 |

## Check the values

Compare each value in `attributes` with your default for its attribute in the table in force when the network created the payment.

- A value that differs from that default came from a declaration, in the request or in the Payout Requester's profile. Check it against the payment data.
- A value equal to that default may carry no declaration: the network applies the default when the payment declares no value.

If a value is wrong, answer the `PayOut` with `Failed` and name the attribute in `details`. The network fails the payment and passes `details` on to the Payout Requester. For what the network checks, see [Who checks a value](../overview/#who-checks-a-value).

## After a manual AML approval

You approve a payment after a manual AML check with `CompleteManualAmlCheck`, and the network sends no new `PayOut`. If the network answers with `CompleteManualAmlCheckResponse.Approved`, its `payout_rate` carries the new `rate` and `fix` and the same `attributes` as the `PayOut`. The network builds the new `rate` from your current published rate and the percents of the payment, as the [formula](#how-the-network-computes-your-rate) shows. A later change to your table does not reach the payment ([When the network fixes the values](../overview/#when-the-network-fixes-the-values)).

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
