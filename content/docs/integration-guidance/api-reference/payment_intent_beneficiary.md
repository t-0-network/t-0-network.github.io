---
weight: 333
title: "Payment Intent Beneficiary"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
---

<a name="tzero-v1-payment_intent-BeneficiaryService"></a>

## BeneficiaryService
Collection Requester surface for payment intent status notifications.

Collection Requesters are those who:
- Create payment intents via CreatePaymentIntent
- Receive settlement (in settlement currency via configured blockchain network)
- Need to be notified of payment status changes

Notifications are delivered when:
- Funds have been received from the payer by the Collection Provider

| Method | Description |
| ------ | ----------- |
| [PaymentIntentUpdate](#tzero-v1-payment_intent-BeneficiaryService-PaymentIntentUpdate) | Reports that a payment intent changed status: the Collection Provider received the payer's funds. Delivery is retried on failure or timeout, so the same update can arrive more than once. |


<div class="api-method">

<a name="tzero-v1-payment_intent-BeneficiaryService-PaymentIntentUpdate"></a>

### PaymentIntentUpdate

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Reports that a payment intent changed status: the Collection Provider received the payer's funds.
Delivery is retried on failure or timeout, so the same update can arrive more than once.

<div class="api-message api-request">

<a name="tzero-v1-payment_intent-PaymentIntentUpdateRequest"></a><a name="tzero-v1-payment_intent-BeneficiaryService-PaymentIntentUpdate--tzero-v1-payment_intent-PaymentIntentUpdateRequest"></a>

#### PaymentIntentUpdateRequest
Notification of a payment intent status change.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payment_intent_id | [uint64](../scalar/#uint64) | The payment intent ID this update relates to. Matches the ID returned in CreatePaymentIntentResponse. |
| funds_received | [PaymentIntentUpdateRequest.FundsReceived](#tzero-v1-payment_intent-BeneficiaryService-PaymentIntentUpdate--tzero-v1-payment_intent-PaymentIntentUpdateRequest-FundsReceived) | **One of `update`.** Funds were received from the payer by the Collection Provider. |


<a name="tzero-v1-payment_intent-PaymentIntentUpdateRequest-FundsReceived"></a><a name="tzero-v1-payment_intent-BeneficiaryService-PaymentIntentUpdate--tzero-v1-payment_intent-PaymentIntentUpdateRequest-FundsReceived"></a>

##### PaymentIntentUpdateRequest.FundsReceived
Notification that funds were received from the payer by the Collection Provider.

| Field | Type | Description |
| ----- | ---- | ----------- |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | The settlement amount credited to the Collection Requester's balance. This is calculated as: (payment_amount / rate, rounded down to the cent) - fix  Note: Fees are NOT deducted from this amount. Fees are tracked separately and settled in periodic fee settlements. |
| rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | The exchange rate used for settlement. |
| payment_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | The fiat amount received from the end-user. Matches the amount originally requested in CreatePaymentIntent. |
| payment_method | [tzero.v1.common.PaymentMethodType](../common_payment_method/#tzero-v1-common-PaymentMethodType) | The payment method used for the pay-in |
| transaction_reference | [string](../scalar/#string) | Pay-in's rail-native reference (SEPA EndToEndId, SWIFT UETR, PIX e2e_id), forwarded from ConfirmFundsReceived. Reconcile against the Collection Requester's records; serves as the anchor for dispute resolution. |
| travel_rule_data | [PaymentIntentUpdateRequest.FundsReceived.TravelRuleData](#tzero-v1-payment_intent-BeneficiaryService-PaymentIntentUpdate--tzero-v1-payment_intent-PaymentIntentUpdateRequest-FundsReceived-TravelRuleData) | Travel rule data of the Collection Provider's legal entity that received the funds. |
| fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Flat USD surcharge retained by the Collection Provider per transfer. Already subtracted from settlement_amount. Settlement is computed as (payment_amount / rate, rounded down to the cent) - fix. |
| pay_in_provider_id | [uint32](../scalar/#uint32) | The Collection Provider that collected the funds — the counterparty whose balance moved against this intent. Distinguishes providers that share a payment method. |


<a name="tzero-v1-payment_intent-PaymentIntentUpdateRequest-FundsReceived-TravelRuleData"></a><a name="tzero-v1-payment_intent-BeneficiaryService-PaymentIntentUpdate--tzero-v1-payment_intent-PaymentIntentUpdateRequest-FundsReceived-TravelRuleData"></a>

##### PaymentIntentUpdateRequest.FundsReceived.TravelRuleData


| Field | Type | Description |
| ----- | ---- | ----------- |
| originator_provider | [ivms101.LegalPerson](../travel-rule/person/#ivms101-LegalPerson) | IVMS101 legal person data of the Collection Provider's legal entity. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-payment_intent-PaymentIntentUpdateResponse"></a><a name="tzero-v1-payment_intent-BeneficiaryService-PaymentIntentUpdate--tzero-v1-payment_intent-PaymentIntentUpdateResponse"></a>

#### PaymentIntentUpdateResponse
Acknowledgment of receiving the payment intent update.
Empty response indicates successful processing.
Return an error status code if processing failed and retry is needed.

This message has no fields defined.

</div>

</div>