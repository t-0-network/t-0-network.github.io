---
weight: 335
title: "Payment Intent Pay-In Provider"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
---

<a name="tzero-v1-payment_intent-PayInProviderService"></a>

## PayInProviderService
Collection Provider surface for the Payment Intent flow.

Collection Providers are those who:
- Receive fiat payments from end-users
- Publish payment intent (pay-in) quotes to the network
- Confirm when payments are received via ConfirmFundsReceived
- Settle periodically with the Collection Requester

Provides the payment details presented to end-users for making payments.

| Method | Description |
| ------ | ----------- |
| [GetPaymentDetails](#tzero-v1-payment_intent-PayInProviderService-GetPaymentDetails) | Returns the payment details (bank account, mobile money, etc.) an end-user uses to send funds. The details must carry a payment reference that ties an incoming payment back to its payment intent. |


<div class="api-method">

<a name="tzero-v1-payment_intent-PayInProviderService-GetPaymentDetails"></a>

### GetPaymentDetails

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Returns the payment details (bank account, mobile money, etc.) an end-user uses
to send funds. The details must carry a payment reference that ties an incoming
payment back to its payment intent.

<div class="api-message api-request">

<a name="tzero-v1-payment_intent-GetPaymentDetailsRequest"></a><a name="tzero-v1-payment_intent-PayInProviderService-GetPaymentDetails--tzero-v1-payment_intent-GetPaymentDetailsRequest"></a>

#### GetPaymentDetailsRequest
Request for payment details.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payment_intent_id | [uint64](../scalar/#uint64) | The payment intent ID this request relates to. A duplicate or retried payment intent creation sends this request again with the same payment_intent_id and confirmation_code; return the same payment details for the same payment_intent_id. |
| confirmation_code | [string](../scalar/#string) | This is the confirmation code to be used later with ConfirmFundsReceived endpoint to prevent accidental confirmation of the wrong payment intent |
| payment_methods | repeated [tzero.v1.common.PaymentMethodType](../common_payment_method/#tzero-v1-common-PaymentMethodType) | Payment methods to return PaymentDetails for. Each is drawn from a previously submitted quote. |
| currency | [string](../scalar/#string) | The currency for the pay-in. ISO 4217 currency code (e.g., "EUR", "GBP", "KES"). |
| amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | The amount to be paid in the specified currency. |
| travel_rule | [GetPaymentDetailsRequest.TravelRuleData](#tzero-v1-payment_intent-PayInProviderService-GetPaymentDetails--tzero-v1-payment_intent-GetPaymentDetailsRequest-TravelRuleData) | Travel rule data for this payment |
| beneficiary_provider_id | [uint32](../scalar/#uint32) | The T-0 provider ID of the Collection Requester (the FI the funds are destined for). Stable, opaque identifier for the Collection Requester. |


<a name="tzero-v1-payment_intent-GetPaymentDetailsRequest-TravelRuleData"></a><a name="tzero-v1-payment_intent-PayInProviderService-GetPaymentDetails--tzero-v1-payment_intent-GetPaymentDetailsRequest-TravelRuleData"></a>

##### GetPaymentDetailsRequest.TravelRuleData


| Field | Type | Description |
| ----- | ---- | ----------- |
| beneficiary | repeated [ivms101.Person](../travel-rule/person/#ivms101-Person) | The natural or legal person or legal arrangement who is identified by the Collection Requester as the receiver of the requested payment. |
| beneficiary_provider | [ivms101.LegalPerson](../travel-rule/person/#ivms101-LegalPerson) | Collection Requester travel rule data. |
| payer | optional [ivms101.Person](../travel-rule/person/#ivms101-Person) | Optional travel rule data of the payer |


</div>

<div class="api-message api-response">

<a name="tzero-v1-payment_intent-GetPaymentDetailsResponse"></a><a name="tzero-v1-payment_intent-PayInProviderService-GetPaymentDetails--tzero-v1-payment_intent-GetPaymentDetailsResponse"></a>

#### GetPaymentDetailsResponse
Response containing payment details for the requested methods.

| Field | Type | Description |
| ----- | ---- | ----------- |
| details | [GetPaymentDetailsResponse.Details](#tzero-v1-payment_intent-PayInProviderService-GetPaymentDetails--tzero-v1-payment_intent-GetPaymentDetailsResponse-Details) | **One of `result`.**  |
| rejection | [GetPaymentDetailsResponse.Rejection](#tzero-v1-payment_intent-PayInProviderService-GetPaymentDetails--tzero-v1-payment_intent-GetPaymentDetailsResponse-Rejection) | **One of `result`.**  |


<a name="tzero-v1-payment_intent-GetPaymentDetailsResponse-Details"></a><a name="tzero-v1-payment_intent-PayInProviderService-GetPaymentDetails--tzero-v1-payment_intent-GetPaymentDetailsResponse-Details"></a>

##### GetPaymentDetailsResponse.Details


| Field | Type | Description |
| ----- | ---- | ----------- |
| payment_details | repeated [tzero.v1.common.PaymentDetails](../common_payment_method/#tzero-v1-common-PaymentDetails) | Payment details for each supported payment method. Each entry carries the information an end-user needs to send a payment (bank account, mobile money, etc.) plus a payment reference that identifies the incoming payment. |


<a name="tzero-v1-payment_intent-GetPaymentDetailsResponse-Rejection"></a><a name="tzero-v1-payment_intent-PayInProviderService-GetPaymentDetails--tzero-v1-payment_intent-GetPaymentDetailsResponse-Rejection"></a>

##### GetPaymentDetailsResponse.Rejection


| Field | Type | Description |
| ----- | ---- | ----------- |
| reason | [string](../scalar/#string) | Why the provider rejects the intent; at most 1024 characters. |


</div>

</div>