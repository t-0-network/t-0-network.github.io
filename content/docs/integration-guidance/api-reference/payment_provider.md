---
weight: 332
title: "Payment Provider"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
---

<a name="tzero-v1-payment-ProviderService"></a>

## ProviderService
Provider surface for executing payouts and receiving payment, limit, and ledger updates.

All methods of this service must be idempotent, meaning they are safe to retry and multiple calls with the same idempotency key must not have additional effect.

| Method | Description |
| ------ | ----------- |
| [PayOut](#tzero-v1-payment-ProviderService-PayOut) | Requests a pay-out to the recipient. After answering `accepted`, make the pay-out and report its final result with FinalizePayout. |
| [UpdatePayment](#tzero-v1-payment-ProviderService-UpdatePayment) | Reports the current status of a payment — either a success or a failure. This method should be idempotent, meaning that multiple calls with the same idempotency key will have no additional effect. |
| [UpdateLimit](#tzero-v1-payment-ProviderService-UpdateLimit) | Delivers both credit lines with each counterpart, one in each direction, after a change of a line's limit, credit usage or reserve. Both providers of the pair receive the same figures, so a creditor sees how much of its line the borrower has used and how much is left. |
| [AppendLedgerEntries](#tzero-v1-payment-ProviderService-AppendLedgerEntries) | Carries ledger-entry updates for the provider's accounts. It can be used to keep track of the provider's exposure to other participants and other important financial events. (see the list in the message below) |
| [ApprovePaymentQuotes](#tzero-v1-payment-ProviderService-ApprovePaymentQuotes) | Approves the final pay-out quote — the "Last Look" after a manual AML check, before the payout executes. The network can repeat this call for the same `payment_id` with a different quote, rate and amounts: answer each call from the values it carries, not with an earlier answer for that `payment_id`. |


<div class="api-method">

<a name="tzero-v1-payment-ProviderService-PayOut"></a>

### PayOut

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Requests a pay-out to the recipient. After answering `accepted`, make the pay-out and report its final
result with FinalizePayout.

<div class="api-message api-request">

<a name="tzero-v1-payment-PayoutRequest"></a><a name="tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutRequest"></a>

#### PayoutRequest


| Field | Type | Description |
| ----- | ---- | ----------- |
| payment_id | [uint64](../scalar/#uint64) | Payment id assigned by the network. Store it to reference this payment in FinalizePayout later. |
| payout_id | [uint64](../scalar/#uint64) | **Deprecated.** payout_id is deprecated now, since it's 1->1 mapping between payout_id and payment_id |
| currency | [string](../scalar/#string) | currency of the payout (participant could support multiple currencies) This is the currency in which the payout should be made. |
| client_quote_id | [string](../scalar/#string) | Client quote id of this pay-out's quote (the provider provides the quote IDs in the UpdateQuote rpc). The quote's rate equals `payout_rate.rate` when `payout_rate.attributes` is empty; with attributes the two can differ. |
| amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | amount in currency of the payout This is the amount that should be paid out to the recipient. |
| payout_details | optional [tzero.v1.common.PaymentDetails](../common_payment_method/#tzero-v1-common-PaymentDetails) | Payment details specifying how the payout should be made (bank transfer, crypto transfer, etc.). |
| pay_in_provider_id | [uint32](../scalar/#uint32) | ID of the Payout Requester that initiated the payout. |
| payout_rate | [PayoutRate](#tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutRate) | Rate and fix for this pay-out, and the adjustment for each attribute value of the payment. Compare each value with the default for its attribute when the payment was created. A value other than that default was declared for this payment: check it against the payment data. A value equal to that default may be the default itself, which the payment did not declare. |
| ccp_id | optional [uint32](../scalar/#uint32) | Central Counterparty (CCP) this payment runs through: the settlement amount is then owed by the CCP, not by the Payout Requester. Absent for a direct payment. |
| travel_rule_data | [PayoutRequest.TravelRuleData](#tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutRequest-TravelRuleData) |  |


<a name="tzero-v1-payment-PayoutRate"></a><a name="tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutRate"></a>

##### PayoutRate
Rate and fix for a pay-out, and the adjustment for each attribute value of the payment.

| Field | Type | Description |
| ----- | ---- | ----------- |
| rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Rate for the pay-out after the adjustments in `attributes`, pay-out currency per USD. Without attributes it is the rate of the quote. |
| fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Fixed charge of the quote, in USD. Attributes do not change it. |
| attributes | repeated [PayoutRate.Attribute](#tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutRate-Attribute) | One entry per attribute the rate was computed with, including those at 0 %; empty when there is none. |


<a name="tzero-v1-payment-PayoutRate-Attribute"></a><a name="tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutRate-Attribute"></a>

##### PayoutRate.Attribute
One attribute value of the payment and the adjustment for it.

| Field | Type | Description |
| ----- | ---- | ----------- |
| percent | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Percent of the rate: above zero a surcharge, below zero a discount, zero no change. No sign rule: every sign is valid. |
| flow_type | [tzero.v1.common.FlowType](../common_payment_attribute/#tzero-v1-common-FlowType) | **One of `value`.**  |
| party_relationship | [tzero.v1.common.PartyRelationship](../common_payment_attribute/#tzero-v1-common-PartyRelationship) | **One of `value`.**  |


<a name="tzero-v1-payment-PayoutRequest-TravelRuleData"></a><a name="tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutRequest-TravelRuleData"></a>

##### PayoutRequest.TravelRuleData


| Field | Type | Description |
| ----- | ---- | ----------- |
| originator | repeated [ivms101.Person](../travel-rule/person/#ivms101-Person) | the natural or legal person that requests payment with the Payout Requester |
| beneficiary | repeated [ivms101.Person](../travel-rule/person/#ivms101-Person) | the natural or legal person or legal arrangement who is identified by the originator as the receiver of the requested payment. |
| originator_provider | optional [ivms101.Person](../travel-rule/person/#ivms101-Person) | IVMS101 travel rule data of the Payout Requester's legal entity. Taken from the originator entity in the corresponding CreatePaymentRequest. |
| payment_purpose | optional [ivms101.PaymentPurpose](../travel-rule/payment-purpose/#ivms101-PaymentPurpose) | Why the payment is made, and the facts that support it, from the Payout Requester. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-payment-PayoutResponse"></a><a name="tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutResponse"></a>

#### PayoutResponse


| Field | Type | Description |
| ----- | ---- | ----------- |
| legal_entity_id | optional [uint32](../scalar/#uint32) | Legal entity of the Payout Provider (the beneficiary provider). Required only when the provider has more than one. |
| accepted | [PayoutResponse.Accepted](#tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutResponse-Accepted) | **One of `result`.** Accepted response - means the payout was accepted by the Payout Provider, which is then obligated to make a pay-out. |
| failed | [PayoutResponse.Failed](#tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutResponse-Failed) | **One of `result`.** Failure response - means the payout was not executed successfully, e.g. the payout provider could not process the payout. |
| manual_aml_check | [PayoutResponse.ManualAmlCheck](#tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutResponse-ManualAmlCheck) | **One of `result`.** Manual AML check required - means the payout provider requires additional Anti-Money Laundering (AML) verification before the payment can proceed. The Payout Provider will need to perform the manual AML check and then call CompleteManualAmlCheck rpc with the result of the check. |


<a name="tzero-v1-payment-PayoutResponse-Accepted"></a><a name="tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutResponse-Accepted"></a>

##### PayoutResponse.Accepted


This message has no fields defined.

<a name="tzero-v1-payment-PayoutResponse-Failed"></a><a name="tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutResponse-Failed"></a>

##### PayoutResponse.Failed


| Field | Type | Description |
| ----- | ---- | ----------- |
| reason | [PayoutResponse.Failed.Reason](#tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutResponse-Failed-Reason) |  |
| details | optional [string](../scalar/#string) | For a wrong attribute value in `PayoutRequest.payout_rate.attributes`, name the attribute. |


<a name="tzero-v1-payment-PayoutResponse-Failed-Reason"></a><a name="tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutResponse-Failed-Reason"></a>

##### PayoutResponse.Failed.Reason


| Name | Number | Description |
| ---- | ------ | ----------- |
| REASON_UNSPECIFIED | 0 |  |


<a name="tzero-v1-payment-PayoutResponse-ManualAmlCheck"></a><a name="tzero-v1-payment-ProviderService-PayOut--tzero-v1-payment-PayoutResponse-ManualAmlCheck"></a>

##### PayoutResponse.ManualAmlCheck


This message has no fields defined.

</div>

</div>

<div class="api-method">

<a name="tzero-v1-payment-ProviderService-UpdatePayment"></a>

### UpdatePayment

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Reports the current status of a payment — either a success or a failure.
This method should be idempotent, meaning that multiple calls with the same idempotency key will have no additional effect.

<div class="api-message api-request">

<a name="tzero-v1-payment-UpdatePaymentRequest"></a><a name="tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest"></a>

#### UpdatePaymentRequest


| Field | Type | Description |
| ----- | ---- | ----------- |
| payment_id | [uint64](../scalar/#uint64) | payment_id is a payment id in the T-0 network. The upper bound is the largest value the network assigns, so a provider can store it in a signed 64-bit column. |
| payment_client_id | [string](../scalar/#string) | payment_client_id is a payment id assigned by the client, this is the same id that was provided in the CreatePaymentRequest. |
| accepted | [UpdatePaymentRequest.Accepted](#tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-Accepted) | **One of `result`.** Accepted response - means the payout was accepted by the Payout Provider, which is then obligated to make a pay-out. |
| failed | [UpdatePaymentRequest.Failed](#tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-Failed) | **One of `result`.** Payment failed and would not be retried. |
| confirmed | [UpdatePaymentRequest.Confirmed](#tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-Confirmed) | **One of `result`.** Confirmed response - final state meaning the payout was executed successfully and the payment is now complete. This happens when the payout is successfully processed by the payout provider, and the payment was made to the recipient. |
| manual_aml_check | [UpdatePaymentRequest.ManualAmlCheck](#tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-ManualAmlCheck) | **One of `result`.** In case of manual AML check, the Payout Provider needs to perform additional checks and then call CompleteManualAmlCheck rpc with the result of the check. |
| sent | [UpdatePaymentRequest.Sent](#tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-Sent) | **One of `result`.** Sent response - means the Payout Provider sent the pay-out to the payment rail; Confirmed or Failed follows. |


<a name="tzero-v1-payment-UpdatePaymentRequest-Accepted"></a><a name="tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-Accepted"></a>

##### UpdatePaymentRequest.Accepted


| Field | Type | Description |
| ----- | ---- | ----------- |
| payout_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | amount in currency of the payout |
| travel_rule_data | [UpdatePaymentRequest.Accepted.TravelRuleData](#tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-Accepted-TravelRuleData) |  |
| rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Exchange rate the network applied to this payout, pay-out currency per USD. |
| fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Fixed charge in USD included in the settlement amount for this payout. |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Final USD obligation persisted by the network for this accepted payout. |


<a name="tzero-v1-payment-UpdatePaymentRequest-Accepted-TravelRuleData"></a><a name="tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-Accepted-TravelRuleData"></a>

##### UpdatePaymentRequest.Accepted.TravelRuleData


| Field | Type | Description |
| ----- | ---- | ----------- |
| beneficiary_provider | [ivms101.Person](../travel-rule/person/#ivms101-Person) |  |


<a name="tzero-v1-payment-UpdatePaymentRequest-Failed"></a><a name="tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-Failed"></a>

##### UpdatePaymentRequest.Failed


| Field | Type | Description |
| ----- | ---- | ----------- |
| reason | [UpdatePaymentRequest.Failed.Reason](#tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-Failed-Reason) |  |
| details | optional [string](../scalar/#string) |  |


<a name="tzero-v1-payment-UpdatePaymentRequest-Failed-Reason"></a><a name="tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-Failed-Reason"></a>

##### UpdatePaymentRequest.Failed.Reason
Additive-only. Consumers must treat unknown values as UNSPECIFIED.

| Name | Number | Description |
| ---- | ------ | ----------- |
| REASON_UNSPECIFIED | 0 |  |
| REASON_NO_QUOTE_AFTER_AML_APPROVAL | 1 | AML review completed, but the Payout Provider no longer has a valid quote available. |
| REASON_QUOTE_REJECTED_AFTER_AML_APPROVAL | 2 | AML review completed and a new quote was required, but the Payout Requester rejected the updated quote (e.g. due to rate change after AML delay). |
| REASON_AML_RISK_CHECK_FAILED | 3 | Payment was rejected by the Payout Provider because the AML / risk checks failed. |
| REASON_CREDIT_LIMIT_EXCEEDED_AFTER_AML_APPROVAL | 4 | AML review completed and a new quote was found, but the updated settlement amount exceeds the Payout Requester's credit limit with the Payout Provider, or with the CCP of the payment. |
| REASON_REJECTED_BY_BENEFICIARY | 5 | The Payout Provider rejected the initial PayOut request (no AML check involved). |
| REASON_FINALIZE_FAILURE | 6 | The Payout Provider accepted initially, then reported failure via FinalizePayout (e.g. payment rails rejected). |
| REASON_CCP_LIMIT_EXCEEDED_AFTER_AML_APPROVAL | 10 | AML review completed and a new quote was found, but the updated settlement amount exceeds the CCP's limit at the Payout Provider. |


<a name="tzero-v1-payment-UpdatePaymentRequest-Confirmed"></a><a name="tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-Confirmed"></a>

##### UpdatePaymentRequest.Confirmed


| Field | Type | Description |
| ----- | ---- | ----------- |
| paid_out_at | [google.protobuf.Timestamp](../scalar/#google-protobuf-Timestamp) | Time of the payout. No validation: the field is absent when the exact payout time is not known, so treat absence as unknown and fall back to the provider's own recorded time for this update rather than rejecting the callback. |
| receipt | optional [tzero.v1.common.PaymentReceipt](../common_payment_receipt/#tzero-v1-common-PaymentReceipt) | Payment receipt might contain metadata about payment recognizable by the Payout Requester. |


<a name="tzero-v1-payment-UpdatePaymentRequest-ManualAmlCheck"></a><a name="tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-ManualAmlCheck"></a>

##### UpdatePaymentRequest.ManualAmlCheck


This message has no fields defined.

<a name="tzero-v1-payment-UpdatePaymentRequest-Sent"></a><a name="tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentRequest-Sent"></a>

##### UpdatePaymentRequest.Sent


| Field | Type | Description |
| ----- | ---- | ----------- |
| receipt | optional [tzero.v1.common.PaymentReceipt](../common_payment_receipt/#tzero-v1-common-PaymentReceipt) | Receipt to track the pay-out by, for example with the SWIFT UETR. Absent when the Payout Provider gave none; when it gives one later, a second Sent carries it. The receipt in Confirmed is the final one and can differ. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-payment-UpdatePaymentResponse"></a><a name="tzero-v1-payment-ProviderService-UpdatePayment--tzero-v1-payment-UpdatePaymentResponse"></a>

#### UpdatePaymentResponse


This message has no fields defined.

</div>

</div>

<div class="api-method">

<a name="tzero-v1-payment-ProviderService-UpdateLimit"></a>

### UpdateLimit

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Delivers both credit lines with each counterpart, one in each direction, after a change of a line's limit, credit usage or reserve.
Both providers of the pair receive the same figures, so a creditor sees how much of its line the borrower has used and how much is left.

<div class="api-message api-request">

<a name="tzero-v1-payment-UpdateLimitRequest"></a><a name="tzero-v1-payment-ProviderService-UpdateLimit--tzero-v1-payment-UpdateLimitRequest"></a>

#### UpdateLimitRequest
All the amounts are in USD

| Field | Type | Description |
| ----- | ---- | ----------- |
| limits | repeated [UpdateLimitRequest.Limit](#tzero-v1-payment-ProviderService-UpdateLimit--tzero-v1-payment-UpdateLimitRequest-Limit) | One Limit per counterpart. |


<a name="tzero-v1-payment-UpdateLimitRequest-Limit"></a><a name="tzero-v1-payment-ProviderService-UpdateLimit--tzero-v1-payment-UpdateLimitRequest-Limit"></a>

##### UpdateLimitRequest.Limit
Both credit lines between the receiving provider and one counterpart.
Updates can arrive out of order: store each line separately and apply it only when its `version` is higher than the stored one.

| Field | Type | Description |
| ----- | ---- | ----------- |
| version | [int64](../scalar/#int64) | **Deprecated.** Deprecated: same as `credit_from.version`. |
| counterpart_id | [int32](../scalar/#int32) | Id of the counterpart, the other provider of both credit lines in this Limit. |
| payout_limit | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | **Deprecated.** Deprecated: same as `credit_from.credit_left`. no validation: any sign is valid. |
| credit_limit | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | **Deprecated.** Deprecated: same as `credit_from.credit_limit`. no validation: any sign is valid. |
| credit_usage | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | **Deprecated.** Deprecated: same as `credit_from.credit_usage`. no validation: negative after pre-funding. |
| reserve | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | **Deprecated.** Deprecated: same as `credit_from.reserve`. no validation: any sign is valid. |
| credit_from | [UpdateLimitRequest.Limit.CreditLine](#tzero-v1-payment-ProviderService-UpdateLimit--tzero-v1-payment-UpdateLimitRequest-Limit-CreditLine) | Credit line from the counterpart: the counterpart is the creditor, the receiving provider is the borrower. The network sets it in every Limit. |
| credit_to | [UpdateLimitRequest.Limit.CreditLine](#tzero-v1-payment-ProviderService-UpdateLimit--tzero-v1-payment-UpdateLimitRequest-Limit-CreditLine) | Credit line to the counterpart: the receiving provider is the creditor, the counterpart is the borrower. The network sets it in every Limit. In the Limit with `counterpart_id` 1, the network itself, it shows no usage and no reserve: only `credit_from` carries the receiving provider's fee debt. |


<a name="tzero-v1-payment-UpdateLimitRequest-Limit-CreditLine"></a><a name="tzero-v1-payment-ProviderService-UpdateLimit--tzero-v1-payment-UpdateLimitRequest-Limit-CreditLine"></a>

##### UpdateLimitRequest.Limit.CreditLine
One credit line, from a creditor to a borrower. The figures are the same in the Limit that each of the two providers receives.

| Field | Type | Description |
| ----- | ---- | ----------- |
| version | [int64](../scalar/#int64) | Version of this line. It grows with every change of the line. |
| credit_limit | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Maximum debt the creditor allows the borrower. 0 when there is no line. no validation: any sign is valid. |
| credit_usage | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Net debt of the borrower to the creditor, from the payouts and settlements between the two providers. The two lines of a pair carry the same debt with opposite signs, so `credit_from.credit_usage` = -`credit_to.credit_usage`: do not add them up. The Limit with `counterpart_id` 1 is the exception, see `credit_to`. no validation: negative when the creditor owes the borrower, for example after pre-funding. |
| reserve | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Amount held by the borrower's payments that are not final yet. The other line of the pair does not mirror it. no validation: any sign is valid. |
| credit_left | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Credit the borrower can still use: credit_left = credit_limit - credit_usage - reserve. Negative means the borrower is over the limit, for example after the creditor lowered it. no validation: any sign is valid. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-payment-UpdateLimitResponse"></a><a name="tzero-v1-payment-ProviderService-UpdateLimit--tzero-v1-payment-UpdateLimitResponse"></a>

#### UpdateLimitResponse


This message has no fields defined.

</div>

</div>

<div class="api-method">

<a name="tzero-v1-payment-ProviderService-AppendLedgerEntries"></a>

### AppendLedgerEntries

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Carries ledger-entry updates for the provider's accounts. It can be used to
keep track of the provider's exposure to other participants and other important financial events. (see the list in the message below)

<div class="api-message api-request">

<a name="tzero-v1-payment-AppendLedgerEntriesRequest"></a><a name="tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest"></a>

#### AppendLedgerEntriesRequest


| Field | Type | Description |
| ----- | ---- | ----------- |
| transactions | repeated [AppendLedgerEntriesRequest.Transaction](#tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-Transaction) | This is a list of transactions that were appended to the ledger of the provider. The transaction_id should be used to identify the transaction and ensure that it is processed only once. |


<a name="tzero-v1-payment-AppendLedgerEntriesRequest-Transaction"></a><a name="tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-Transaction"></a>

##### AppendLedgerEntriesRequest.Transaction


| Field | Type | Description |
| ----- | ---- | ----------- |
| transaction_id | [uint64](../scalar/#uint64) | transaction_id is an incrementally growing identifier for the transaction. It could have gaps and could be out of order, but it is unique for each transaction. |
| entries | repeated [AppendLedgerEntriesRequest.LedgerEntry](#tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-LedgerEntry) | entries is a list of ledger entries that were appended to the ledger of the provider. Each entry represents a financial event that occurred in the provider's accounts. |
| payout | [AppendLedgerEntriesRequest.Transaction.Payout](#tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-Payout) | **One of `transaction_details`.**  |
| provider_settlement | [AppendLedgerEntriesRequest.Transaction.ProviderSettlement](#tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-ProviderSettlement) | **One of `transaction_details`.**  |
| fee_settlement | [AppendLedgerEntriesRequest.Transaction.FeeSettlement](#tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-FeeSettlement) | **One of `transaction_details`.**  |
| pi_funds_received | [AppendLedgerEntriesRequest.Transaction.PiFundsReceived](#tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-PiFundsReceived) | **One of `transaction_details`.**  |


<a name="tzero-v1-payment-AppendLedgerEntriesRequest-LedgerEntry"></a><a name="tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-LedgerEntry"></a>

##### AppendLedgerEntriesRequest.LedgerEntry


| Field | Type | Description |
| ----- | ---- | ----------- |
| account_owner_id | [uint32](../scalar/#uint32) | 1 is network account, others are ids of participants |
| account_type | [AppendLedgerEntriesRequest.AccountType](#tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-AccountType) | account_type is the type of the account that the entry belongs to. It is used to categorize the entries and understand the nature of the financial event. |
| debit | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | debit is the amount that was debited from the account. If the entry is a credit, this field should be 0. |
| credit | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | credit is the amount that was credited to the account. If the entry is a debit, this field should be 0. |


<a name="tzero-v1-payment-AppendLedgerEntriesRequest-AccountType"></a><a name="tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-AccountType"></a>

##### AppendLedgerEntriesRequest.AccountType


| Name | Number | Description |
| ---- | ------ | ----------- |
| ACCOUNT_TYPE_UNSPECIFIED | 0 |  |
| ACCOUNT_TYPE_BALANCE | 20 |  |
| ACCOUNT_TYPE_PAY_IN | 40 |  |
| ACCOUNT_TYPE_PAY_OUT | 50 |  |
| ACCOUNT_TYPE_FEE_EXPENSE | 60 | Reflects the fees that the provider has to pay for the services provided by the network. |
| ACCOUNT_TYPE_SETTLEMENT_IN | 80 |  |
| ACCOUNT_TYPE_SETTLEMENT_OUT | 90 |  |
| ACCOUNT_TYPE_PAYMENT_INTENT_IN | 100 |  |
| ACCOUNT_TYPE_PAYMENT_INTENT_OUT | 110 |  |


<a name="tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-Payout"></a><a name="tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-Payout"></a>

##### AppendLedgerEntriesRequest.Transaction.Payout


| Field | Type | Description |
| ----- | ---- | ----------- |
| payment_id | [uint64](../scalar/#uint64) |  |


<a name="tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-ProviderSettlement"></a><a name="tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-ProviderSettlement"></a>

##### AppendLedgerEntriesRequest.Transaction.ProviderSettlement
An on-chain settlement between two providers. The on-chain fields let the
counterparty reconcile the settlement against the USDT transfer actually
sent. The settlement participants and USD amount below are authoritative;
the ledger entries remain authoritative for the resulting account balances.
Each recipient's counterparty is whichever provider id is not its own.

| Field | Type | Description |
| ----- | ---- | ----------- |
| settlement_id | [uint64](../scalar/#uint64) |  |
| blockchain | [tzero.v1.common.Blockchain](../common_common/#tzero-v1-common-Blockchain) | no validation: observed settlement chain; informational reconciliation descriptor. defined_only intentionally omitted: this flows network->provider and the receiving provider may lag common.Blockchain, so defined_only would reject an append carrying a newly-added chain. |
| tx_hash | [string](../scalar/#string) | no validation: observed on-chain transaction hash; informational descriptor for reconciliation, not a gating constraint |
| on_chain_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Observed on-chain (USDT) amount; differs from the settlement amount the ledger entries encode (full precision vs. truncated to cents). |
| sender_provider_id | [uint32](../scalar/#uint32) | Provider whose ledger records this settlement as SETTLEMENT_OUT (the sender). |
| receiver_provider_id | [uint32](../scalar/#uint32) | Provider whose ledger records this settlement as SETTLEMENT_IN (the receiver). |
| amount_usd | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Settlement amount in USD, truncated to cents. Differs from on_chain_amount (full-precision USDT); equals the settlement ledger leg's credit/debit. |


<a name="tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-FeeSettlement"></a><a name="tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-FeeSettlement"></a>

##### AppendLedgerEntriesRequest.Transaction.FeeSettlement


| Field | Type | Description |
| ----- | ---- | ----------- |
| fee_settlement_id | [uint64](../scalar/#uint64) |  |
| amount_usd | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Fee settlement amount in USD, truncated to cents. Equals the SETTLEMENT_OUT credit this fee produces. The fee always flows to the network from the provider receiving this callback. |


<a name="tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-PiFundsReceived"></a><a name="tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-PiFundsReceived"></a>

##### AppendLedgerEntriesRequest.Transaction.PiFundsReceived
Funds were received from the payer by the Collection Provider, creating the
inter-provider obligation to settle. The descriptor fields mirror values
the entries already encode; the entries remain authoritative for balances.
Only payment_intent_id is guaranteed non-zero; the remaining descriptor
fields may be zero-valued.

| Field | Type | Description |
| ----- | ---- | ----------- |
| payment_intent_id | [uint64](../scalar/#uint64) |  |
| pay_in_provider_id | [uint32](../scalar/#uint32) | the Collection Provider that received the funds |
| beneficiary_provider_id | [uint32](../scalar/#uint32) | the Collection Requester that created the intent |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | no validation: descriptor mirror of the entries, which are authoritative for balances |
| beneficiary_fee | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | no validation: descriptor mirror of the entries, which are authoritative for balances |
| pay_in_fee | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | no validation: descriptor mirror of the entries, which are authoritative for balances |


</div>

<div class="api-message api-response">

<a name="tzero-v1-payment-AppendLedgerEntriesResponse"></a><a name="tzero-v1-payment-ProviderService-AppendLedgerEntries--tzero-v1-payment-AppendLedgerEntriesResponse"></a>

#### AppendLedgerEntriesResponse


This message has no fields defined.

</div>

</div>

<div class="api-method">

<a name="tzero-v1-payment-ProviderService-ApprovePaymentQuotes"></a>

### ApprovePaymentQuotes

<div class="api-idempotency">

[IDEMPOTENT](/docs/integration-guidance/idempotency/#request-categories)

</div>

Approves the final pay-out quote — the "Last Look" after a manual AML check, before the payout executes.
The network can repeat this call for the same `payment_id` with a different quote, rate and amounts: answer each call from the values it carries, not with an earlier answer for that `payment_id`.

<div class="api-message api-request">

<a name="tzero-v1-payment-ApprovePaymentQuoteRequest"></a><a name="tzero-v1-payment-ProviderService-ApprovePaymentQuotes--tzero-v1-payment-ApprovePaymentQuoteRequest"></a>

#### ApprovePaymentQuoteRequest


| Field | Type | Description |
| ----- | ---- | ----------- |
| payment_id | [uint64](../scalar/#uint64) | Payment id assigned by the network, identifying the payment being re-quoted. |
| pay_out_quote_id | [int64](../scalar/#int64) | Updated pay-out quote id the approval applies to. |
| pay_out_rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Exchange rate the network applied to this payout, pay-out currency per USD. |
| pay_out_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Updated payout amount in the pay-out currency. |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Updated settlement amount in USD. |
| pay_out_fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) | Fixed charge in USD included in the settlement amount for this payout. |


</div>

<div class="api-message api-response">

<a name="tzero-v1-payment-ApprovePaymentQuoteResponse"></a><a name="tzero-v1-payment-ProviderService-ApprovePaymentQuotes--tzero-v1-payment-ApprovePaymentQuoteResponse"></a>

#### ApprovePaymentQuoteResponse
An answer is not the payment outcome. `UpdatePayment` reports the outcome:
`UpdatePaymentRequest.Accepted` carries the final rate, fixed charge and settlement amount, and
`UpdatePaymentRequest.Failed` ends the payment.

| Field | Type | Description |
| ----- | ---- | ----------- |
| accepted | [ApprovePaymentQuoteResponse.Accepted](#tzero-v1-payment-ProviderService-ApprovePaymentQuotes--tzero-v1-payment-ApprovePaymentQuoteResponse-Accepted) | **One of `result`.**  |
| rejected | [ApprovePaymentQuoteResponse.Rejected](#tzero-v1-payment-ProviderService-ApprovePaymentQuotes--tzero-v1-payment-ApprovePaymentQuoteResponse-Rejected) | **One of `result`.**  |


<a name="tzero-v1-payment-ApprovePaymentQuoteResponse-Accepted"></a><a name="tzero-v1-payment-ProviderService-ApprovePaymentQuotes--tzero-v1-payment-ApprovePaymentQuoteResponse-Accepted"></a>

##### ApprovePaymentQuoteResponse.Accepted


This message has no fields defined.

<a name="tzero-v1-payment-ApprovePaymentQuoteResponse-Rejected"></a><a name="tzero-v1-payment-ProviderService-ApprovePaymentQuotes--tzero-v1-payment-ApprovePaymentQuoteResponse-Rejected"></a>

##### ApprovePaymentQuoteResponse.Rejected


This message has no fields defined.

</div>

</div>