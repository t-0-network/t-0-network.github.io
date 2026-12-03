---
weight: 334
title: "Payment Intent Network"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
---

<a name="tzero-v1-payment_intent-PaymentIntentService"></a>

## PaymentIntentService
PaymentIntentService provides Payment Intent APIs for providers.

Payment Intent is a flow where:
1. Collection Requester creates a payment intent specifying amount/currency
2. End-user pays via one of the returned payment options
3. Collection Provider confirms funds received
4. Settlement will happen periodically between providers

| Method Name | Request Type | Response Type | Description |
| ----------- | ------------ | ------------- | ------------|
| UpdateQuote | [UpdateQuoteRequest](#tzero-v1-payment_intent-UpdateQuoteRequest) | [UpdateQuoteResponse](#tzero-v1-payment_intent-UpdateQuoteResponse) | Atomically replaces the calling provider's full pay-in quote set. An empty payment_intent_quotes withdraws all of this provider's quotes. |
| GetQuote | [GetQuoteRequest](#tzero-v1-payment_intent-GetQuoteRequest) | [GetQuoteResponse](#tzero-v1-payment_intent-GetQuoteResponse) | Returns indicative quotes for a pay-in currency and amount: which Collection Providers can accept the pay-in and at what rate, before a payment intent is created or for the options of a created one. The quotes are not binding: the rate used for settlement is set at ConfirmFundsReceived. |
| GetQuotes | [GetQuotesRequest](#tzero-v1-payment_intent-GetQuotesRequest) | [GetQuotesResponse](#tzero-v1-payment_intent-GetQuotesResponse) | Lists the active pay-in quotes the caller can collect against, grouped by currency, then payment method: for each, the Collection Providers permitted to the caller and their tiered rate bands. Indicative — request the quotes for an amount via GetQuote to act on one. |
| CreatePaymentIntent | [CreatePaymentIntentRequest](#tzero-v1-payment_intent-CreatePaymentIntentRequest) | [CreatePaymentIntentResponse](#tzero-v1-payment_intent-CreatePaymentIntentResponse) | Creates a payment intent and returns the pay-in options to present to the end-user. |
| ConfirmFundsReceived | [ConfirmFundsReceivedRequest](#tzero-v1-payment_intent-ConfirmFundsReceivedRequest) | [ConfirmFundsReceivedResponse](#tzero-v1-payment_intent-ConfirmFundsReceivedResponse) | Confirms funds landed for a payment intent and locks the binding settlement rate. Business failures return a typed Reject.Reason rather than a Connect transport error. |

 <!-- end services -->


##  Requests And Response Types


<a name="tzero-v1-payment_intent-ConfirmFundsReceivedRequest"></a>

### ConfirmFundsReceivedRequest
Request to confirm that funds have been received from the end-user.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_intent_id | [uint64](../scalar/#uint64) |  | The payment intent ID being confirmed. Must be a valid payment intent. |
| confirmation_code | [string](../scalar/#string) |  | Confirmation code received in GetPaymentDetailsRequest along with the payment_intent_id. Guards against confirming the wrong payment intent; a mismatch is rejected with REJECT_REASON_CONFIRMATION_CODE_MISMATCH. |
| payment_method | [tzero.v1.common.PaymentMethodType](../common_payment_method/#tzero-v1-common-PaymentMethodType) |  | The payment method used by the end-user. Must match one of the payment methods returned in CreatePaymentIntentResponse. |
| transaction_reference | [string](../scalar/#string) |  | Pay-in's rail-native reference (SEPA EndToEndId, SWIFT UETR, PIX e2e_id) — do not generate. Forwarded to the Collection Requester for end-to-end tracking and dispute resolution. |
| originator_provider_legal_entity_id | [uint32](../scalar/#uint32) | optional | Legal entity ID of the Collection Provider that received the funds. Required when the provider has multiple registered legal entities. If the provider has a single entity, this field may be omitted. |







<a name="tzero-v1-payment_intent-ConfirmFundsReceivedResponse"></a>

### ConfirmFundsReceivedResponse



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| accept | [ConfirmFundsReceivedResponse.Accept](#tzero-v1-payment_intent-ConfirmFundsReceivedResponse-Accept) |  | Funds confirmed successfully. Settlement will proceed. |
| reject | [ConfirmFundsReceivedResponse.Reject](#tzero-v1-payment_intent-ConfirmFundsReceivedResponse-Reject) |  | Funds receipt rejected. |







<a name="tzero-v1-payment_intent-ConfirmFundsReceivedResponse-Accept"></a>

### ConfirmFundsReceivedResponse.Accept
Funds accepted - settlement will proceed.
The Collection Requester will receive a PaymentIntentUpdate notification
with settlement details.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | The settlement amount in USD that the Collection Provider owes the Collection Requester for this payment intent. Locked from the chosen quote at confirm-time as (payment_amount / rate, rounded down to the cent) − fix. |
| rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | USD/<pay-in currency> exchange rate locked in for this settlement. Matches the rate forwarded to the Collection Requester in PaymentIntentUpdate.FundsReceived. |
| fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Flat USD charge retained by the Collection Provider per transfer, already subtracted from settlement_amount. Settlement is computed as (payment_amount / rate, rounded down to the cent) − fix. |







<a name="tzero-v1-payment_intent-ConfirmFundsReceivedResponse-Reject"></a>

### ConfirmFundsReceivedResponse.Reject
Funds rejected.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| reason | [ConfirmFundsReceivedResponse.Reject.Reason](#tzero-v1-payment_intent-ConfirmFundsReceivedResponse-Reject-Reason) |  |  |







<a name="tzero-v1-payment_intent-CreatePaymentIntentRequest"></a>

### CreatePaymentIntentRequest
Request to create a new payment intent.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| external_reference | [string](../scalar/#string) |  | Provider-supplied unique identifier for this payment intent. Used for idempotency - subsequent requests with the same external_reference return the first response; another currency or amount fails with ALREADY_EXISTS, and so does a travel_rule_data.beneficiary_provider_legal_entity_id other than the legal entity the intent was created for. Should be unique per Collection Requester. |
| currency | [string](../scalar/#string) |  | Pay-in currency code in ISO 4217 format. The currency that the end-user will pay in. |
| amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Pay-in amount in the specified currency. The exact fiat amount the end-user should pay. At most 2 decimal places and 14 integer digits; trailing zeros are allowed; otherwise InvalidArgument. |
| travel_rule_data | [CreatePaymentIntentRequest.TravelRuleData](#tzero-v1-payment_intent-CreatePaymentIntentRequest-TravelRuleData) |  | Travel rule compliance data. Required for regulatory compliance under FATF guidelines. |
| pay_in_provider_ids | [uint32](../scalar/#uint32) | repeated | Optional list of Collection Provider IDs to consider. When specified, only quotes from these providers will be used. When empty, all available providers are considered. |







<a name="tzero-v1-payment_intent-CreatePaymentIntentRequest-TravelRuleData"></a>

### CreatePaymentIntentRequest.TravelRuleData
Travel rule data containing originator information.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| beneficiary | [ivms101.Person](../ivms_ivms101/#ivms101-Person) | repeated | The natural or legal person or legal arrangement who is identified as the receiver of the requested payment. |
| beneficiary_provider_legal_entity_id | [uint32](../scalar/#uint32) | optional | Legal entity of the Collection Requester. Required only when the provider has more than one. |
| payer | [ivms101.Person](../ivms_ivms101/#ivms101-Person) | optional | Optional travel rule data of the payer |







<a name="tzero-v1-payment_intent-CreatePaymentIntentResponse"></a>

### CreatePaymentIntentResponse



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| success | [CreatePaymentIntentResponse.Success](#tzero-v1-payment_intent-CreatePaymentIntentResponse-Success) |  | Payment intent created successfully with available payment options. |
| failure | [CreatePaymentIntentResponse.Failure](#tzero-v1-payment_intent-CreatePaymentIntentResponse-Failure) |  | Failed to create payment intent. |







<a name="tzero-v1-payment_intent-CreatePaymentIntentResponse-Failure"></a>

### CreatePaymentIntentResponse.Failure
Payment intent creation failed.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| reason | [CreatePaymentIntentResponse.Failure.Reason](#tzero-v1-payment_intent-CreatePaymentIntentResponse-Failure-Reason) |  | The reason for failure. |
| details | [string](../scalar/#string) |  | Human-readable explanation of the failure, for display or logging. Free text, not a stable code; branch on `reason`. |







<a name="tzero-v1-payment_intent-CreatePaymentIntentResponse-Success"></a>

### CreatePaymentIntentResponse.Success
Payment intent created successfully.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_intent_id | [uint64](../scalar/#uint64) |  | Unique identifier for this payment intent. Store this ID to correlate with: - PaymentIntentUpdate notifications delivered later |
| pay_in_details | [PaymentIntentPayInDetails](#tzero-v1-payment_intent-PaymentIntentPayInDetails) | repeated | Available payment options for the end-user. Present these options to the end-user so they can choose how to pay. Each entry contains the payment details needed to complete the payment.  The set of options is fixed at first call and returned unchanged on every idempotent retry, whether or not a live quote still covers it. |







<a name="tzero-v1-payment_intent-GetQuoteRequest"></a>

### GetQuoteRequest
Request to get indicative quotes for a currency/amount pair.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| currency | [string](../scalar/#string) |  | Pay-in currency code in ISO 4217 format. Examples: "EUR", "GBP", "USD", "KES" |
| amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Pay-in amount in the specified currency. This is the fiat amount the end-user will pay. |
| pay_in_provider_ids | [uint32](../scalar/#uint32) | repeated | Optional list of Collection Provider IDs to filter by. When specified, only quotes from these providers are returned. When empty, quotes from all providers are returned. |







<a name="tzero-v1-payment_intent-GetQuoteResponse"></a>

### GetQuoteResponse



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| success | [GetQuoteResponse.Success](#tzero-v1-payment_intent-GetQuoteResponse-Success) |  |  |
| quote_not_found | [GetQuoteResponse.QuoteNotFound](#tzero-v1-payment_intent-GetQuoteResponse-QuoteNotFound) |  |  |







<a name="tzero-v1-payment_intent-GetQuoteResponse-QuoteNotFound"></a>

### GetQuoteResponse.QuoteNotFound
No providers have active quotes for the requested currency/amount.


This message has no fields defined.






<a name="tzero-v1-payment_intent-GetQuoteResponse-Success"></a>

### GetQuoteResponse.Success
Quotes were found for the requested currency/amount.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| best_quotes | [GetQuoteResponse.Success.IndicativeQuote](#tzero-v1-payment_intent-GetQuoteResponse-Success-IndicativeQuote) | repeated | Best quotes per payment method available for the specified currency and amount. |
| all_quotes | [GetQuoteResponse.Success.IndicativeQuote](#tzero-v1-payment_intent-GetQuoteResponse-Success-IndicativeQuote) | repeated | Available indicative quotes. Each entry represents a different Collection Provider and payment method combination. Use CreatePaymentIntent to get the actual payment details for making a payment. |







<a name="tzero-v1-payment_intent-GetQuoteResponse-Success-IndicativeQuote"></a>

### GetQuoteResponse.Success.IndicativeQuote
Represents an indicative quote from a Collection Provider.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_method | [tzero.v1.common.PaymentMethodType](../common_payment_method/#tzero-v1-common-PaymentMethodType) |  | The payment method type (e.g., SEPA, SWIFT, mobile money). |
| provider_id | [uint32](../scalar/#uint32) |  | The T-0 provider ID of the Collection Provider offering this quote. |
| indicative_rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Indicative exchange rate USD/XXX (base currency is always USD).  Note: This is indicative only. The actual rate is determined when the Collection Provider calls ConfirmFundsReceived |
| indicative_fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Indicative fixed charge in USD retained by the Collection Provider per transfer. Settlement is calculated as (amount / indicative_rate, rounded down to the cent) - indicative_fix. Indicative only: the actual fix is locked in at ConfirmFundsReceived time. |







<a name="tzero-v1-payment_intent-GetQuotesRequest"></a>

### GetQuotesRequest
Request to browse the pay-in quotes available to the calling Collection Requester.


This message has no fields defined.






<a name="tzero-v1-payment_intent-GetQuotesResponse"></a>

### GetQuotesResponse
The pay-in quotes the caller can collect against, grouped by currency.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| quotes | [GetQuotesResponse.CurrencyQuote](#tzero-v1-payment_intent-GetQuotesResponse-CurrencyQuote) | repeated | One entry per pay-in currency with at least one quoting permitted provider. |







<a name="tzero-v1-payment_intent-GetQuotesResponse-CurrencyQuote"></a>

### GetQuotesResponse.CurrencyQuote
All pay-in quotes for one currency, grouped by payment method.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| currency | [string](../scalar/#string) |  | ISO 4217 pay-in currency code, e.g. EUR, GBP. |
| payment_method_quotes | [GetQuotesResponse.CurrencyQuote.PaymentMethodQuote](#tzero-v1-payment_intent-GetQuotesResponse-CurrencyQuote-PaymentMethodQuote) | repeated | The payment methods this currency can be collected through. |







<a name="tzero-v1-payment_intent-GetQuotesResponse-CurrencyQuote-PaymentMethodQuote"></a>

### GetQuotesResponse.CurrencyQuote.PaymentMethodQuote
All pay-in quotes for one payment method within the enclosing currency, across providers.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_method | [tzero.v1.common.PaymentMethodType](../common_payment_method/#tzero-v1-common-PaymentMethodType) |  |  |
| provider_quotes | [GetQuotesResponse.CurrencyQuote.PaymentMethodQuote.ProviderQuote](#tzero-v1-payment_intent-GetQuotesResponse-CurrencyQuote-PaymentMethodQuote-ProviderQuote) | repeated | The permitted Collection Providers quoting this currency and payment method. |







<a name="tzero-v1-payment_intent-GetQuotesResponse-CurrencyQuote-PaymentMethodQuote-ProviderQuote"></a>

### GetQuotesResponse.CurrencyQuote.PaymentMethodQuote.ProviderQuote
One Collection Provider's offering for the enclosing currency and payment method.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| provider_id | [uint32](../scalar/#uint32) |  | The T-0 provider ID of the Collection Provider that published these bands. |
| quotes | [GetQuotesResponse.CurrencyQuote.PaymentMethodQuote.ProviderQuote.Quote](#tzero-v1-payment_intent-GetQuotesResponse-CurrencyQuote-PaymentMethodQuote-ProviderQuote-Quote) | repeated | Tiered rate bands, ascending by max_amount. |







<a name="tzero-v1-payment_intent-GetQuotesResponse-CurrencyQuote-PaymentMethodQuote-ProviderQuote-Quote"></a>

### GetQuotesResponse.CurrencyQuote.PaymentMethodQuote.ProviderQuote.Quote
One pricing band: the rate and fixed charge that apply up to max_amount.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| max_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | USD ceiling this band applies up to. A pay-in amount falls in this band when amount / rate is at or below the ceiling — the ceiling is in USD, not in the pay-in currency. |
| rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Indicative exchange rate, pay-in currency per USD. |
| fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Fixed charge in USD retained by the Collection Provider per transfer. |
| expires_at | [google.protobuf.Timestamp](../scalar/#google-protobuf-Timestamp) |  | When these terms stop being offered. |







<a name="tzero-v1-payment_intent-PaymentIntentPayInDetails"></a>

### PaymentIntentPayInDetails
Represents pay-in details for a payment intent option.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_method | [tzero.v1.common.PaymentMethodType](../common_payment_method/#tzero-v1-common-PaymentMethodType) |  | The payment method type (e.g., SEPA, SWIFT, mobile money). Determines which payment details format is provided. |
| provider_id | [uint32](../scalar/#uint32) |  | The T-0 provider ID of the Collection Provider offering this option. |
| payment_details | [tzero.v1.common.PaymentDetails](../common_payment_method/#tzero-v1-common-PaymentDetails) |  | Payment details for the end-user to make the payment. Contains bank account info, mobile money details, etc. based on payment_method. This should be displayed to the end-user to complete their payment. |







<a name="tzero-v1-payment_intent-UpdateQuoteRequest"></a>

### UpdateQuoteRequest
Base currency is always USD, so the quotes are always in USD/currency format.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_intent_quotes | [UpdateQuoteRequest.Quote](#tzero-v1-payment_intent-UpdateQuoteRequest-Quote) | repeated | Pay-in quotes. Each band has a unique client_quote_id. An empty list withdraws all quotes. |







<a name="tzero-v1-payment_intent-UpdateQuoteRequest-Quote"></a>

### UpdateQuoteRequest.Quote



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| currency | [string](../scalar/#string) |  | BRL, EUR, GBP, etc. (ISO 4217 currency code) |
| payment_method | [tzero.v1.common.PaymentMethodType](../common_payment_method/#tzero-v1-common-PaymentMethodType) |  | Payment method must be specified |
| bands | [UpdateQuoteRequest.Quote.Band](#tzero-v1-payment_intent-UpdateQuoteRequest-Quote-Band) | repeated | list of bands for this quote |
| expiration | [google.protobuf.Timestamp](../scalar/#google-protobuf-Timestamp) |  | Expiration time of the quote. Must be at least the network's minimum quote validity after the network receives the request; otherwise InvalidArgument. |
| timestamp | [google.protobuf.Timestamp](../scalar/#google-protobuf-Timestamp) |  | timestamp quote was created |







<a name="tzero-v1-payment_intent-UpdateQuoteRequest-Quote-Band"></a>

### UpdateQuoteRequest.Quote.Band



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| client_quote_id | [string](../scalar/#string) |  | unique client generated id for this band |
| max_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Maximum amount of USD this band applies to. |
| rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | USD/currency rate. At most 6 decimal places and 6 integer digits; trailing zeros are allowed; otherwise InvalidArgument. |
| fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | optional | Fixed charge in USD retained by the Collection Provider per transfer. Covers flat operational costs that do not scale with amount (wire fees, rail fees, compliance checks). Subtracted from the settlement amount: settlement = (amount / rate, rounded down to the cent) - fix. Defaults to 0 when absent — no fixed charge applied. |







<a name="tzero-v1-payment_intent-UpdateQuoteResponse"></a>

### UpdateQuoteResponse



This message has no fields defined.





 <!-- end messages -->


<a name="tzero-v1-payment_intent-ConfirmFundsReceivedResponse-Reject-Reason"></a>

### ConfirmFundsReceivedResponse.Reject.Reason


| Name | Number | Description |
| ---- | ------ | ----------- |
| REJECT_REASON_UNSPECIFIED | 0 |  |
| REJECT_REASON_CONFIRMATION_CODE_MISMATCH | 10 |  |
| REJECT_REASON_NO_ACTIVE_QUOTE | 20 |  |
| REJECT_REASON_PROVIDER_NOT_ALLOWED | 30 |  |
| REJECT_REASON_AMOUNT_TOO_SMALL | 40 | The pay-in amount would yield a zero or negative settlement to the Collection Requester ((pay_in / rate, rounded down to the cent) − fix) at every active quote. |
| REJECT_REASON_NO_VALID_OFFER | 50 | The requested payment method was not offered on this intent — either the intent was rejected at creation, or no valid payment details were returned for the method. Retry with a method from the returned options. |
| REJECT_REASON_TRANSACTION_REFERENCE_ALREADY_USED | 60 | Transaction_reference is already attached to a different pay-in with the same payment_method. References must be unique per payment_method; retry with a fresh transaction_reference, or treat the prior pay-in as the authoritative confirmation. |



<a name="tzero-v1-payment_intent-CreatePaymentIntentResponse-Failure-Reason"></a>

### CreatePaymentIntentResponse.Failure.Reason


| Name | Number | Description |
| ---- | ------ | ----------- |
| FAILURE_REASON_UNSPECIFIED | 0 |  |
| FAILURE_REASON_QUOTE_NOT_FOUND | 10 | No live quote covers the requested currency/amount, so the payment intent is not created. Final for this external_reference. |
| FAILURE_REASON_REJECTED | 20 | Payment intent rejected. |


 <!-- end enums -->


