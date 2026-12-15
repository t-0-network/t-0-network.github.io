---
weight: 331
title: "Payment Network"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
---

<a name="tzero-v1-payment-NetworkService"></a>

## NetworkService
Publishes quotes and creates pay-out payments. Every method is safe to retry.

| Method Name | Request Type | Response Type | Description |
| ----------- | ------------ | ------------- | ------------|
| UpdateQuote | [UpdateQuoteRequest](#tzero-v1-payment-UpdateQuoteRequest) | [UpdateQuoteResponse](#tzero-v1-payment-UpdateQuoteResponse) | Publishes pay-out quotes. Each request is a full snapshot: a quote left out is deleted. |
| GetQuote | [GetQuoteRequest](#tzero-v1-payment-GetQuoteRequest) | [GetQuoteResponse](#tzero-v1-payment-GetQuoteResponse) | Returns the best pay-out quote for an amount. A quote whose credit line cannot cover the amount is not picked. |
| CreatePayment | [CreatePaymentRequest](#tzero-v1-payment-CreatePaymentRequest) | [CreatePaymentResponse](#tzero-v1-payment-CreatePaymentResponse) | Creates a pay-out payment. With quote_id, the payment uses that quote from GetQuote; without it, the best quote is picked, as GetQuote does. |
| ConfirmPayout | [ConfirmPayoutRequest](#tzero-v1-payment-ConfirmPayoutRequest) | [ConfirmPayoutResponse](#tzero-v1-payment-ConfirmPayoutResponse) | Reports that a payout is complete. Deprecated: use FinalizePayout. |
| ReportPayoutSent | [ReportPayoutSentRequest](#tzero-v1-payment-ReportPayoutSentRequest) | [ReportPayoutSentResponse](#tzero-v1-payment-ReportPayoutSentResponse) | Reports that the pay-out was sent to the payment rail, with the rail's receipt when there is one. The call is not final: the pay-out can still fail, so report its result with FinalizePayout. |
| FinalizePayout | [FinalizePayoutRequest](#tzero-v1-payment-FinalizePayoutRequest) | [FinalizePayoutResponse](#tzero-v1-payment-FinalizePayoutResponse) | Reports the final result of a payout: success with an optional receipt, or failure with a reason. |
| CompleteManualAmlCheck | [CompleteManualAmlCheckRequest](#tzero-v1-payment-CompleteManualAmlCheckRequest) | [CompleteManualAmlCheckResponse](#tzero-v1-payment-CompleteManualAmlCheckResponse) | Reports the result of a manual AML check on a payment. Pay out only after an `Approved` response, at the amounts it carries: an approval can still get `Rejected`. |

 <!-- end services -->


##  Requests And Response Types


<a name="tzero-v1-payment-CompleteManualAmlCheckRequest"></a>

### CompleteManualAmlCheckRequest



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_id | [uint64](../scalar/#uint64) |  |  |
| approved | [CompleteManualAmlCheckRequest.Approved](#tzero-v1-payment-CompleteManualAmlCheckRequest-Approved) |  |  |
| rejected | [CompleteManualAmlCheckRequest.Rejected](#tzero-v1-payment-CompleteManualAmlCheckRequest-Rejected) |  |  |







<a name="tzero-v1-payment-CompleteManualAmlCheckRequest-Approved"></a>

### CompleteManualAmlCheckRequest.Approved



This message has no fields defined.






<a name="tzero-v1-payment-CompleteManualAmlCheckRequest-Rejected"></a>

### CompleteManualAmlCheckRequest.Rejected



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| reason | [string](../scalar/#string) |  |  |







<a name="tzero-v1-payment-CompleteManualAmlCheckResponse"></a>

### CompleteManualAmlCheckResponse



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| approved | [CompleteManualAmlCheckResponse.Approved](#tzero-v1-payment-CompleteManualAmlCheckResponse-Approved) |  |  |
| rejected | [CompleteManualAmlCheckResponse.Rejected](#tzero-v1-payment-CompleteManualAmlCheckResponse-Rejected) |  |  |







<a name="tzero-v1-payment-CompleteManualAmlCheckResponse-Approved"></a>

### CompleteManualAmlCheckResponse.Approved



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| pay_out_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Pay-out amount in the pay-out currency after the approval: the amount to pay out to the recipient. |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Settlement amount of the payment in USD after the approval: the amount that the Payout Provider is owed for this pay-out. |
| pay_out_quote_id | [int64](../scalar/#int64) |  | Unique identifier of the updated pay-out quote. |
| pay_out_client_quote_id | [string](../scalar/#string) |  | `client_quote_id` of the updated pay-out quote. |
| payout_rate | [PayoutRate](../payment_provider/#tzero-v1-payment-PayoutRate) |  | Rate and fix for the updated pay-out quote, with the adjustments of `PayoutRequest.payout_rate`. |







<a name="tzero-v1-payment-CompleteManualAmlCheckResponse-Rejected"></a>

### CompleteManualAmlCheckResponse.Rejected
Rejected means that the payment failed, and the Payout Provider must not pay out. `reason` tells why.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| reason | [CompleteManualAmlCheckResponse.Rejected.Reason](#tzero-v1-payment-CompleteManualAmlCheckResponse-Rejected-Reason) |  |  |







<a name="tzero-v1-payment-ConfirmPayoutRequest"></a>

### ConfirmPayoutRequest



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_id | [uint64](../scalar/#uint64) |  | payment id assigned by the network, this is the same payment id that was provided in the PayoutRequest |
| payout_id | [uint64](../scalar/#uint64) |  | **Deprecated.** deprecated, this is 1->1 mapping between payment and payout ids |
| receipt | [tzero.v1.common.PaymentReceipt](../common_payment_receipt/#tzero-v1-common-PaymentReceipt) | optional | Payment receipt might contain metadata about payment recognizable by the Payout Requester. |







<a name="tzero-v1-payment-ConfirmPayoutResponse"></a>

### ConfirmPayoutResponse



This message has no fields defined.






<a name="tzero-v1-payment-CreatePaymentRequest"></a>

### CreatePaymentRequest



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_client_id | [string](../scalar/#string) |  | Client id of the payment. To retry, resend the same id. A retry of a `failure` under a new id can pay the payment out twice. |
| amount | [PaymentAmount](#tzero-v1-payment-PaymentAmount) |  | payment amount - should be either pay-out amount or settlement amount |
| currency | [string](../scalar/#string) |  | pay-out currency |
| payment_details | [tzero.v1.common.PaymentDetails](../common_payment_method/#tzero-v1-common-PaymentDetails) |  | pay-out payment details |
| quote_id | [QuoteId](#tzero-v1-payment-QuoteId) | optional | a quote from GetQuote; without it, the best quote is picked |
| attributes | [PaymentAttributes](#tzero-v1-payment-PaymentAttributes) |  | Attribute values the payment's rate is adjusted for, also when quote_id is set. After the pay-out fails with REASON_REJECTED_BY_BENEFICIARY for a wrong value, send the corrected payment under a new payment_client_id. |
| ccp_id | [uint32](../scalar/#uint32) | optional | Central Counterparty (CCP) to route the payment through: the Payout Requester then owes the CCP for it. Without ccp_id the payment is direct, also at a quote_id that a GetQuote with ccp_id returned. |
| travel_rule_data | [CreatePaymentRequest.TravelRuleData](#tzero-v1-payment-CreatePaymentRequest-TravelRuleData) |  | travel rule data |
| legal_entity_id | [uint32](../scalar/#uint32) | optional | Legal entity of the Payout Requester (the originator provider). Required only when the provider has more than one. |







<a name="tzero-v1-payment-CreatePaymentRequest-TravelRuleData"></a>

### CreatePaymentRequest.TravelRuleData



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| originator | [ivms101.Person](../ivms_ivms101/#ivms101-Person) | repeated | the natural or legal person that requests payment with the Payout Requester |
| beneficiary | [ivms101.Person](../ivms_ivms101/#ivms101-Person) | repeated | the natural or legal person or legal arrangement who is identified by the originator as the receiver of the requested payment. |
| payment_purpose | [ivms101.PaymentPurpose](../ivms_payment_purpose/#ivms101-PaymentPurpose) | optional | Why the payment is made, and the facts that support it. Passed to the payout provider unchanged. |







<a name="tzero-v1-payment-CreatePaymentResponse"></a>

### CreatePaymentResponse



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_client_id | [string](../scalar/#string) |  | client generated id supplied in the request |
| accepted | [CreatePaymentResponse.Accepted](#tzero-v1-payment-CreatePaymentResponse-Accepted) |  | The payment was accepted and will be passed to the payout provider. A suitable quote was found for the pay-out currency and amount. |
| settlement_required | [CreatePaymentResponse.SettlementRequired](#tzero-v1-payment-CreatePaymentResponse-SettlementRequired) |  | **Deprecated.** Deprecated: no longer returned. |
| failure | [CreatePaymentResponse.Failure](#tzero-v1-payment-CreatePaymentResponse-Failure) |  | The payment was not accepted. The reason says why. |







<a name="tzero-v1-payment-CreatePaymentResponse-Accepted"></a>

### CreatePaymentResponse.Accepted



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_id | [uint64](../scalar/#uint64) |  | payment ID assigned by the network |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  |  |
| payout_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  |  |
| payout_provider_id | [uint32](../scalar/#uint32) |  | payout provider id with the best quote selected for this payment |







<a name="tzero-v1-payment-CreatePaymentResponse-Failure"></a>

### CreatePaymentResponse.Failure



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| reason | [CreatePaymentResponse.Failure.Reason](#tzero-v1-payment-CreatePaymentResponse-Failure-Reason) |  |  |
| cause | [QuoteNotFoundCause](#tzero-v1-payment-QuoteNotFoundCause) |  | Why no quote serves the payment. Set only with REASON_QUOTE_NOT_FOUND. |







<a name="tzero-v1-payment-CreatePaymentResponse-SettlementRequired"></a>

### CreatePaymentResponse.SettlementRequired
Deprecated: no longer used.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_id | [uint64](../scalar/#uint64) |  | payment ID assigned by the network |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  |  |
| payout_provider_id | [uint32](../scalar/#uint32) |  | payout provider id with the best quote selected for this payment |







<a name="tzero-v1-payment-FinalizePayoutRequest"></a>

### FinalizePayoutRequest



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_id | [uint64](../scalar/#uint64) |  | payment id assigned by the network, this is the same payment id that was provided in the PayoutRequest |
| success | [FinalizePayoutRequest.Success](#tzero-v1-payment-FinalizePayoutRequest-Success) |  |  |
| failure | [FinalizePayoutRequest.Failure](#tzero-v1-payment-FinalizePayoutRequest-Failure) |  |  |







<a name="tzero-v1-payment-FinalizePayoutRequest-Failure"></a>

### FinalizePayoutRequest.Failure



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| reason | [string](../scalar/#string) |  |  |







<a name="tzero-v1-payment-FinalizePayoutRequest-Success"></a>

### FinalizePayoutRequest.Success



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| receipt | [tzero.v1.common.PaymentReceipt](../common_payment_receipt/#tzero-v1-common-PaymentReceipt) | optional | Payment receipt might contain metadata about payment recognizable by the Payout Requester; it replaces the receipt of ReportPayoutSent, which stays when this one is absent or has no rail's reference. |







<a name="tzero-v1-payment-FinalizePayoutResponse"></a>

### FinalizePayoutResponse



This message has no fields defined.






<a name="tzero-v1-payment-GetQuoteRequest"></a>

### GetQuoteRequest



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| amount | [PaymentAmount](#tzero-v1-payment-PaymentAmount) |  | payment amount - must be either pay-out amount or settlement amount |
| pay_out_currency | [string](../scalar/#string) |  | ISO 4217 currency code, e.g. EUR, GBP, etc. in which the payout should be made |
| pay_out_method | [tzero.v1.common.PaymentMethodType](../common_payment_method/#tzero-v1-common-PaymentMethodType) |  | payment method to use for the payout, e.g. bank transfer, card, etc. |
| quote_type | [QuoteType](#tzero-v1-payment-QuoteType) |  | type of the quote, e.g. real-time |
| attributes | [PaymentAttributes](#tzero-v1-payment-PaymentAttributes) |  | Attribute values the quote's rate is adjusted for. |
| ccp_id | [uint32](../scalar/#uint32) | optional | Central Counterparty (CCP) to route the payment through: the quotes are those of the Payout Providers reachable through it, and the credit is the Payout Requester's limit at the CCP. |







<a name="tzero-v1-payment-GetQuoteResponse"></a>

### GetQuoteResponse



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| success | [GetQuoteResponse.Success](#tzero-v1-payment-GetQuoteResponse-Success) |  | A suitable quote was found for the provided parameters, with available credit or pre-settlement option. Use the returned quote_id to call CreatePayment, with the same ccp_id if one was sent. |
| failure | [GetQuoteResponse.Failure](#tzero-v1-payment-GetQuoteResponse-Failure) |  | No quote can serve the request. The reason says why. |
| all_quotes | [GetQuoteResponse.ProviderQuote](#tzero-v1-payment-GetQuoteResponse-ProviderQuote) | repeated | The best quote for the requested amount of each provider with a credit line; with ccp_id, of each provider reachable through the CCP. Returned with both success and failure. |







<a name="tzero-v1-payment-GetQuoteResponse-Failure"></a>

### GetQuoteResponse.Failure



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| reason | [GetQuoteResponse.Failure.Reason](#tzero-v1-payment-GetQuoteResponse-Failure-Reason) |  |  |
| cause | [QuoteNotFoundCause](#tzero-v1-payment-QuoteNotFoundCause) |  | Why no quote serves the request. Set only with REASON_QUOTE_NOT_FOUND. |







<a name="tzero-v1-payment-GetQuoteResponse-ProviderQuote"></a>

### GetQuoteResponse.ProviderQuote
Best quote of one provider.
Contains settlement status and calculated amounts for the payment request.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| quote_id | [QuoteId](#tzero-v1-payment-QuoteId) |  | Quote identification |
| rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Exchange rate: USD/pay_out_currency |
| expiration | [google.protobuf.Timestamp](../scalar/#google-protobuf-Timestamp) |  | Quote validity period |
| pay_out_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Payout amount in payout currency |
| settlement | [GetQuoteResponse.ProviderQuote.Settlement](#tzero-v1-payment-GetQuoteResponse-ProviderQuote-Settlement) |  | Settlement details for this quote |
| executable | [bool](../scalar/#bool) |  | True when no pre-funding is required and ccp_limit_exceeded is false. A payment can then be initiated with this quote immediately. |
| fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Fixed charge in USD per transfer for this provider's quote. |
| ccp_limit_exceeded | [bool](../scalar/#bool) |  | True when the CCP's limit at this Payout Provider does not cover the amount; prefunding does not change that. Always false without ccp_id. |







<a name="tzero-v1-payment-GetQuoteResponse-ProviderQuote-Settlement"></a>

### GetQuoteResponse.ProviderQuote.Settlement
Settlement details between the Payout Requester and its creditor: the Payout Provider, or the
CCP for a request with ccp_id. All amounts are in USD (settlement currency).


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Settlement amount required for this payment |
| credit_limit | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Total credit limit from the creditor |
| total_used | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Total amount used from credit line (completed + reserved) |
| prefunding_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Additional funding needed before this quote can be executed |







<a name="tzero-v1-payment-GetQuoteResponse-Success"></a>

### GetQuoteResponse.Success



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | pay-out quote rate in settlement_currency/pay_out_currency, i.e. USD/pay_out_currency |
| expiration | [google.protobuf.Timestamp](../scalar/#google-protobuf-Timestamp) |  | expiration time of the payout quote |
| quote_id | [QuoteId](#tzero-v1-payment-QuoteId) |  | id of the payout quote |
| pay_out_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | pay-out amount in pay-out currency if the quote from response is used |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | settlement amount in settlement currency if the quote from response is used |
| fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Fixed charge in USD, included in settlement_amount. The settlement amount is rounded up to the cent, and the pay-out amount is rounded down. |







<a name="tzero-v1-payment-PaymentAmount"></a>

### PaymentAmount
The amount as a pay-out amount or as a settlement amount. The other amount is computed from it.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| pay_out_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Amount in the pay-out currency. At most 2 decimal places; trailing zeros are allowed; otherwise InvalidArgument. |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Settlement amount in the settlement currency. At most 2 decimal places; trailing zeros are allowed; otherwise InvalidArgument. |







<a name="tzero-v1-payment-PaymentAttributes"></a>

### PaymentAttributes
Attributes of a payment. An attribute left unset takes the value agreed for the Payout Requester,
else each Payout Provider's own. The Payout Requester confirms that each value it sends, and each value
agreed for it, is correct; the Payout Provider checks it against the payment data and can reject the pay-out.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| flow_type | [tzero.v1.common.FlowType](../common_payment_attribute/#tzero-v1-common-FlowType) | optional |  |
| party_relationship | [tzero.v1.common.PartyRelationship](../common_payment_attribute/#tzero-v1-common-PartyRelationship) | optional |  |







<a name="tzero-v1-payment-QuoteId"></a>

### QuoteId



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| quote_id | [int64](../scalar/#int64) |  | unique identifier of the quote within the specified provider |
| provider_id | [int32](../scalar/#int32) |  | provider id of the quote |







<a name="tzero-v1-payment-ReportPayoutSentRequest"></a>

### ReportPayoutSentRequest



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_id | [uint64](../scalar/#uint64) |  | payment id assigned by the network, this is the same payment id that was provided in the PayoutRequest |
| receipt | [tzero.v1.common.PaymentReceipt](../common_payment_receipt/#tzero-v1-common-PaymentReceipt) | optional | Receipt by which the Payout Requester tracks the pay-out, for example with the SWIFT UETR. When the rail's reference is known only later, repeat the call with it. |







<a name="tzero-v1-payment-ReportPayoutSentResponse"></a>

### ReportPayoutSentResponse



This message has no fields defined.






<a name="tzero-v1-payment-UpdateQuoteRequest"></a>

### UpdateQuoteRequest
Base currency is always USD, so the quotes are always in USD/currency format.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| pay_out | [UpdateQuoteRequest.Quote](#tzero-v1-payment-UpdateQuoteRequest-Quote) | repeated | Pay-out quotes. Each band has a unique client_quote_id. |







<a name="tzero-v1-payment-UpdateQuoteRequest-Quote"></a>

### UpdateQuoteRequest.Quote



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| currency | [string](../scalar/#string) |  | BRL, EUR, GBP, etc. (ISO 4217 currency code) |
| quote_type | [QuoteType](#tzero-v1-payment-QuoteType) |  | **Deprecated.** Deprecated: rate type is no longer used; the server ignores the value. |
| payment_method | [tzero.v1.common.PaymentMethodType](../common_payment_method/#tzero-v1-common-PaymentMethodType) |  | Payment method must be specified |
| bands | [UpdateQuoteRequest.Quote.Band](#tzero-v1-payment-UpdateQuoteRequest-Quote-Band) | repeated | list of bands for this quote |
| expiration | [google.protobuf.Timestamp](../scalar/#google-protobuf-Timestamp) |  | Expiration time of the quote. Must be at least the network's minimum quote validity after the network receives the request; otherwise InvalidArgument. |
| timestamp | [google.protobuf.Timestamp](../scalar/#google-protobuf-Timestamp) |  | timestamp quote was created |







<a name="tzero-v1-payment-UpdateQuoteRequest-Quote-Band"></a>

### UpdateQuoteRequest.Quote.Band



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| client_quote_id | [string](../scalar/#string) |  | unique client generated id for this band |
| max_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Maximum amount of USD this band applies to. |
| rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | USD/currency rate |
| fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | optional | Fixed charge in USD per transfer, added to the settlement amount. Absent means no charge. |







<a name="tzero-v1-payment-UpdateQuoteResponse"></a>

### UpdateQuoteResponse



This message has no fields defined.





 <!-- end messages -->


<a name="tzero-v1-payment-CompleteManualAmlCheckResponse-Rejected-Reason"></a>

### CompleteManualAmlCheckResponse.Rejected.Reason
Additive-only. Consumers must treat unknown values as UNSPECIFIED.

| Name | Number | Description |
| ---- | ------ | ----------- |
| REASON_UNSPECIFIED | 0 |  |
| REASON_AML_RISK_CHECK_FAILED | 10 | The Payout Provider rejected the payment in its CompleteManualAmlCheck decision. |
| REASON_NO_QUOTE_AFTER_AML_APPROVAL | 20 | The Payout Provider approved, but has no live quote that fits the payment's currency, payment method and amount. Keep quotes published while payments are under review. |
| REASON_QUOTE_REJECTED_AFTER_AML_APPROVAL | 30 | At the Payout Provider's current quote the amounts are worse for the Payout Requester, and the Payout Requester rejected them. |
| REASON_QUOTE_NOT_CONFIRMED_AFTER_AML_APPROVAL | 40 | At the Payout Provider's current quote the amounts are worse for the Payout Requester, and the Payout Requester did not confirm them: it answered with an error, did not answer in time, or could not be reached. |
| REASON_CREDIT_LIMIT_EXCEEDED_AFTER_AML_APPROVAL | 50 | At the Payout Provider's current quote the settlement amount no longer fits the Payout Requester's credit line: with the Payout Provider, or with the CCP for a payment through a CCP. |
| REASON_CCP_LIMIT_EXCEEDED_AFTER_AML_APPROVAL | 60 | At the Payout Provider's current quote the settlement amount no longer fits the credit line that the Payout Provider gives the CCP of a payment through a CCP. |



<a name="tzero-v1-payment-CreatePaymentResponse-Failure-Reason"></a>

### CreatePaymentResponse.Failure.Reason


| Name | Number | Description |
| ---- | ------ | ----------- |
| REASON_UNSPECIFIED | 0 |  |
| REASON_QUOTE_NOT_FOUND | 10 | No quote serves the currency, payment method and amount, or the Payout Provider of quote_id does not take the payment's attribute values. cause says why. |
| REASON_CREDIT_OR_PREDEPOSIT_REQUIRED | 20 | Quotes exist, but the credit line does not cover the amount: the one with the Payout Provider, or with the CCP when ccp_id is set. GetQuote shows the prefunding each quote needs. |
| REASON_AMOUNT_EXCEEDS_QUOTE_BAND | 30 | The amount is above the pinned quote's maximum. Retry with a smaller amount, or with a new quote from GetQuote. |
| REASON_QUOTE_EXPIRED | 40 | The pinned quote has expired. Retry with a new quote from GetQuote. |
| REASON_QUOTE_ID_UNKNOWN | 50 | The pinned quote id is unknown, or its Payout Provider is not reachable through the CCP. A retry with the same quote id fails again. |
| REASON_AMOUNT_TOO_SMALL | 60 | The settlement_amount is too small to pay out anything after the quote's fix. Retry with a larger settlement_amount. |
| REASON_CCP_LIMIT_EXCEEDED | 70 | The CCP's limit at the Payout Provider does not cover the amount, and prefunding does not change that. Retry later or with a smaller amount. |



<a name="tzero-v1-payment-GetQuoteResponse-Failure-Reason"></a>

### GetQuoteResponse.Failure.Reason


| Name | Number | Description |
| ---- | ------ | ----------- |
| REASON_UNSPECIFIED | 0 |  |
| REASON_QUOTE_NOT_FOUND | 10 | No quote serves the currency, payment method and amount. cause says why. |
| REASON_CREDIT_OR_PREDEPOSIT_REQUIRED | 20 | Quotes exist, but no credit line covers the amount. all_quotes shows the prefunding each quote needs. |
| REASON_AMOUNT_TOO_SMALL | 30 | The settlement_amount is too small to pay out anything after the quote's fix. Retry with a larger settlement_amount. |
| REASON_CCP_LIMIT_EXCEEDED | 40 | Quotes exist, but each has ccp_limit_exceeded set. Retry later or with a smaller amount. |



<a name="tzero-v1-payment-QuoteNotFoundCause"></a>

### QuoteNotFoundCause
Why no quote serves a request that fails with REASON_QUOTE_NOT_FOUND.

| Name | Number | Description |
| ---- | ------ | ----------- |
| QUOTE_NOT_FOUND_CAUSE_UNSPECIFIED | 0 | No cause is named: no quote is available to the Payout Requester for the currency and payment method, or no named cause holds for every such quote. |
| QUOTE_NOT_FOUND_CAUSE_ATTRIBUTE_VALUE_NOT_ACCEPTED | 10 | An attribute value of the payment is refused by every Payout Provider with a quote available to the Payout Requester for the currency and payment method; with quote_id, by the quote's Payout Provider. The value is one in attributes or one agreed for the Payout Requester. Check attributes; when they are correct, contact t-0. |
| QUOTE_NOT_FOUND_CAUSE_AMOUNT_TOO_LARGE | 20 | The amount is above the maximum of every quote available to the Payout Requester for the currency and payment method. Retry with a smaller amount. |



<a name="tzero-v1-payment-QuoteType"></a>

### QuoteType


| Name | Number | Description |
| ---- | ------ | ----------- |
| QUOTE_TYPE_UNSPECIFIED | 0 |  |
| QUOTE_TYPE_REALTIME | 1 |  |


 <!-- end enums -->


