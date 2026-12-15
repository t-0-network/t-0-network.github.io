---
weight: 227
title: "Pricing for Payout Requesters"
description: "The values a Payout Requester sends, and the quotes and errors it gets back."
icon: "article"
date: "2026-12-01T00:00:00+00:00"
lastmod: "2026-12-01T00:00:00+00:00"
draft: false
toc: true
---

As a Payout Requester, you tell the network the attribute values of a payment in each request. [Pricing Overview](../overview/) explains how the network picks the values and adjusts the rate.

## What you confirm

You are responsible for each value you send in a request. You do not confirm a provider's default, because the default is the Payout Provider's own assumption. The Payout Provider can reject a payout with a wrong value that you declared ([When a provider rejects a value](#when-a-provider-rejects-a-value)).

## Quotes

To get a quote, call `GetQuote` with `attributes`. Each field of `attributes` is optional. If you set a field to `UNSPECIFIED` or to a number outside its enum, the network fails the call with `InvalidArgument`. This fragment of a `GetQuoteRequest`, in protobuf text format, declares B2B and first party:

```text
attributes {
  flow_type: FLOW_TYPE_B2B
  party_relationship: PARTY_RELATIONSHIP_FIRST_PARTY
}
```

t-0 adds new attributes and values in releases of the [t-0 SDK](../../../integration-guidance/introduction/#sdk---recommended-integration-approach). An older SDK cannot send a new attribute or a new value. For a new attribute, the network uses each provider's default.

If a provider's table has rows for an attribute but [no row for the value](../overview/#a-value-without-a-row) that applies, the network leaves that provider out of `all_quotes`. If no provider remains, `GetQuote` fails ([When the network finds no quote](#when-the-network-finds-no-quote)).

## Create the payment

Send the same `attributes` to `CreatePayment` as to `GetQuote`. The network does not copy them from the quote, even if you set `quote_id`. Without `attributes`, the network uses each provider's defaults ([Where a value comes from](../overview/#where-a-value-comes-from)).

The network computes the rate again when it creates the payment ([When the network locks the values](../overview/#when-the-network-locks-the-values)). The rate can differ from the quote if you send other values, or if the provider's table changed after `GetQuote`.

If you set `quote_id` and the payment exceeds the band of that quote at the new rate, `CreatePayment` fails with [`REASON_AMOUNT_EXCEEDS_QUOTE_BAND`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-CreatePaymentResponse-Failure-Reason). Retry with a smaller amount, or get a new quote from `GetQuote`.

## When the network finds no quote

`GetQuote` and `CreatePayment` fail with `REASON_QUOTE_NOT_FOUND` if no quote fits the request. Check `failure.cause`. The cause [`QUOTE_NOT_FOUND_CAUSE_ATTRIBUTE_VALUE_NOT_ACCEPTED`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-QuoteNotFoundCause) means that a provider refuses one of the attribute values:

| Your call                                         | Who refuses a value                                                             | What to do if your values are correct                     |
|---------------------------------------------------|---------------------------------------------------------------------------------|-----------------------------------------------------------|
| `GetQuote`, or `CreatePayment` without `quote_id` | Each provider with a quote available to you for the currency and payment method | Contact t-0                                               |
| `CreatePayment` with `quote_id`                   | The provider of that quote                                                      | Call `GetQuote` with the same values for another provider |

The cause does not name the attribute, so check each value in `attributes`. If a value is wrong, correct it and repeat the call. A failed `CreatePayment` creates no payment, so repeat it with the same `payment_client_id`. Under a new one, the network can pay the payment out twice.

## When a provider rejects a value

If the Payout Provider finds a wrong value that you declared, it rejects the payout. You receive `UpdatePayment` with `Failed` and the reason `REASON_REJECTED_BY_BENEFICIARY`. The same reason covers other rejections of the payout, so read `details`. It is free text, and the provider names the wrong attribute there, for example `flow_type`.

The rejection ends the payment. Correct the value and send a new payment with a new `payment_client_id`. Under the old one, the network creates no new payment: it answers `Accepted` for the payment that failed, or fails the call with `AlreadyExists` if a value differs from the one it applied.

## Flow diagram

```mermaid
sequenceDiagram
    actor PR as Payout Requester
    participant N as Network

    autonumber
    PR->>+N: GetQuote(attributes)
    N-->>-PR: all_quotes
    PR->>+N: CreatePayment(quote_id, attributes)
    N-->>-PR: Accepted
    Note over N: The Payout Provider checks the values
    alt Every value is correct
        N->>PR: UpdatePayment(Confirmed)
    else A value is wrong
        N->>PR: UpdatePayment(Failed, REASON_REJECTED_BY_BENEFICIARY, details)
        PR->>+N: CreatePayment(new payment_client_id, corrected attributes)
        N-->>-PR: Accepted
    end
```

## What you see

`GetQuote` returns the rate and amounts of each quote. `CreatePayment` returns the amounts of the payment. After a manual AML approval, the amount that you fixed in the request stays, and the other one can change. `UpdatePayment` with `Accepted` carries the final rate and amounts. You do not see the provider's rate or its table.

## Reference

- [`PaymentAttributes`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-PaymentAttributes), [`GetQuoteRequest`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-GetQuoteRequest), [`CreatePaymentRequest`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-CreatePaymentRequest).
- Values: [`FlowType`](../../../integration-guidance/api-reference/common_payment_attribute/#tzero-v1-common-FlowType), [`PartyRelationship`](../../../integration-guidance/api-reference/common_payment_attribute/#tzero-v1-common-PartyRelationship).
- Failure: [`UpdatePaymentRequest.Failed`](../../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-UpdatePaymentRequest-Failed).
