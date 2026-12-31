---
weight: 226
title: "Attribute Pricing Overview"
description: "Payout Providers can charge a different rate for each type of payment. Start here, then go to the page for your role."
icon: "article"
date: "2026-12-01T00:00:00+00:00"
lastmod: "2026-12-29T00:00:00+00:00"
draft: false
toc: true
---

A Payout Provider can charge a different rate for each type of payment.

For example, a provider can give a good rate when a business pays another business, and charge more when a person pays another person. The provider sees the second payment as a higher risk, so it costs more.

## How it works

1. A Payout Provider gives t-0 a percentage for each type of payment.
2. A Payout Requester tells the network the type of each payment it sends.
3. The network changes the provider's rate by the percentage for that type.
4. The Payout Provider checks that the payment is the type the requester said.

This feature is optional. If you do nothing, your quotes and payments work as they do today.

## Go to the page for your role

- **You send payouts.** Read [Attribute Pricing for Payout Requesters](../payout-requesters/). It shows you how to tell the network the type of a payment, so you get the rate for that type.
- **You pay out.** Read [Attribute Pricing for Payout Providers](../payout-providers/). It shows you how to set a rate for each type of payment.

Each page is complete. You do not need to read the rest of this page first.

## The types of payment

The network describes a payment with two details. The network calls each detail an **attribute**.

### Flow type: who pays whom

| Flow type | Meaning                       | Value in the API |
|-----------|-------------------------------|------------------|
| B2B       | A business pays a business.   | `FLOW_TYPE_B2B`  |
| B2C       | A business pays a consumer.   | `FLOW_TYPE_B2C`  |
| C2B       | A consumer pays a business.   | `FLOW_TYPE_C2B`  |
| C2C       | A consumer pays a consumer.   | `FLOW_TYPE_C2C`  |

A sole trader is a private person, so a sole trader counts as a consumer.

### Party relationship: the same party or two parties

| Party relationship | Meaning                                                              | Value in the API                 |
|--------------------|----------------------------------------------------------------------|----------------------------------|
| First party        | The originator and the beneficiary are the same person or company.   | `PARTY_RELATIONSHIP_FIRST_PARTY` |
| Third party        | The originator and the beneficiary are different people or companies. | `PARTY_RELATIONSHIP_THIRD_PARTY` |

## How adjustments change the rate

A provider's rate is the amount of pay-out currency it gives for 1 USDT. A provider sets a percentage for a type of payment, and the network changes the rate by that percentage.

Take a provider with a rate of 5.20 BRL for 1 USDT:

| Percentage | Name      | New rate | Effect                                      |
|-----------:|-----------|---------:|---------------------------------------------|
|    +0.40 % | surcharge |   5.1792 | The beneficiary gets fewer BRL for 1 USDT.  |
|     0.00 % |           |   5.2000 | No change.                                  |
|    −0.20 % | discount  |   5.2104 | The beneficiary gets more BRL for 1 USDT.   |

The network changes the rate first. It then picks a quote in the normal way, as in [Quote Management](../../quote-management/#how-the-network-picks-a-pay-out-quote).

[Attribute Pricing for Payout Providers](../payout-providers/#how-the-network-calculates-your-rate) has the formula.
