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

As a Payout Requester, you can declare the values of each payment, in each request or in a profile. [Pricing Overview](../overview/) explains how the network picks the values and adjusts the rate.

## Your profile

Agree on a profile with t-0. A profile helps you in two cases:

- An integration that sends no `attributes` gets the values of your profile instead of each provider's default.
- `QuoteService.GetQuotes` shows rates at the values of your profile ([Quotes](#quotes)).

A profile does not restrict your requests ([Where a value comes from](../overview/#where-a-value-comes-from)). The same profile applies in each pay-out currency. For the effect of a change to the profile, see [When the network fixes the values](../overview/#when-the-network-fixes-the-values).

## What you confirm

You confirm that each value you declare is correct, both the values you send in a request and the values in your profile. The Payout Provider can reject a payout with a wrong value ([When a provider rejects a value](#when-a-provider-rejects-a-value)).

## Quotes

`QuoteService.GetQuotes` takes no `attributes`. It shows indicative rates at the values of your profile, else at each provider's defaults.

For a quote on an amount, call `GetQuote` with `attributes`. Each field of `attributes` is optional. The network rejects a set field that holds `UNSPECIFIED`, or a number that its enum lacks, with `InvalidArgument`. This fragment of a `GetQuoteRequest`, in protobuf text format, declares B2B and first party:

```text
attributes {
  flow_type: FLOW_TYPE_B2B
  party_relationship: PARTY_RELATIONSHIP_FIRST_PARTY
}
```

t-0 publishes new attributes and values in provider-sdk releases. Until you upgrade, you cannot send them, and the network applies your profile or each provider's default for a new attribute.

The network leaves out a provider that has [no row for a value](../overview/#a-value-without-a-row) that applies. `GetQuotes` applies the values of your profile, while the values in a `GetQuote` request override the profile, so the two can list different providers. If no provider remains, `GetQuote` fails with [`REASON_QUOTE_NOT_FOUND`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-GetQuoteResponse-Failure-Reason).

## Create the payment

Send the same `attributes` to `CreatePayment` as to `GetQuote`. A pinned `quote_id` does not carry the `attributes` of `GetQuote`. A `CreatePayment` without `attributes` falls back to your profile and the defaults ([Where a value comes from](../overview/#where-a-value-comes-from)).

With values other than those of `GetQuote`, the payment can exceed the band of the pinned quote and fail with `REASON_AMOUNT_EXCEEDS_QUOTE_BAND`. The network drops a provider that has no row for a new value, and the payment fails with `REASON_QUOTE_NOT_FOUND` if you pinned that provider or if no provider remains. See [`CreatePaymentResponse.Failure.Reason`](../../../integration-guidance/api-reference/payment_network/#tzero-v1-payment-CreatePaymentResponse-Failure-Reason). A change to the provider's table between the two calls can change the rate with the same `attributes`, and a new surcharge can push a pinned payment over its band (`REASON_AMOUNT_EXCEEDS_QUOTE_BAND`). See [When the network fixes the values](../overview/#when-the-network-fixes-the-values).

## When a provider rejects a value

If the Payout Provider finds a wrong value, it rejects the payout. You receive `UpdatePayment` with `Failed`, the reason `REASON_REJECTED_BY_BENEFICIARY`, and the wrong attribute named in `details`. The network does not re-quote the payment.

Send the corrected payment as a new payment with a new `payment_client_id`. A `CreatePayment` under the old `payment_client_id` creates no payment. The network returns the failed payment, or fails the call with `AlreadyExists` if a value you set differs from the value that adjusted the failed payment's rate.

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
