---
weight: 227
title: "Attribute Pricing for Payout Requesters"
description: "Tell the network the type of each payment you send, in the dashboard or over the API, and get the rate for that type."
icon: "article"
date: "2026-12-01T00:00:00+00:00"
lastmod: "2026-12-29T00:00:00+00:00"
draft: false
toc: true
---

Some Payout Providers charge a different rate for each type of payment. For example, a provider can charge less when a business pays a business than when a person pays a person.

To get the rate for your type of payment, tell the network the type. We recommend that you tell the network the type of each payment, but you do not have to. If you do not, each provider guesses the type. Most providers guess the type with their highest price, so you could pay more than you need to.

## What you tell the network

### 1. Flow type: who pays whom

The first letter is the originator, the party that sends the money. The second letter is the beneficiary, the party that receives it.

| Flow type | Meaning                     |
|-----------|-----------------------------|
| B2B       | A business pays a business. |
| B2C       | A business pays a consumer. |
| C2B       | A consumer pays a business. |
| C2C       | A consumer pays a consumer. |

A company is a business. A private person is a consumer. A sole trader is a private person, so a sole trader counts as a consumer.

### 2. Party relationship: the same party or two parties

| Party relationship | Meaning                                                               |
|--------------------|-----------------------------------------------------------------------|
| First party        | The originator and the beneficiary are the same person or company.    |
| Third party        | The originator and the beneficiary are different people or companies. |

### Examples

| The payment                                                  | Flow type | Party relationship |
|--------------------------------------------------------------|-----------|--------------------|
| A company pays an invoice from a supplier.                   | B2B       | Third party        |
| A company moves money to its own account in another country. | B2B       | First party        |
| A company pays a freelancer who is a sole trader.            | B2C       | Third party        |
| A person sends money to a relative.                          | C2C       | Third party        |
| A person moves money to their own account in another country. | C2C       | First party        |

The Payout Provider checks the type you give. It compares the type with the originator and the beneficiary in the travel rule data of your payment. If the type is wrong, the provider rejects the payment and the payment fails, so ensure that the types you give and the travel rule data you send match up.

## How to do it in the dashboard

1. Open **New payment**.
2. On the **Quotes** step, choose the currency and enter the amount.
3. Look for **Pricing basis**, below the amount. It has two groups of options: **Flow type** and **Party relationship**.
4. In each group, select the option that is true for your payment.
5. The list of quotes updates with the rates for your payment type. Choose a quote and continue.

After you create the payment, the payment's page shows the options you sent, under **Pricing basis**.

### If you do not see Pricing basis

No provider for that currency charges by type of payment. You have nothing to select. Continue as normal.

## How to do it with the API

You send the type in a field called `attributes`.

### Send `attributes` with `GetQuote`

Add `attributes` to your `GetQuoteRequest`. This example, in protobuf text format, is for a business that pays its own account:

```text
attributes {
  flow_type: FLOW_TYPE_B2B
  party_relationship: PARTY_RELATIONSHIP_FIRST_PARTY
}
```

These are the values you can send:

| Field                | Values                                                                 |
|----------------------|------------------------------------------------------------------------|
| `flow_type`          | `FLOW_TYPE_B2B`, `FLOW_TYPE_B2C`, `FLOW_TYPE_C2B`, `FLOW_TYPE_C2C`     |
| `party_relationship` | `PARTY_RELATIONSHIP_FIRST_PARTY`, `PARTY_RELATIONSHIP_THIRD_PARTY`     |

The quotes in the response have the rates for your payment type.

### Send the same `attributes` with `CreatePayment`

Add the same `attributes` to your `CreatePaymentRequest`.

**The network does not copy `attributes` from the quote, even if you send `quote_id`**. If you leave `attributes` out of `CreatePayment`, the network treats the payment as if you gave no type. The rate of the payment can then be worse than the rate of your quote.

### Read the result

