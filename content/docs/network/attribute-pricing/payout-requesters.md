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

`QuoteService.GetQuotes` takes no `attributes`. It returns indicative rates that the network computes with each provider's defaults.

For a quote on an amount, call `GetQuote` with `attributes`. Each field of `attributes` is optional. If you set a field to `UNSPECIFIED` or to a number outside its enum, the network fails the call with `InvalidArgument`. This fragment of a `GetQuoteRequest`, in protobuf text format, declares B2B and first party:

```text
attributes {
  flow_type: FLOW_TYPE_B2B
  party_relationship: PARTY_RELATIONSHIP_FIRST_PARTY
}
```

t-0 adds new attributes and values in releases of the [t-0 SDK](../../../integration-guidance/introduction/#sdk---recommended-integration-approach). An older SDK cannot send a new attribute or a new value. For a new attribute, the network uses each provider's default.

The network leaves out a provider that has [no row for a value](../overview/#a-value-without-a-row) that applies. `GetQuotes` uses each provider's defaults, and `GetQuote` uses the values of its request, so the two calls can list different providers. If every provider is left out for this reason, `GetQuote` fails with [`REASON_QUOTE_NOT_FOUND`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-GetQuoteResponse-Failure-Reason), and `failure.cause` is [`QUOTE_NOT_FOUND_CAUSE_ATTRIBUTE_VALUE_NOT_ACCEPTED`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-QuoteNotFoundCause). The cause does not name the attribute. Check the values in `attributes`. If they are correct, contact t-0.

## Create the payment

Send the same `attributes` to `CreatePayment` as to `GetQuote`. The network does not reuse the `attributes` of `GetQuote` for the payment, so include them in `CreatePayment`. A `CreatePayment` without `attributes` falls back to each provider's defaults ([Where a value comes from](../overview/#where-a-value-comes-from)).

If you send other values to `CreatePayment` than to `GetQuote`, the network computes a new rate. If the payment then exceeds the band of the quote that `quote_id` names, the call fails with `REASON_AMOUNT_EXCEEDS_QUOTE_BAND`. If the provider of that quote has no row for one of the values, the call fails with `REASON_QUOTE_NOT_FOUND`, and `failure.cause` is `QUOTE_NOT_FOUND_CAUSE_ATTRIBUTE_VALUE_NOT_ACCEPTED`. Without a `quote_id`, the call fails the same way if no provider accepts the values. See [`CreatePaymentResponse.Failure.Reason`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-CreatePaymentResponse-Failure-Reason).

A change to the provider's table between the two calls can change the rate with the same `attributes`. If a new surcharge pushes the payment over the band of its quote, the call fails with `REASON_AMOUNT_EXCEEDS_QUOTE_BAND` ([When the network locks the values](../overview/#when-the-network-locks-the-values)).

## When a provider rejects a value

If the Payout Provider finds a wrong value that you declared, it rejects the payout. You receive `UpdatePayment` with `Failed` and the reason `REASON_REJECTED_BY_BENEFICIARY`. The same reason covers other rejections of the payout, so read `details`: the provider names the wrong attribute there, for example `flow_type`. `details` is free text.

The rejection ends the payment, and the network does not re-quote it. Send the corrected payment as a new payment with a new `payment_client_id`. Do not reuse the old `payment_client_id`: the network creates no new payment under it. The network compares each attribute that the request sets with the value it applied to the failed payment. If none differs, it returns the failed payment. If one differs, it fails the call with `AlreadyExists`.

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

You see the final rate and amounts of each quote and payment. You do not see the provider's rate or its table.

## Reference

- [`PaymentAttributes`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-PaymentAttributes), [`GetQuoteRequest`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-GetQuoteRequest), [`CreatePaymentRequest`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-CreatePaymentRequest).
- Values: [`FlowType`](../../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-FlowType), [`PartyRelationship`](../../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-PartyRelationship).
- Failure: [`UpdatePaymentRequest.Failed`](../../../integration-guidance/api-reference/payment_provider/#tzero-v1-payment-UpdatePaymentRequest-Failed).
