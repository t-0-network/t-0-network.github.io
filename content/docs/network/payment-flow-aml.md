---
weight: 231
title: "Payment Manual AML Flow"
description: ""
icon: "article"
date: "2026-01-25T12:06:09+02:00"
lastmod: "2026-01-25T12:06:09+02:00"
draft: false
toc: true
---

This flow describes the payment process when the Payout Provider requires additional Anti-Money Laundering (AML) verification before proceeding with the payout. This is an extension of the standard payment flow that introduces a manual review step and a re-quote after approval.

Cross-border payments carry inherent compliance risks, as funds move between different regulatory jurisdictions with varying AML requirements. While most transactions pass through automated compliance checks, certain payments trigger additional scrutiny based on factors such as transaction amount, sender/recipient profiles, geographic risk indicators, or unusual patterns. The manual AML check flow ensures that Payout Providers can fulfill their regulatory obligations by conducting thorough compliance reviews when needed, without forcing an immediate accept/reject decision. This flow is essential for maintaining regulatory compliance while preserving the ability to complete legitimate transactions that require human review. Without this mechanism, providers would be forced to either reject all flagged transactions outright or accept compliance risk by proceeding without proper review.

```mermaid
sequenceDiagram
    actor PIP as Payout Requester
    participant N as Network
    actor POP as Payout Provider

    autonumber
    Note over PIP, POP: Payment with Manual AML Check

    POP->>N: UpdateQuote
    PIP->>+N: Get Quote
    N-->>-PIP: Quote
    PIP->>+N: Create Payment
    N-->>N: Select and validate quote
    N-->>-PIP: Payment Accepted

    N->>+POP: Payout Request
    POP-->>-N: Manual AML Check

    POP->>+N: CompleteManualAmlCheck (Approved)
    opt Only when the amounts are worse
        N->>+PIP: ApprovePaymentQuotes
        PIP-->>-N: Approve or reject
    end
    N-->>-POP: Final amounts and quote

    opt When the provider reports the sent pay-out
        POP->>N: Payout Sent (receipt)
        N->>PIP: Payment Sent (receipt)
    end

    POP->>N: Payout Success (receipt)
    N->>PIP: Payment Confirmed (receipt)
```

&nbsp;

## Manual AML flow Description

### 1. UpdateQuote (Payout Provider)
Payout Provider streams exchange rate quotes to the Network at a cadence of their choosing, indicating rates at which they are willing to convert USD to local currency for payouts. Continuous streaming keeps rates fresh and doubles as a liveness signal.

### 2. Get Quote
Pay-in Provider requests a quote for a specific payment, specifying the amount (either in settlement currency USD or payout currency) and target currency. The request initiates the payment flow.

### 3. Quote Response
Network searches the order book for the best available quote that satisfies the required volume. The Network picks the quote with the lowest settlement amount among the quotes that the Pay-in Provider's credit covers. Response includes the local currency amount, USD settlement amount, and quote ID. Average latency: 20-50 milliseconds.

### 4. Create Payment
Pay-in Provider creates a payment using the quoted rate within the 30-second validity window. The request includes recipient details, bank account information, and comprehensive travel rule data (sender/recipient KYC information) following the OpenVASP standard with additional custom fields.

### 5. Select and Validate Quote
Network validates the quote is still valid, converts the payout amount to USD equivalent, and verifies sufficient credit limit exists between the counterparties for this transaction. Without a quote ID, the Network takes the cheapest quote that the Pay-in Provider's credit covers. If the Pay-in Provider pinned a quote ID that its credit does not cover, the Network rejects the payment with `REASON_CREDIT_OR_PREDEPOSIT_REQUIRED`.

### 6. Payment Accepted
Network confirms the payment request is accepted and will be routed to the selected Payout Provider.

### 7. Payout Request
Network sends payout instruction to the Payout Provider including: amount in local currency, USD settlement amount, quote ID, recipient bank account details, and complete travel rule data for compliance validation.

### 8. Manual AML Check Response
Instead of immediately accepting or rejecting the payout, the Payout Provider responds indicating that a manual AML check is required. This signals that the transaction requires additional Anti-Money Laundering review by the Payout Provider's compliance team before the payout can proceed. The payment enters a pending state while the review is conducted.

### 9. CompleteManualAmlCheck (Approved)
After completing the manual AML review, the Payout Provider calls the Network to report the result. On approval, the Network re-quotes the payment on the Payout Provider's live quotes, since the original quote may have expired during the review. The Network calls `ApprovePaymentQuotes` if the new settlement amount is higher or the new pay-out amount is lower than the locked amounts. The Network applies equal or better amounts without asking the Pay-in Provider.

### 10. ApprovePaymentQuotes (only when the amounts are worse)
Network sends the new quote and amounts to the Pay-in Provider for approval. The Network makes this call when the new settlement amount is higher or the new pay-out amount is lower, and skips it when the amounts stay equal or get better. The exchange rate can move while the Payout Provider runs the manual AML check.

### 11. Approval or Rejection (only when the amounts are worse)
If the Network sent `ApprovePaymentQuotes`, the Pay-in Provider approves or rejects the new amounts. On approval, the payment continues on the new amounts. On rejection, the Network cancels the payment.

### 12. Final Amounts to Payout Provider
Network answers `CompleteManualAmlCheck` with the final amounts and quote. With an `approved` answer, the Network authorizes the payout, whether or not it asked the Pay-in Provider. With a `rejected` answer, the Network tells the Payout Provider that the Pay-in Provider declined the new amounts, and the Payout Provider must not pay out.

### 13. Payout Sent
Payout Provider tells the Network with `ReportPayoutSent` that it sent the pay-out to the payment rail. The call carries the receipt if the rail has given a reference, for example a SWIFT UETR. If the reference comes later, the provider repeats the call with it before it reports the result. The pay-out can still fail after this step. The call is optional.

### 14. Payment Sent
Network sends `UpdatePayment` with `Sent` to the Pay-in Provider. `Sent` carries the receipt if the Payout Provider gave one, so the Pay-in Provider can track the pay-out before its result is known. If the receipt comes later, a second `Sent` carries it.

### 15. Payout Success
Payout Provider completes the local currency disbursement through domestic payment rails (bank transfer, IBAN, ACH, SEPA, mobile wallet, or other local payment methods) and reports completion to the Network with `FinalizePayout`, including payment receipt details and transaction IDs where available by local rails.

### 16. Payment Confirmed
Network notifies Pay-in Provider with `UpdatePayment` that the payout has been successfully completed. `Confirmed` carries the final receipt, if there is one. It repeats the receipt of `Sent`, or replaces it if the Payout Provider gave another one with the result.

## Key Differences from Standard Payment Flow

1. **Manual AML Review**: The Payout Provider can signal that additional compliance review is needed before proceeding, rather than immediately accepting or rejecting.

2. **Quote Refresh**: Since the manual AML check may take time (potentially longer than the 30-second quote validity window), the Network finds the latest quote from the Payout Provider after AML approval.

3. **Conditional Re-approval**: The Network asks the Pay-in Provider to approve or reject the new amounts when the new settlement amount is higher or the new pay-out amount is lower. It applies equal or better amounts without asking.