`CreatePayment` returns the amounts of the payment. `UpdatePayment` with `Accepted` carries the final rate and amounts.

### The steps in a diagram

```mermaid
sequenceDiagram
    actor PR as Payout Requester
    participant N as Network

    autonumber
    PR->>+N: GetQuote(attributes)
    N-->>-PR: all_quotes
    PR->>+N: CreatePayment(quote_id, attributes)
    N-->>-PR: Accepted
    Note over N: The Payout Provider checks the payment type
    alt The type is right
        N->>PR: UpdatePayment(Confirmed)
    else The type is wrong
        N->>PR: UpdatePayment(Failed, REASON_REJECTED_BY_BENEFICIARY, details)
        PR->>+N: CreatePayment(new payment_client_id, corrected attributes)
        N-->>-PR: Accepted
    end
```

## API errors and how to fix them

### `InvalidArgument`

**Why:** You sent `FLOW_TYPE_UNSPECIFIED`, `PARTY_RELATIONSHIP_UNSPECIFIED`, or a number that is not in the list of values.

**Fix:** Send a value from the table in [Send `attributes` with `GetQuote`](#send-attributes-with-getquote). If you do not know a value, leave that field out.

### `REASON_QUOTE_NOT_FOUND` with cause `QUOTE_NOT_FOUND_CAUSE_ATTRIBUTE_VALUE_NOT_ACCEPTED`

You find the cause in `failure.cause`, on `GetQuote` and on `CreatePayment`.

**Why:** A provider does not accept the type of payment you sent. The error does not say which of the two values the provider refused.

**Fix:**

1. Check both values in `attributes`. If one is wrong, correct it and send the call again.
2. If both are right and you sent `quote_id` with `CreatePayment`: the provider of that quote does not accept your payment type. Call `GetQuote` with the same `attributes` to get a quote from another provider.
3. If both are right and you sent no `quote_id`: no provider available to you accepts your payment type. Contact t-0.

After this error, send `CreatePayment` again with the same `payment_client_id`. The failed call created no payment. If you use a new `payment_client_id`, the network can pay out twice.

### `REASON_AMOUNT_EXCEEDS_QUOTE_BAND` on `CreatePayment`

**Why:** Each quote has a maximum amount. The rate of your payment is worse than the rate of your quote, so the payment now costs more USDT than the quote allows. This happens if you sent different `attributes` to `GetQuote` and to `CreatePayment`, or if the provider changed its prices after your quote.

**Fix:**

1. Check that you send the same `attributes` in both calls.
2. Call `GetQuote` again for a new quote, or send a smaller amount.

### `UpdatePayment` with `Failed` and `REASON_REJECTED_BY_BENEFICIARY`

**Why:** The Payout Provider rejected the payment. One possible cause is a wrong payment type, or a type that the provider does not accept. Read `details`: if the type is the cause, the provider names the field there, for example `flow_type`.

**Fix:** Correct the value and send a new payment with a new `payment_client_id`.

The old `payment_client_id` belongs to the failed payment. If you use it again, the network does not create a payment. It answers `Accepted` for the failed payment, or it answers `AlreadyExists` if your `attributes` are different from the first call.

## Reference

- [`PaymentAttributes`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-PaymentAttributes), [`GetQuoteRequest`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-GetQuoteRequest), [`CreatePaymentRequest`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-CreatePaymentRequest).
- Values: [`FlowType`](../../../integration-guidance/api-reference/common_payment_attribute/#tzero-v1-common-FlowType), [`PartyRelationship`](../../../integration-guidance/api-reference/common_payment_attribute/#tzero-v1-common-PartyRelationship).
- Errors: [`QuoteNotFoundCause`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-QuoteNotFoundCause), [`CreatePaymentResponse.Failure.Reason`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-CreatePaymentResponse-Failure-Reason), [`UpdatePaymentRequest.Failed`](../../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-UpdatePaymentRequest-Failed).
