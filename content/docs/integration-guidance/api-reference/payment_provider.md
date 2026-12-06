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

| Method Name | Request Type | Response Type | Description |
| ----------- | ------------ | ------------- | ------------|
| PayOut | [PayoutRequest](#tzero-v1-payment-PayoutRequest) | [PayoutResponse](#tzero-v1-payment-PayoutResponse) | Requests a pay-out to the recipient. After answering `accepted`, make the pay-out and report its final result with FinalizePayout. |
| UpdatePayment | [UpdatePaymentRequest](#tzero-v1-payment-UpdatePaymentRequest) | [UpdatePaymentResponse](#tzero-v1-payment-UpdatePaymentResponse) | Reports the current status of a payment — either a success or a failure. This method should be idempotent, meaning that multiple calls with the same idempotency key will have no additional effect. |
| UpdateLimit | [UpdateLimitRequest](#tzero-v1-payment-UpdateLimitRequest) | [UpdateLimitResponse](#tzero-v1-payment-UpdateLimitResponse) | Delivers updated credit limit and credit usage. |
| AppendLedgerEntries | [AppendLedgerEntriesRequest](#tzero-v1-payment-AppendLedgerEntriesRequest) | [AppendLedgerEntriesResponse](#tzero-v1-payment-AppendLedgerEntriesResponse) | Carries ledger-entry updates for the provider's accounts. It can be used to keep track of the provider's exposure to other participants and other important financial events. (see the list in the message below) |
| ApprovePaymentQuotes | [ApprovePaymentQuoteRequest](#tzero-v1-payment-ApprovePaymentQuoteRequest) | [ApprovePaymentQuoteResponse](#tzero-v1-payment-ApprovePaymentQuoteResponse) | Approves the final pay-out quote — the "Last Look" after a manual AML check, before the payout executes. The network can repeat this call for the same `payment_id` with a different quote, rate and amounts: answer each call from the values it carries, not with an earlier answer for that `payment_id`. |

 <!-- end services -->


##  Requests And Response Types


<a name="tzero-v1-payment-AppendLedgerEntriesRequest"></a>

### AppendLedgerEntriesRequest



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| transactions | [AppendLedgerEntriesRequest.Transaction](#tzero-v1-payment-AppendLedgerEntriesRequest-Transaction) | repeated | This is a list of transactions that were appended to the ledger of the provider. The transaction_id should be used to identify the transaction and ensure that it is processed only once. |







<a name="tzero-v1-payment-AppendLedgerEntriesRequest-LedgerEntry"></a>

### AppendLedgerEntriesRequest.LedgerEntry



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| account_owner_id | [uint32](../scalar/#uint32) |  | 1 is network account, others are ids of participants |
| account_type | [AppendLedgerEntriesRequest.AccountType](#tzero-v1-payment-AppendLedgerEntriesRequest-AccountType) |  | account_type is the type of the account that the entry belongs to. It is used to categorize the entries and understand the nature of the financial event. |
| debit | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | debit is the amount that was debited from the account. If the entry is a credit, this field should be 0. |
| credit | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | credit is the amount that was credited to the account. If the entry is a debit, this field should be 0. |







<a name="tzero-v1-payment-AppendLedgerEntriesRequest-Transaction"></a>

### AppendLedgerEntriesRequest.Transaction



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| transaction_id | [uint64](../scalar/#uint64) |  | transaction_id is an incrementally growing identifier for the transaction. It could have gaps and could be out of order, but it is unique for each transaction. |
| entries | [AppendLedgerEntriesRequest.LedgerEntry](#tzero-v1-payment-AppendLedgerEntriesRequest-LedgerEntry) | repeated | entries is a list of ledger entries that were appended to the ledger of the provider. Each entry represents a financial event that occurred in the provider's accounts. |
| payout | [AppendLedgerEntriesRequest.Transaction.Payout](#tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-Payout) |  |  |
| provider_settlement | [AppendLedgerEntriesRequest.Transaction.ProviderSettlement](#tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-ProviderSettlement) |  |  |
| fee_settlement | [AppendLedgerEntriesRequest.Transaction.FeeSettlement](#tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-FeeSettlement) |  |  |
| pi_funds_received | [AppendLedgerEntriesRequest.Transaction.PiFundsReceived](#tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-PiFundsReceived) |  |  |







<a name="tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-FeeSettlement"></a>

### AppendLedgerEntriesRequest.Transaction.FeeSettlement



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| fee_settlement_id | [uint64](../scalar/#uint64) |  |  |
| amount_usd | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Fee settlement amount in USD, truncated to cents. Equals the SETTLEMENT_OUT credit this fee produces. The fee always flows to the network from the provider receiving this callback. |







<a name="tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-Payout"></a>

### AppendLedgerEntriesRequest.Transaction.Payout



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_id | [uint64](../scalar/#uint64) |  |  |







<a name="tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-PiFundsReceived"></a>

### AppendLedgerEntriesRequest.Transaction.PiFundsReceived
Funds were received from the payer by the Collection Provider, creating the
inter-provider obligation to settle. The descriptor fields mirror values
the entries already encode; the entries remain authoritative for balances.
Only payment_intent_id is guaranteed non-zero; the remaining descriptor
fields may be zero-valued.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_intent_id | [uint64](../scalar/#uint64) |  |  |
| pay_in_provider_id | [uint32](../scalar/#uint32) |  | the Collection Provider that received the funds |
| beneficiary_provider_id | [uint32](../scalar/#uint32) |  | the Collection Requester that created the intent |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | no validation: descriptor mirror of the entries, which are authoritative for balances |
| beneficiary_fee | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | no validation: descriptor mirror of the entries, which are authoritative for balances |
| pay_in_fee | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | no validation: descriptor mirror of the entries, which are authoritative for balances |







<a name="tzero-v1-payment-AppendLedgerEntriesRequest-Transaction-ProviderSettlement"></a>

### AppendLedgerEntriesRequest.Transaction.ProviderSettlement
An on-chain settlement between two providers. The on-chain fields let the
counterparty reconcile the settlement against the USDT transfer actually
sent. The settlement participants and USD amount below are authoritative;
the ledger entries remain authoritative for the resulting account balances.
Each recipient's counterparty is whichever provider id is not its own.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| settlement_id | [uint64](../scalar/#uint64) |  |  |
| blockchain | [tzero.v1.common.Blockchain](../common_common/#tzero-v1-common-Blockchain) |  | no validation: observed settlement chain; informational reconciliation descriptor. defined_only intentionally omitted: this flows network->provider and the receiving provider may lag common.Blockchain, so defined_only would reject an append carrying a newly-added chain. |
| tx_hash | [string](../scalar/#string) |  | no validation: observed on-chain transaction hash; informational descriptor for reconciliation, not a gating constraint |
| on_chain_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Observed on-chain (USDT) amount; differs from the settlement amount the ledger entries encode (full precision vs. truncated to cents). |
| sender_provider_id | [uint32](../scalar/#uint32) |  | Provider whose ledger records this settlement as SETTLEMENT_OUT (the sender). |
| receiver_provider_id | [uint32](../scalar/#uint32) |  | Provider whose ledger records this settlement as SETTLEMENT_IN (the receiver). |
| amount_usd | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Settlement amount in USD, truncated to cents. Differs from on_chain_amount (full-precision USDT); equals the settlement ledger leg's credit/debit. |







<a name="tzero-v1-payment-AppendLedgerEntriesResponse"></a>

### AppendLedgerEntriesResponse



This message has no fields defined.






<a name="tzero-v1-payment-ApprovePaymentQuoteRequest"></a>

### ApprovePaymentQuoteRequest



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_id | [uint64](../scalar/#uint64) |  | Payment id assigned by the network, identifying the payment being re-quoted. |
| pay_out_quote_id | [int64](../scalar/#int64) |  | Updated pay-out quote id the approval applies to. |
| pay_out_rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Exchange rate the network applied to this payout, pay-out currency per USD. |
| pay_out_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Updated payout amount in the pay-out currency. |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Updated settlement amount in USD. |
| pay_out_fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Fixed charge in USD included in the settlement amount for this payout. |







<a name="tzero-v1-payment-ApprovePaymentQuoteResponse"></a>

### ApprovePaymentQuoteResponse
An answer is not the payment outcome. `UpdatePayment` reports the outcome:
`UpdatePaymentRequest.Accepted` carries the final rate, fixed charge and settlement amount, and
`UpdatePaymentRequest.Failed` ends the payment.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| accepted | [ApprovePaymentQuoteResponse.Accepted](#tzero-v1-payment-ApprovePaymentQuoteResponse-Accepted) |  |  |
| rejected | [ApprovePaymentQuoteResponse.Rejected](#tzero-v1-payment-ApprovePaymentQuoteResponse-Rejected) |  |  |







<a name="tzero-v1-payment-ApprovePaymentQuoteResponse-Accepted"></a>

### ApprovePaymentQuoteResponse.Accepted



This message has no fields defined.






<a name="tzero-v1-payment-ApprovePaymentQuoteResponse-Rejected"></a>

### ApprovePaymentQuoteResponse.Rejected



This message has no fields defined.






<a name="tzero-v1-payment-PaymentPurpose"></a>

### PaymentPurpose
Why the payment is made, and how the beneficiary is related to the originator.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| code | [PaymentPurpose.Purpose](#tzero-v1-payment-PaymentPurpose-Purpose) | optional | Why the payment is made. |
| relationship | [PaymentPurpose.BeneficiaryRelationship](#tzero-v1-payment-PaymentPurpose-BeneficiaryRelationship) | optional | How the beneficiary is related to the originator. |







<a name="tzero-v1-payment-PayoutRate"></a>

### PayoutRate
Rate and fix for a pay-out, and the adjustment for each attribute value of the payment.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Rate for the pay-out after the adjustments in `attributes`, pay-out currency per USD. Without attributes it is the rate of the quote. |
| fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Fixed charge of the quote, in USD. Attributes do not change it. |
| attributes | [PayoutRate.Attribute](#tzero-v1-payment-PayoutRate-Attribute) | repeated | One entry per attribute the rate was computed with, including those at 0 %; empty when there is none. |







<a name="tzero-v1-payment-PayoutRate-Attribute"></a>

### PayoutRate.Attribute
One attribute value of the payment and the adjustment for it.


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| percent | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Percent of the rate: above zero a surcharge, below zero a discount, zero no change. No sign rule: every sign is valid. |
| flow_type | [tzero.v1.common.FlowType](../scalar/#tzero-v1-common-FlowType) |  |  |
| party_relationship | [tzero.v1.common.PartyRelationship](../scalar/#tzero-v1-common-PartyRelationship) |  |  |







<a name="tzero-v1-payment-PayoutRequest"></a>

### PayoutRequest



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_id | [uint64](../scalar/#uint64) |  | Payment id assigned by the network. Store it to reference this payment in FinalizePayout later. |
| payout_id | [uint64](../scalar/#uint64) |  | **Deprecated.** payout_id is deprecated now, since it's 1->1 mapping between payout_id and payment_id |
| currency | [string](../scalar/#string) |  | currency of the payout (participant could support multiple currencies) This is the currency in which the payout should be made. |
| client_quote_id | [string](../scalar/#string) |  | Client quote id of this pay-out's quote (the provider provides the quote IDs in the UpdateQuote rpc). The quote's rate equals `payout_rate.rate` when `payout_rate.attributes` is empty; with attributes the two can differ. |
| amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | amount in currency of the payout This is the amount that should be paid out to the recipient. |
| payout_details | [tzero.v1.common.PaymentDetails](../common_payment_method/#tzero-v1-common-PaymentDetails) | optional | Payment details specifying how the payout should be made (bank transfer, crypto transfer, etc.). |
| pay_in_provider_id | [uint32](../scalar/#uint32) |  | ID of the Payout Requester that initiated the payout. |
| payout_rate | [PayoutRate](#tzero-v1-payment-PayoutRate) |  | Rate and fix for this pay-out, and the adjustment for each attribute value of the payment. Compare each value with the default for its attribute when the payment was created. A value other than that default was declared for this payment: check it against the payment data. A value equal to that default may be the default itself, which the payment did not declare. |
| travel_rule_data | [PayoutRequest.TravelRuleData](#tzero-v1-payment-PayoutRequest-TravelRuleData) |  |  |







<a name="tzero-v1-payment-PayoutRequest-TravelRuleData"></a>

### PayoutRequest.TravelRuleData



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| originator | [ivms101.Person](../ivms_ivms101/#ivms101-Person) | repeated | the natural or legal person that requests payment with the Payout Requester |
| beneficiary | [ivms101.Person](../ivms_ivms101/#ivms101-Person) | repeated | the natural or legal person or legal arrangement who is identified by the originator as the receiver of the requested payment. |
| originator_provider | [ivms101.Person](../ivms_ivms101/#ivms101-Person) | optional | IVMS101 travel rule data of the Payout Requester's legal entity. Taken from the originator entity in the corresponding CreatePaymentRequest. |
| payment_purpose | [PaymentPurpose](#tzero-v1-payment-PaymentPurpose) | optional | Why the payment is made and how the beneficiary is related to the originator, from the Payout Requester. |







<a name="tzero-v1-payment-PayoutResponse"></a>

### PayoutResponse



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| beneficiary_provider_legal_entity_id | [uint32](../scalar/#uint32) | optional | Legal entity ID of the payout provider handling this transaction. Required when the provider has multiple registered legal entities. If the provider has a single entity, this field may be omitted. |
| accepted | [PayoutResponse.Accepted](#tzero-v1-payment-PayoutResponse-Accepted) |  | Accepted response - means the payout was accepted by the Payout Provider, which is then obligated to make a pay-out. |
| failed | [PayoutResponse.Failed](#tzero-v1-payment-PayoutResponse-Failed) |  | Failure response - means the payout was not executed successfully, e.g. the payout provider could not process the payout. |
| manual_aml_check | [PayoutResponse.ManualAmlCheck](#tzero-v1-payment-PayoutResponse-ManualAmlCheck) |  | Manual AML check required - means the payout provider requires additional Anti-Money Laundering (AML) verification before the payment can proceed. The Payout Provider will need to perform the manual AML check and then call CompleteManualAmlCheck rpc with the result of the check. |







<a name="tzero-v1-payment-PayoutResponse-Accepted"></a>

### PayoutResponse.Accepted



This message has no fields defined.






<a name="tzero-v1-payment-PayoutResponse-Failed"></a>

### PayoutResponse.Failed



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| reason | [PayoutResponse.Failed.Reason](#tzero-v1-payment-PayoutResponse-Failed-Reason) |  |  |
| details | [string](../scalar/#string) | optional | For a wrong attribute value in `PayoutRequest.payout_rate.attributes`, name the attribute. |







<a name="tzero-v1-payment-PayoutResponse-ManualAmlCheck"></a>

### PayoutResponse.ManualAmlCheck



This message has no fields defined.






<a name="tzero-v1-payment-UpdateLimitRequest"></a>

### UpdateLimitRequest
All the amounts are in USD


| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| limits | [UpdateLimitRequest.Limit](#tzero-v1-payment-UpdateLimitRequest-Limit) | repeated | can contain one or more Limit messages, each representing a credit limit for a specific counterparty provider. |







<a name="tzero-v1-payment-UpdateLimitRequest-Limit"></a>

### UpdateLimitRequest.Limit



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| version | [int64](../scalar/#int64) |  | Version of the limit with this counterpart. It can go down. |
| counterpart_id | [int32](../scalar/#int32) |  | the Id of the counterparty provider, e.g. the provider that is providing the credit limit. Usually the Payout Provider, which extends the credit line to the Payout Requester. |
| payout_limit | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | payout_limit = credit_limit - credit_usage - reserve, negative value means credit limit is exceeded, e.g. if counterparty decreased credit limit. no validation: any sign is valid. |
| credit_limit | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | This is the credit limit that the counterparty is willing to extend to the provider. |
| credit_usage | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | This is the credit usage that the provider has used so far. It is the sum of all payouts made by the provider minus the settlement net (settlement balance). It could be negative if the provider has received more in settlements than made payouts. |
| reserve | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | This indicates how much is reserved for the pending payments (not yet finalized) |







<a name="tzero-v1-payment-UpdateLimitResponse"></a>

### UpdateLimitResponse



This message has no fields defined.






<a name="tzero-v1-payment-UpdatePaymentRequest"></a>

### UpdatePaymentRequest



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payment_id | [uint64](../scalar/#uint64) |  | payment_id is a payment id in the T-0 network. The upper bound is the largest value the network assigns, so a provider can store it in a signed 64-bit column. |
| payment_client_id | [string](../scalar/#string) |  | payment_client_id is a payment id assigned by the client, this is the same id that was provided in the CreatePaymentRequest. |
| accepted | [UpdatePaymentRequest.Accepted](#tzero-v1-payment-UpdatePaymentRequest-Accepted) |  | Accepted response - means the payout was accepted by the Payout Provider, which is then obligated to make a pay-out. |
| failed | [UpdatePaymentRequest.Failed](#tzero-v1-payment-UpdatePaymentRequest-Failed) |  | Payment failed and would not be retried. |
| confirmed | [UpdatePaymentRequest.Confirmed](#tzero-v1-payment-UpdatePaymentRequest-Confirmed) |  | Confirmed response - final state meaning the payout was executed successfully and the payment is now complete. This happens when the payout is successfully processed by the payout provider, and the payment was made to the recipient. |
| manual_aml_check | [UpdatePaymentRequest.ManualAmlCheck](#tzero-v1-payment-UpdatePaymentRequest-ManualAmlCheck) |  | In case of manual AML check, the Payout Provider needs to perform additional checks and then call CompleteManualAmlCheck rpc with the result of the check. |







<a name="tzero-v1-payment-UpdatePaymentRequest-Accepted"></a>

### UpdatePaymentRequest.Accepted



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| payout_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | amount in currency of the payout |
| travel_rule_data | [UpdatePaymentRequest.Accepted.TravelRuleData](#tzero-v1-payment-UpdatePaymentRequest-Accepted-TravelRuleData) |  |  |
| rate | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Exchange rate the network applied to this payout, pay-out currency per USD. |
| fix | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Fixed charge in USD included in the settlement amount for this payout. |
| settlement_amount | [tzero.v1.common.Decimal](../common_common/#tzero-v1-common-Decimal) |  | Final USD obligation persisted by the network for this accepted payout. |







<a name="tzero-v1-payment-UpdatePaymentRequest-Accepted-TravelRuleData"></a>

### UpdatePaymentRequest.Accepted.TravelRuleData



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| beneficiary_provider | [ivms101.Person](../ivms_ivms101/#ivms101-Person) |  |  |







<a name="tzero-v1-payment-UpdatePaymentRequest-Confirmed"></a>

### UpdatePaymentRequest.Confirmed



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| paid_out_at | [google.protobuf.Timestamp](../scalar/#google-protobuf-Timestamp) |  | Time of the payout. No validation: the field is absent when the exact payout time is not known, so treat absence as unknown and fall back to the provider's own recorded time for this update rather than rejecting the callback. |
| receipt | [tzero.v1.common.PaymentReceipt](../common_payment_receipt/#tzero-v1-common-PaymentReceipt) | optional | Payment receipt might contain metadata about payment recognizable by the Payout Requester. |







<a name="tzero-v1-payment-UpdatePaymentRequest-Failed"></a>

### UpdatePaymentRequest.Failed



| Field | Type | Label | Description |
| ----- | ---- | ----- | ----------- |
| reason | [UpdatePaymentRequest.Failed.Reason](#tzero-v1-payment-UpdatePaymentRequest-Failed-Reason) |  |  |
| details | [string](../scalar/#string) | optional |  |







<a name="tzero-v1-payment-UpdatePaymentRequest-ManualAmlCheck"></a>

### UpdatePaymentRequest.ManualAmlCheck



This message has no fields defined.






<a name="tzero-v1-payment-UpdatePaymentResponse"></a>

### UpdatePaymentResponse



This message has no fields defined.





 <!-- end messages -->


<a name="tzero-v1-payment-AppendLedgerEntriesRequest-AccountType"></a>

### AppendLedgerEntriesRequest.AccountType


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



<a name="tzero-v1-payment-PaymentPurpose-BeneficiaryRelationship"></a>

### PaymentPurpose.BeneficiaryRelationship
How the beneficiary is related to the originator. A value never changes its meaning; a new meaning gets a new
value.

| Name | Number | Description |
| ---- | ------ | ----------- |
| BENEFICIARY_RELATIONSHIP_UNSPECIFIED | 0 |  |
| BENEFICIARY_RELATIONSHIP_SELF | 10 | The originator and the beneficiary are the same person or company. |
| BENEFICIARY_RELATIONSHIP_SPOUSE | 20 | The beneficiary is the originator's spouse. |
| BENEFICIARY_RELATIONSHIP_CHILD | 30 | The beneficiary is the originator's child. |
| BENEFICIARY_RELATIONSHIP_PARENT | 40 | The beneficiary is the originator's parent. |
| BENEFICIARY_RELATIONSHIP_SIBLING | 50 | The beneficiary is the originator's brother or sister. |
| BENEFICIARY_RELATIONSHIP_AFFILIATED_COMPANY | 60 | The beneficiary is a company of the originator's group. |
| BENEFICIARY_RELATIONSHIP_DIRECTOR_OR_SHAREHOLDER | 70 | The beneficiary is a person who is a director, legal representative or shareholder of the originator company, or a company in which the originator, a person, is one of those. |
| BENEFICIARY_RELATIONSHIP_EMPLOYEE | 80 | The beneficiary is the originator's employee. |
| BENEFICIARY_RELATIONSHIP_BUSINESS_COUNTERPARTY | 90 | The beneficiary sells goods or services to the originator or acts for it, such as a supplier, a service provider or an agent. |
| BENEFICIARY_RELATIONSHIP_OTHER | 100 | A relationship that no other value covers. |



<a name="tzero-v1-payment-PaymentPurpose-Purpose"></a>

### PaymentPurpose.Purpose
Why a payment is made. Pick the narrowest value that fits. The ISO 20022 purpose code named on a value is the
closest code and can be broader than the value. A value never changes its meaning; a new meaning gets a new value.

| Name | Number | Description |
| ---- | ------ | ----------- |
| PURPOSE_UNSPECIFIED | 0 |  |
| PURPOSE_OWN_ACCOUNT | 10 | The beneficiary account belongs to the originator. |
| PURPOSE_ASSOCIATED_INDIVIDUAL_ACCOUNT | 20 | A transfer from a company to the account of a person associated with it, such as its legal representative, director or shareholder, that pays for no goods or services. |
| PURPOSE_INTRAGROUP_TRANSFER | 30 | A transfer to a company of the originator's group that pays for no goods or services. ISO 20022 purpose code: INTC. |
| PURPOSE_FAMILY_SUPPORT | 40 | Support for a member of the originator's family. |
| PURPOSE_GOODS | 50 | Payment for goods. ISO 20022 purpose code: GDDS. |
| PURPOSE_TECHNICAL_SERVICES | 60 | Payment for technical services, such as software development or IT services. ISO 20022 purpose code: SCVE. |
| PURPOSE_CLOUD_SERVICES | 70 | Payment for cloud services, such as hosting, storage or online software. ISO 20022 purpose code: SCVE. |
| PURPOSE_ADVERTISING | 80 | Payment for advertising services. ISO 20022 purpose code: SCVE. |
| PURPOSE_LOGISTICS | 90 | Payment for logistics, warehousing or freight transport. ISO 20022 purpose code: SCVE. |
| PURPOSE_HOTEL | 100 | Payment for hotel accommodation. ISO 20022 purpose code: TRVL. |
| PURPOSE_AIRFARE | 110 | Payment for air tickets. ISO 20022 purpose code: AIRB. |
| PURPOSE_TRAVEL | 120 | Payment for travel other than hotel stays and air tickets, such as rail or ferry tickets. ISO 20022 purpose code: TRVL. |
| PURPOSE_LEGAL_SERVICES | 130 | Payment for legal services. ISO 20022 purpose code: SCVE. |
| PURPOSE_CONSULTING | 140 | Payment for consulting or advisory services. ISO 20022 purpose code: ADCS. |
| PURPOSE_ACCOUNTING_SERVICES | 150 | Payment for accounting services. ISO 20022 purpose code: SCVE. |
| PURPOSE_TAX_SERVICES | 160 | Payment for tax services, such as tax filing. ISO 20022 purpose code: SCVE. |
| PURPOSE_TAX_PAYMENT | 170 | Payment of a tax. ISO 20022 purpose code: TAXS. |
| PURPOSE_INSURANCE | 180 | Payment of an insurance premium. ISO 20022 purpose code: INSU. |
| PURPOSE_SALARY | 190 | Pay to an employee, such as a salary or wages. ISO 20022 purpose code: SALA. |
| PURPOSE_LABOR_REMUNERATION | 200 | Pay for work by a person who is not an employee, such as a contractor. ISO 20022 purpose code: SCVE. |
| PURPOSE_COMMISSION | 210 | Payment of a commission. ISO 20022 purpose code: COMM. |
| PURPOSE_STORE_OPERATIONS | 220 | Payment for running an online store for the originator. ISO 20022 purpose code: SCVE. |
| PURPOSE_BUSINESS_OPERATIONS | 230 | Operating costs of a business that no narrower purpose covers. ISO 20022 purpose code: BEXP. |
| PURPOSE_RENT | 240 | Payment of rent. ISO 20022 purpose code: RENT. |
| PURPOSE_UTILITIES | 250 | Payment for utilities, such as electricity, water or telecommunications. |
| PURPOSE_STUDY_ABROAD | 260 | Payment for studying abroad, such as tuition. ISO 20022 purpose code: STDY. |
| PURPOSE_MEDICAL | 270 | Payment for medical treatment. ISO 20022 purpose code: MDCS. |
| PURPOSE_PROPERTY_PURCHASE | 280 | Payment for buying property. |
| PURPOSE_INVESTMENT | 290 | Payment into an investment or wealth management product. ISO 20022 purpose code: INVS. |
| PURPOSE_SPONSORSHIP | 300 | Payment of a sponsorship. ISO 20022 purpose code: ADCS. |
| PURPOSE_OTHER | 310 | A purpose that no other value covers. ISO 20022 purpose code: OTHR. |



<a name="tzero-v1-payment-PayoutResponse-Failed-Reason"></a>

### PayoutResponse.Failed.Reason


| Name | Number | Description |
| ---- | ------ | ----------- |
| REASON_UNSPECIFIED | 0 |  |



<a name="tzero-v1-payment-UpdatePaymentRequest-Failed-Reason"></a>

### UpdatePaymentRequest.Failed.Reason
Additive-only. Consumers must treat unknown values as UNSPECIFIED.

| Name | Number | Description |
| ---- | ------ | ----------- |
| REASON_UNSPECIFIED | 0 |  |
| REASON_NO_QUOTE_AFTER_AML_APPROVAL | 1 | AML review completed, but the Payout Provider no longer has a valid quote available. |
| REASON_QUOTE_REJECTED_AFTER_AML_APPROVAL | 2 | AML review completed and a new quote was required, but the Payout Requester rejected the updated quote (e.g. due to rate change after AML delay). |
| REASON_AML_RISK_CHECK_FAILED | 3 | Payment was rejected by the Payout Provider because the AML / risk checks failed. |
| REASON_CREDIT_LIMIT_EXCEEDED_AFTER_AML_APPROVAL | 4 | AML review completed and a new quote was found, but the updated settlement amount exceeds the credit limit between the Payout Requester and the Payout Provider. |
| REASON_REJECTED_BY_BENEFICIARY | 5 | The Payout Provider rejected the initial PayOut request (no AML check involved). |
| REASON_FINALIZE_FAILURE | 6 | The Payout Provider accepted initially, then reported failure via FinalizePayout (e.g. payment rails rejected). |


 <!-- end enums -->


