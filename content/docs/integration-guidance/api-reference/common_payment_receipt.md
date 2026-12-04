---
weight: 336
title: "Payment Receipt"
description: ""
icon: "article"
date: "2025-06-16T12:09:09+02:00"
lastmod: "2025-06-16T12:09:09+02:00"
draft: false
toc: true
---

##  Requests And Response Types

<a name="tzero-v1-common-PaymentReceipt"></a>

### PaymentReceipt


| Field | Type | Description |
| ----- | ---- | ----------- |
| sepa | [PaymentReceipt.Sepa](#tzero-v1-common-PaymentReceipt-Sepa) | **One of `details`.**  |
| swift | [PaymentReceipt.Swift](#tzero-v1-common-PaymentReceipt-Swift) | **One of `details`.**  |
| pix | [PaymentReceipt.Pix](#tzero-v1-common-PaymentReceipt-Pix) | **One of `details`.**  |
| fps | [PaymentReceipt.Fps](#tzero-v1-common-PaymentReceipt-Fps) | **One of `details`.**  |
| nip | [PaymentReceipt.Nip](#tzero-v1-common-PaymentReceipt-Nip) | **One of `details`.**  |


<a name="tzero-v1-common-PaymentReceipt-Fps"></a>

### PaymentReceipt.Fps


| Field | Type | Description |
| ----- | ---- | ----------- |
| transaction_reference_id | optional [string](../scalar/#string) |  |


<a name="tzero-v1-common-PaymentReceipt-Nip"></a>

### PaymentReceipt.Nip


| Field | Type | Description |
| ----- | ---- | ----------- |
| session_id | [string](../scalar/#string) |  |


<a name="tzero-v1-common-PaymentReceipt-Pix"></a>

### PaymentReceipt.Pix


| Field | Type | Description |
| ----- | ---- | ----------- |
| e2e_id | optional [string](../scalar/#string) |  |


<a name="tzero-v1-common-PaymentReceipt-Sepa"></a>

### PaymentReceipt.Sepa


| Field | Type | Description |
| ----- | ---- | ----------- |
| banking_transaction_reference_id | optional [string](../scalar/#string) |  |


<a name="tzero-v1-common-PaymentReceipt-Swift"></a>

### PaymentReceipt.Swift


| Field | Type | Description |
| ----- | ---- | ----------- |
| uetr | optional [string](../scalar/#string) | SWIFT end-to-end transaction reference (UETR), a UUID. |
