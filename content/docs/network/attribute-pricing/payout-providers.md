---
weight: 228
title: "Attribute Pricing for Payout Providers"
description: "Charge a different rate for each type of payment: fill in a price table, update your integration, and send the table to t-0."
icon: "article"
date: "2026-12-01T00:00:00+00:00"
lastmod: "2026-12-29T00:00:00+00:00"
draft: false
toc: true
---

You can charge a different rate for each type of payment. For example, you can charge more when a person pays another person than when a business pays a business. You can also refuse a type of payment.

Today you have one rate for all payments in a band. That rate has to be safe for the riskiest payment you accept. With this optional feature, a lower-risk payment can get a better rate from you.

## How it works

1. You fill in a price table. It has a percentage for each type of payment.
2. You send the table to t-0, and t-0 enters it into the network.
3. You publish your quotes as you do today. Nothing changes there.
4. For each payment, the network changes your rate by the percentage for that type of payment.
5. The network sends you the rate it used and the type of the payment in the `PayOut` request. You check that the type is true.

## What you need to do

Follow these three steps:

1. [Fill in your price table.](#step-1-fill-in-your-price-table)
2. [Update your integration.](#step-2-update-your-integration)
3. [Send your price table to t-0.](#step-3-send-your-price-table-to-t-0)

## Step 1. Fill in your price table

You need one table for each currency you pay out.

The network describes a payment with two details: the **flow type** and the **party relationship**. Your table has one row for each option.

Start from this empty table:

| Detail             | Option      | Meaning                                              | Do you accept it? | Percentage | Default? |
|--------------------|-------------|------------------------------------------------------|-------------------|-----------:|----------|
| Flow type          | B2B         | A business pays a business.                          |                   |            |          |
| Flow type          | B2C         | A business pays a consumer.                          |                   |            |          |
| Flow type          | C2B         | A consumer pays a business.                          |                   |            |          |
| Flow type          | C2C         | A consumer pays a consumer.                          |                   |            |          |
| Party relationship | First party | The sender and the receiver are the same person or company. |             |            |          |
| Party relationship | Third party | The sender and the receiver are different people or companies. |          |            |          |

Fill in the three empty columns as follows.

### Column "Do you accept it?"

Write yes or no in each row.

If you write no, the network does not send you a payment that the requester marks as that type. A payment without a type can still reach you. [Part 3](#part-3-check-the-type-of-each-payment) shows you how to reject it.

### Column "Percentage"

For each row with a yes, write the percentage that the network adds to your price.

| You write | Name      | Effect                                                   |
|-----------|-----------|----------------------------------------------------------|
| `+0.30`   | surcharge | You pay out 0.30 % less pay-out currency for each USDT.  |
| `0.00`    |           | You pay out at the rate of your quote.                   |
| `-0.20`   | discount  | You pay out 0.20 % more pay-out currency for each USDT.  |

A percentage can have up to 2 decimal places. It has to be above −100 and below 100.

A payment has one flow type and one party relationship. The network adds the two percentages together. For example, +0.30 for B2C and +0.10 for third party make +0.40 for a B2C third-party payment.

This works the same for two surcharges, two discounts, or one of each:

| Flow type | Party relationship | Total |
|----------:|-------------------:|------:|
|     +0.30 |              +0.10 | +0.40 |
|     −0.20 |              −0.10 | −0.30 |
|     +0.30 |              −0.20 | +0.10 |

### Column "Default?"

A requester does not have to tell the network the type of a payment. For those payments, the network uses your default rate.

Mark one row of the flow type as the default. Mark one row of the party relationship as the default.

**Choose the row with your highest percentage as the default.** You know nothing about a payment without a type, so charge it your safest price.

### A filled-in example

This provider pays out BRL:

| Detail             | Option      | Do you accept it? | Percentage | Default? |
|--------------------|-------------|-------------------|-----------:|----------|
| Flow type          | B2B         | yes               |       0.00 |          |
| Flow type          | B2C         | yes               |      +0.30 | default  |
| Flow type          | C2B         | no                |            |          |
| Flow type          | C2C         | no                |            |          |
| Party relationship | First party | yes               |       0.00 |          |
| Party relationship | Third party | yes               |      +0.10 | default  |

The rate of this provider's quote is 5.20 BRL for 1 USDT. These are the rates the provider pays out at:

| The requester says the payment is | The network uses                         | Total percentage | Rate   |
|-----------------------------------|------------------------------------------|-----------------:|-------:|
| B2B, first party                  | B2B, first party                         |             0.00 | 5.2000 |
| B2B                               | B2B, and the default third party         |            +0.10 | 5.1948 |
| nothing                           | The defaults: B2C, third party           |            +0.40 | 5.1792 |
| C2C                               | Nothing. This provider does not accept C2C, so it does not get the payment. | | |

## Step 2. Update your integration

Do this before you send your table to t-0. It has three parts.

### Part 1. Upgrade the SDK

Upgrade to a release of the [t-0 SDK](../../../integration-guidance/introduction/#sdk---recommended-integration-approach) that has the `payout_rate` field.

If your server receives JSON, make sure it ignores fields it does not know.

### Part 2. Read `payout_rate` in the `PayOut` request

Each `PayOut` request has a `payout_rate` field. It has three parts:

| Field        | Content                                                                                         |
|--------------|-------------------------------------------------------------------------------------------------|
| `rate`       | Your rate for this payment, after the percentages.                                              |
| `fix`        | The `fix` of your quote. The percentages do not change it.                                      |
| `attributes` | The type of the payment. It has one entry for each detail in your table: one for the flow type and one for the party relationship. Each entry has the option and its percentage. |

For a B2B third-party payment in the example above, `payout_rate` looks like this:

| Field           | Value                                                                   |
|-----------------|-------------------------------------------------------------------------|
| `rate`          | 5.194800                                                                |
| `fix`           | the `fix` of your quote                                                 |
| `attributes[0]` | `flow_type`: `FLOW_TYPE_B2B`, `percent`: 0.00                           |
| `attributes[1]` | `party_relationship`: `PARTY_RELATIONSHIP_THIRD_PARTY`, `percent`: 0.10 |

The `amount` field of the `PayOut` request is the amount you pay out, as it is today.

### Part 3. Check the type of each payment

The network does not check the type of a payment. **You have to check it.** If you do not, a requester can say B2B for a consumer payment and get your B2B price.

Do this check for each `PayOut` request, before you answer.

1. **Find the real type of the payment in `travel_rule_data`.**
   - Flow type: look at the originator and the beneficiary. A legal person is a business. A natural person is a consumer.
   - Party relationship: are the originator and the beneficiary the same person or company?
2. **If the real type is one you do not accept, reject the payment.** Answer the `PayOut` with `Failed`. Do this also if the requester gave no type.
3. **Compare the real type with each entry in `payout_rate.attributes`.**
   - The option matches the real type: this entry is fine.
   - The option does not match, and the option is not your default: the requester gave a wrong type. Answer the `PayOut` with `Failed`. Write the name of the wrong field in `details`, for example `flow_type`.
   - The option does not match, and the option equals your default: the requester may not have told the network anything. Do not reject the payment for a wrong type. Your normal acceptance and compliance checks still apply.

If all entries are fine, answer the `PayOut` as you do today.

If you answer `Failed`, the network fails the payment. The requester sees your `details` and can send a new payment with the right type.

## Step 3. Send your price table to t-0

Send your table to t-0, one table for each currency.

t-0 enters the table into the network. From that moment, the network uses your table for new quotes and new payments.

You cannot enter or edit the table yourself. There is no API call and no dashboard page for it.

## How the network calculates your rate

```
your rate = rate of your quote × (1 − total percentage / 100)
```

The network rounds the result down to 6 decimal places.

Example: the rate of your quote is 5.200000 and the total percentage is +0.40.

```
5.200000 × (1 − 0.40 / 100) = 5.179200
```

The network adds the percentages first and applies the total once. It does not apply them one after the other.

## After a manual AML check

After the check, you approve the payment with `CompleteManualAmlCheck`. The network answers with `Approved` or `Rejected`.

- **`Approved`:** Pay out the `pay_out_amount` in the answer. The answer has a new `payout_rate`.
- **`Rejected`:** Do not pay out. This can happen after your approval, for example if you have no live quote that fits the payment.

The network sends no second `PayOut` request.

The new `payout_rate` uses the rate of your current quote, the quote that `pay_out_client_quote_id` names. The `attributes` and their percentages are the same as in the first `PayOut`. They stay the same even if you changed your price table during the check.

## The steps in a diagram

```mermaid
sequenceDiagram
    participant N as Network
    actor PP as Payout Provider

    autonumber
    N->>PP: PayOut(payout_rate)
    Note over PP: Check the type against<br>travel_rule_data
    alt The type is fine
        PP-->>N: Accepted
    else The type is wrong or not accepted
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
- Values: [`FlowType`](../../../integration-guidance/api-reference/common_payment_attribute/#tzero-v1-common-FlowType), [`PartyRelationship`](../../../integration-guidance/api-reference/common_payment_attribute/#tzero-v1-common-PartyRelationship).
- Manual AML: [`CompleteManualAmlCheckResponse.Approved`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-CompleteManualAmlCheckResponse-Approved).
